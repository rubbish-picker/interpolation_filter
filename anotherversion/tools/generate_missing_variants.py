import math
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RTL_DIR = ROOT / "rtl"
POSTSIM_DIR = ROOT / "postsim"
RESULTS_DIR = ROOT / "results"


CONFIGS = [
    {"fs": 44100, "tag": "44k1", "mode": 4},
    {"fs": 44100, "tag": "44k1", "mode": 8},
    {"fs": 48000, "tag": "48k", "mode": 4},
    {"fs": 48000, "tag": "48k", "mode": 8},
    {"fs": 48000, "tag": "48k", "mode": 128},
]


def read_coeffs(fs: int, mode: int):
    files = sorted(RESULTS_DIR.glob(f"coeff_fs{fs}_mode{mode}_stage*_L*.csv"))
    stages = []
    for f in files:
        vals = [float(x.strip().split(",")[0]) for x in f.read_text().splitlines() if x.strip()]
        q17 = [int(round(v * (1 << 17))) for v in vals]
        lname = f.stem.split("_L")[-1]
        L = int(lname)
        stages.append({"L": L, "full": q17, "name": f.name})
    return stages


def split_l2(full):
    return full[0::2], full[1::2]


def split_poly(full, phases):
    return [full[p::phases] for p in range(phases)]


def verilog_int(v: int) -> str:
    if v < 0:
        return f"-18'sd{abs(v)}"
    return f"18'sd{v}"


def case_lines(vals, indent=" " * 20):
    lines = []
    for i, v in enumerate(vals):
        lines.append(f"{indent}{i}: coeff={verilog_int(v)};")
    lines.append(f"{indent}default: coeff={{COEFF_BITS{{1'b0}}}};")
    return "\n".join(lines)


def tap_case_lines(lengths, var="phase", indent=" " * 12):
    lines = ["case (" + var + ")"]
    for i, ln in enumerate(lengths):
        lines.append(f"{indent}{i}: s3_taps = 7'd{ln};")
    lines.append(f"{indent}default: s3_taps = 7'd0;")
    lines.append("            endcase")
    return "\n".join(lines)


def phase_case_blocks(phases):
    out = []
    for pidx, taps in enumerate(phases):
        out.append(f"                {pidx}: begin")
        out.append("                    case (tap)")
        for tidx, v in enumerate(taps):
            out.append(f"                        {tidx}: coeff={verilog_int(v)};")
        out.append("                        default: coeff={COEFF_BITS{1'b0}};")
        out.append("                    endcase")
        out.append("                end")
    out.append("                default: coeff={COEFF_BITS{1'b0}};")
    return "\n".join(out)


def module_text(cfg, stages):
    fs = cfg["fs"]
    tag = cfg["tag"]
    mode = cfg["mode"]
    name = f"interp_{tag}_{mode}x_fir"

    s1e, s1o = split_l2(stages[0]["full"])
    s2e, s2o = split_l2(stages[1]["full"])

    if mode == 4:
        s3_phases = [[0]]
        s3_lengths = [1]
        s3_max_taps = 1
        s3_bypass = 1
        s3_comment = "identity/bypass final stage"
    elif mode == 8:
        s3_phases = split_poly(stages[2]["full"], 2)
        s3_lengths = [len(x) for x in s3_phases]
        s3_max_taps = max(s3_lengths)
        s3_bypass = 0
        s3_comment = "2x polyphase FIR"
    else:
        s3_phases = split_poly(stages[2]["full"], 32)
        s3_lengths = [len(x) for x in s3_phases]
        s3_max_taps = max(s3_lengths)
        s3_bypass = 0
        s3_comment = "32x polyphase FIR"

    wait_cycles = {4: 600, 8: 2500, 128: 30000}[mode]

    return f"""`timescale 1ns/1ps

//==============================================================================
// {fs/1000:.1f}kHz -> {fs*mode/1e6:.4f}MHz fixed {mode}x interpolator
// Resource-priority implementation:
//   stage1: 2x linear-phase/polyphase FIR
//   stage2: 2x linear-phase/polyphase FIR
//   stage3: {s3_comment}
// Each stage uses a sequential MAC reused across its taps/phases.
// Cross-stage multiplier sharing is not implemented in this generator.
// Auto-generated from MATLAB coefficient exports.
//==============================================================================

module {name} #(
    parameter DATA_BITS  = 24,
    parameter COEFF_BITS = 18
) (
    input  wire                        clk,
    input  wire                        rst_n,
    input  wire signed [DATA_BITS-1:0] din,
    input  wire                        din_valid,
    output wire                        din_ready,
    output reg  signed [DATA_BITS-1:0] dout,
    output reg                         dout_valid
);

    localparam ACC_BITS    = DATA_BITS + COEFF_BITS + 8;
    localparam S1_E_TAPS   = {len(s1e)};
    localparam S1_O_TAPS   = {len(s1o)};
    localparam S2_E_TAPS   = {len(s2e)};
    localparam S2_O_TAPS   = {len(s2o)};
    localparam S3_MAX_TAPS = {s3_max_taps};
    localparam S3_PHASES   = {len(s3_phases)};
    localparam S3_BYPASS   = {s3_bypass};

    localparam ST_IDLE    = 3'd0;
    localparam ST_S1_MAC  = 3'd1;
    localparam ST_S2_LOAD = 3'd2;
    localparam ST_S2_MAC  = 3'd3;
    localparam ST_S3_LOAD = 3'd4;
    localparam ST_S3_MAC  = 3'd5;
    localparam ST_S3_OUT  = 3'd6;

    reg [2:0] state;
    reg       s1_sel;
    reg       s2_sel;
    reg [6:0] phase_idx;
    reg [6:0] tap_idx;

    reg signed [ACC_BITS-1:0]  mac_acc;
    reg signed [DATA_BITS-1:0] pending_stage1_sample;
    reg signed [DATA_BITS-1:0] pending_stage2_sample;
    reg signed [DATA_BITS-1:0] pending_output;

    reg signed [DATA_BITS-1:0] stage1_shift [0:S1_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage2_shift [0:S2_E_TAPS-1];
    reg signed [DATA_BITS-1:0] stage3_shift [0:S3_MAX_TAPS-1];

    integer idx;

    assign din_ready = (state == ST_IDLE);

    function automatic signed [DATA_BITS-1:0] quantize_acc;
        input signed [ACC_BITS-1:0] acc_in;
        reg   signed [ACC_BITS-1:0] rounded;
        reg   signed [ACC_BITS-1:0] shifted;
        begin
            rounded = acc_in + (1 <<< 16);
            shifted = rounded >>> 17;
            if (shifted > $signed({{1'b0, {{(DATA_BITS-1){{1'b1}}}}}}))
                quantize_acc = {{1'b0, {{(DATA_BITS-1){{1'b1}}}}}};
            else if (shifted < $signed({{1'b1, {{(DATA_BITS-1){{1'b0}}}}}}))
                quantize_acc = {{1'b1, {{(DATA_BITS-1){{1'b0}}}}}};
            else
                quantize_acc = shifted[DATA_BITS-1:0];
        end
    endfunction

    function automatic [6:0] s1_taps;
        input sel;
        begin
            s1_taps = sel ? S1_O_TAPS : S1_E_TAPS;
        end
    endfunction

    function automatic [6:0] s2_taps;
        input sel;
        begin
            s2_taps = sel ? S2_O_TAPS : S2_E_TAPS;
        end
    endfunction

    function automatic [6:0] s3_taps;
        input [6:0] phase;
        begin
            {tap_case_lines(s3_lengths)}
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s1_coeff;
        input sel;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {{COEFF_BITS{{1'b0}}}};
            if (!sel) begin
                case (tap)
{case_lines(s1e, indent=" " * 20)}
                endcase
            end else begin
                case (tap)
{case_lines(s1o, indent=" " * 20)}
                endcase
            end
            s1_coeff = coeff;
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s2_coeff;
        input sel;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {{COEFF_BITS{{1'b0}}}};
            if (!sel) begin
                case (tap)
{case_lines(s2e, indent=" " * 20)}
                endcase
            end else begin
                case (tap)
{case_lines(s2o, indent=" " * 20)}
                endcase
            end
            s2_coeff = coeff;
        end
    endfunction

    function automatic signed [COEFF_BITS-1:0] s3_coeff;
        input [6:0] phase;
        input [6:0] tap;
        reg signed [COEFF_BITS-1:0] coeff;
        begin
            coeff = {{COEFF_BITS{{1'b0}}}};
            case (phase)
{phase_case_blocks(s3_phases)}
            endcase
            s3_coeff = coeff;
        end
    endfunction

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= ST_IDLE;
            s1_sel <= 1'b0;
            s2_sel <= 1'b0;
            phase_idx <= 7'd0;
            tap_idx <= 7'd0;
            mac_acc <= {{ACC_BITS{{1'b0}}}};
            pending_stage1_sample <= {{DATA_BITS{{1'b0}}}};
            pending_stage2_sample <= {{DATA_BITS{{1'b0}}}};
            pending_output <= {{DATA_BITS{{1'b0}}}};
            dout <= {{DATA_BITS{{1'b0}}}};
            dout_valid <= 1'b0;
            for (idx = 0; idx < S1_E_TAPS; idx = idx + 1)
                stage1_shift[idx] <= {{DATA_BITS{{1'b0}}}};
            for (idx = 0; idx < S2_E_TAPS; idx = idx + 1)
                stage2_shift[idx] <= {{DATA_BITS{{1'b0}}}};
            for (idx = 0; idx < S3_MAX_TAPS; idx = idx + 1)
                stage3_shift[idx] <= {{DATA_BITS{{1'b0}}}};
        end else begin
            dout_valid <= 1'b0;

            case (state)
                ST_IDLE: begin
                    if (din_valid) begin
                        stage1_shift[0] <= din;
                        for (idx = 1; idx < S1_E_TAPS; idx = idx + 1)
                            stage1_shift[idx] <= stage1_shift[idx-1];
                        s1_sel <= 1'b0;
                        s2_sel <= 1'b0;
                        phase_idx <= 7'd0;
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S1_MAC;
                    end
                end

                ST_S1_MAC: begin
                    if (tap_idx == s1_taps(s1_sel)-1) begin
                        pending_stage1_sample <= quantize_acc(mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S2_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage1_shift[tap_idx] * s1_coeff(s1_sel, tap_idx);
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S2_LOAD: begin
                    stage2_shift[0] <= pending_stage1_sample;
                    for (idx = 1; idx < S2_E_TAPS; idx = idx + 1)
                        stage2_shift[idx] <= stage2_shift[idx-1];
                    s2_sel <= 1'b0;
                    tap_idx <= 7'd0;
                    mac_acc <= {{ACC_BITS{{1'b0}}}};
                    state <= ST_S2_MAC;
                end

                ST_S2_MAC: begin
                    if (tap_idx == s2_taps(s2_sel)-1) begin
                        pending_stage2_sample <= quantize_acc(mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S3_LOAD;
                    end else begin
                        mac_acc <= mac_acc + stage2_shift[tap_idx] * s2_coeff(s2_sel, tap_idx);
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S3_LOAD: begin
                    if (S3_BYPASS) begin
                        phase_idx <= 7'd0;
                        pending_output <= pending_stage2_sample;
                        state <= ST_S3_OUT;
                    end else begin
                        stage3_shift[0] <= pending_stage2_sample;
                        for (idx = 1; idx < S3_MAX_TAPS; idx = idx + 1)
                            stage3_shift[idx] <= stage3_shift[idx-1];
                        phase_idx <= 7'd0;
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S3_MAC;
                    end
                end

                ST_S3_MAC: begin
                    if (tap_idx == s3_taps(phase_idx)-1) begin
                        pending_output <= quantize_acc(mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx));
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S3_OUT;
                    end else begin
                        mac_acc <= mac_acc + stage3_shift[tap_idx] * s3_coeff(phase_idx, tap_idx);
                        tap_idx <= tap_idx + 7'd1;
                    end
                end

                ST_S3_OUT: begin
                    dout <= pending_output;
                    dout_valid <= 1'b1;
                    if (phase_idx < S3_PHASES-1) begin
                        phase_idx <= phase_idx + 7'd1;
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= S3_BYPASS ? ST_S3_OUT : ST_S3_MAC;
                    end else if (!s2_sel) begin
                        s2_sel <= 1'b1;
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S2_MAC;
                    end else if (!s1_sel) begin
                        s1_sel <= 1'b1;
                        tap_idx <= 7'd0;
                        mac_acc <= {{ACC_BITS{{1'b0}}}};
                        state <= ST_S1_MAC;
                    end else begin
                        state <= ST_IDLE;
                    end
                end

                default: state <= ST_IDLE;
            endcase
        end
    end

endmodule
"""


def timing_tb_text(cfg):
    tag = cfg["tag"]
    mode = cfg["mode"]
    mod = f"interp_{tag}_{mode}x_fir"
    tb = f"{mod}_timing_tb"
    wait_cycles = {4: 600, 8: 2500, 128: 30000}[mode]
    summary = "TIMING TB summary"
    return f"""`timescale 1ns/1ps

module {tb};

    localparam integer DATA_BITS = 24;
`ifdef SLOW_TIMING_CLK
    localparam integer CLK_HALF_NS = 15;
`else
    localparam integer CLK_HALF_NS = 5;
`endif

    reg clk;
    reg rst_n;
    reg signed [DATA_BITS-1:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [DATA_BITS-1:0] dout;
    wire dout_valid;

    integer in_count;
    integer out_count;

    {mod} dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .din_valid(din_valid),
        .din_ready(din_ready),
        .dout(dout),
        .dout_valid(dout_valid)
    );

`ifdef USE_TB_SDF
    initial begin
        $sdf_annotate("{mod}_timesim.sdf", dut);
    end
`endif

    initial begin
        clk = 1'b0;
        forever #(CLK_HALF_NS) clk = ~clk;
    end

    task send_sample;
        input signed [DATA_BITS-1:0] sample;
        begin
`ifdef TB_INPUT_SETUP_SAFE
            @(negedge clk);
            while (!din_ready) @(negedge clk);
            din <= sample;
            din_valid <= 1'b1;
            in_count = in_count + 1;
            @(posedge clk);
            @(negedge clk);
            din_valid <= 1'b0;
            din <= {{DATA_BITS{{1'b0}}}};
`else
            @(posedge clk);
            while (!din_ready) @(posedge clk);
            din <= sample;
            din_valid <= 1'b1;
            in_count = in_count + 1;
            @(posedge clk);
            din_valid <= 1'b0;
            din <= {{DATA_BITS{{1'b0}}}};
`endif
        end
    endtask

    initial begin
        rst_n = 1'b0;
        din = {{DATA_BITS{{1'b0}}}};
        din_valid = 1'b0;
        in_count = 0;
        out_count = 0;

        #200;
        rst_n = 1'b1;

        send_sample(24'sd8388607);
        repeat (8) send_sample(24'sd0);
        send_sample(24'sd1000000);
        send_sample(-24'sd1000000);
        send_sample(24'sd500000);
        send_sample(-24'sd250000);

        repeat ({wait_cycles}) @(posedge clk);

        $display("{summary}: inputs=%0d outputs=%0d", in_count, out_count);
        $finish;
    end

    always @(posedge clk) begin
        if (dout_valid) begin
            out_count <= out_count + 1;
            $display("%0t dout=%0d", $time, dout);
        end
    end

endmodule
"""


def func_tb_text(cfg):
    tag = cfg["tag"]
    mode = cfg["mode"]
    mod = f"interp_{tag}_{mode}x_fir"
    tb = f"{mod}_tb"
    wait_cycles = {4: 600, 8: 2500, 128: 30000}[mode]
    return f"""`timescale 1ns/1ps

module {tb};
    localparam integer DATA_BITS = 24;

    reg clk;
    reg rst_n;
    reg signed [DATA_BITS-1:0] din;
    reg din_valid;
    wire din_ready;
    wire signed [DATA_BITS-1:0] dout;
    wire dout_valid;

    integer out_count;

    {mod} dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .din_valid(din_valid),
        .din_ready(din_ready),
        .dout(dout),
        .dout_valid(dout_valid)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task send_sample;
        input signed [DATA_BITS-1:0] sample;
        begin
            @(posedge clk);
            while (!din_ready) @(posedge clk);
            din <= sample;
            din_valid <= 1'b1;
            @(posedge clk);
            din_valid <= 1'b0;
            din <= 0;
        end
    endtask

    initial begin
        rst_n = 1'b0;
        din = 0;
        din_valid = 1'b0;
        out_count = 0;
        #100;
        rst_n = 1'b1;
        send_sample(24'sd8388607);
        repeat (8) send_sample(24'sd0);
        send_sample(24'sd1000000);
        send_sample(-24'sd1000000);
        send_sample(24'sd500000);
        send_sample(-24'sd250000);
        repeat ({wait_cycles}) @(posedge clk);
        $display("TB summary: outputs=%0d", out_count);
        $finish;
    end

    always @(posedge clk) begin
        if (dout_valid) begin
            out_count <= out_count + 1;
            $display("%0t dout=%0d", $time, dout);
        end
    end
endmodule
"""


def tcl_text(cfg):
    tag = cfg["tag"]
    mode = cfg["mode"]
    mod = f"interp_{tag}_{mode}x_fir"
    return f"""read_verilog {{c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/rtl/{mod}.v}}
synth_design -top {mod} -part xc7a35tfgg484-2
create_clock -period 40.000 -name clk [get_ports clk]
opt_design
place_design
route_design
write_verilog -force -mode timesim {{c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/{mod}_timesim.v}}
write_sdf -force {{c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/{mod}_timesim.sdf}}
report_utilization -file {{c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/utilization_{tag}_{mode}x_impl.rpt}}
report_timing_summary -file {{c:/Users/27940/Desktop/math/interpolation_filter/anotherversion/postsim/timing_{tag}_{mode}x_impl.rpt}}
quit
"""


def main():
    (ROOT / "tools").mkdir(exist_ok=True)
    for cfg in CONFIGS:
        stages = read_coeffs(cfg["fs"], cfg["mode"])
        tag = cfg["tag"]
        mode = cfg["mode"]
        mod = f"interp_{tag}_{mode}x_fir"
        (RTL_DIR / f"{mod}.v").write_text(module_text(cfg, stages), encoding="utf-8")
        (RTL_DIR / f"{mod}_tb.v").write_text(func_tb_text(cfg), encoding="utf-8")
        (POSTSIM_DIR / f"{mod}_timing_tb.v").write_text(timing_tb_text(cfg), encoding="utf-8")
        (POSTSIM_DIR / f"run_postimpl_{tag}_{mode}x.tcl").write_text(tcl_text(cfg), encoding="utf-8")
        print("generated", mod)


if __name__ == "__main__":
    main()
