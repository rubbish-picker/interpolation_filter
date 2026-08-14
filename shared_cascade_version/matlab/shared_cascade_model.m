%% True prefix-shared six-mode interpolation FIR model
% For each input sample rate this flow designs one 2x -> 2x -> 2x -> 16x
% cascade. Stage 2, stage 3, and stage 4 are the 4x, 8x, and 128x outputs.
% All modes therefore use the same upstream coefficients and samples.

clear; clc; close all;

%% Configuration (from simplified requirement)
cfg.input_fs_list = [44100, 48000];
cfg.modes = [4, 8, 128];
cfg.passband_hz = [10, 20000];
cfg.max_ripple_db = 0.05;   % +/-0.05 dB
cfg.min_stopband_db = 70;    % >= 70 dB
cfg.shared_stage_factors = [2, 2, 2, 16];
cfg.export_coeff = true;
script_dir = fileparts(mfilename('fullpath'));
% Keep the analytical MATLAB outputs separate from the canonical SciPy/RTL
% artifacts under matlab/results and rtl.
cfg.out_dir = fullfile(script_dir, 'results_matlab');
cfg.rtl_dir = cfg.out_dir;
cfg.enable_plots = false;
cfg.quant.enable = true;
cfg.quant.coeff_bits = [16, 18, 20];
cfg.quant.frac_bits = @(nb) nb - 1;   % signed Q1.(nb-1)
cfg.quant.data_bits = 24;
cfg.quant.data_frac_bits = 23;
cfg.quant.acc_guard_bits = 8;

if exist('CFG_OUT_DIR', 'var') && ~isempty(CFG_OUT_DIR)
    cfg.out_dir = CFG_OUT_DIR;
end
if exist('CFG_ENABLE_PLOTS', 'var') && ~isempty(CFG_ENABLE_PLOTS)
    cfg.enable_plots = logical(CFG_ENABLE_PLOTS);
end
if exist('CFG_EXPORT_COEFF', 'var') && ~isempty(CFG_EXPORT_COEFF)
    cfg.export_coeff = logical(CFG_EXPORT_COEFF);
end

if ~exist(cfg.out_dir, 'dir')
    mkdir(cfg.out_dir);
end

fprintf('=== Prefix-shared MATLAB Audit: Interpolation FIR ===\n');
fprintf('Passband: %.0f Hz ~ %.0f Hz\n', cfg.passband_hz(1), cfg.passband_hz(2));
fprintf('Ripple target: +/- %.3f dB\n', cfg.max_ripple_db);
fprintf('Stopband target: >= %.1f dB\n\n', cfg.min_stopband_db);

all_rows = [];

for iFs = 1:numel(cfg.input_fs_list)
    fs_in = cfg.input_fs_list(iFs);
    fprintf('Designing shared fs=%.1fkHz cascade, stages=[%s]\n', ...
        fs_in/1e3, num2str(cfg.shared_stage_factors));

    shared_design = design_prefix_shared_fir(fs_in, ...
        cfg.passband_hz(2), cfg.max_ripple_db, cfg.min_stopband_db);

    if cfg.export_coeff
        export_shared_coefficients(shared_design, cfg.out_dir, fs_in);
    end

    for iMode = 1:numel(cfg.modes)
        mode_L = cfg.modes(iMode);
        prefix_count = prefix_stage_count(mode_L);
        design = prefix_design(shared_design, prefix_count);
        fprintf('  Auditing mode=%dx at shared stage %d\n', mode_L, prefix_count);

        report = evaluate_cascade(design, fs_in, cfg.passband_hz, cfg.max_ripple_db, cfg.min_stopband_db);
        report.phase_pass = check_linear_phase(design);
        report.fs_in = fs_in;
        report.mode_L = mode_L;

        quant_summary = summarize_quant_audit(design, fs_in, cfg);
        fixed_summary = summarize_fixed_datapath_audit(design, fs_in, cfg);

        if cfg.enable_plots
            plot_and_save_response(design, report, cfg, fs_in, mode_L);
        end

        row = table(fs_in, mode_L, report.passband_ripple_db, report.stopband_atten_db, ...
            report.passband_pos_dev_db, report.passband_neg_dev_db, report.pb_pp_pass, report.pb_abs_pass, ...
            report.sb_pass, report.phase_pass, report.pass_fail, ...
            quant_summary.best_bits, quant_summary.best_ripple_db, quant_summary.best_stopband_db, ...
            quant_summary.best_passband_max_db, quant_summary.best_passband_min_db, quant_summary.best_pass, ...
            fixed_summary.best_bits, fixed_summary.best_ripple_db, fixed_summary.best_stopband_db, ...
            fixed_summary.best_passband_max_db, fixed_summary.best_passband_min_db, fixed_summary.best_pass, ...
            'VariableNames', {'fs_in_hz','mode_x','ripple_pp_db','stop_atten_db','passband_max_db','passband_min_db','pb_pp_pass','pb_abs_pass','sb_pass','phase_pass','overall_pass', ...
            'quant_best_bits','quant_best_ripple_db','quant_best_stop_atten_db','quant_best_passband_max_db','quant_best_passband_min_db','quant_best_pass', ...
            'fixed_best_bits','fixed_best_ripple_db','fixed_best_stop_atten_db','fixed_best_passband_max_db','fixed_best_passband_min_db','fixed_best_pass'});
        all_rows = [all_rows; row]; %#ok<AGROW>

        fprintf('  ripple_pp=%.4f dB, passband=[%.4f, %.4f] dB, stop=%.2f dB, phase=%s => %s\n\n', ...
            report.passband_ripple_db, report.passband_neg_dev_db, report.passband_pos_dev_db, ...
            report.stopband_atten_db, string(report.phase_pass), string(report.pass_fail));
    end
end

disp(all_rows);
writetable(all_rows, fullfile(cfg.out_dir, 'audit_summary.csv'));

fprintf('Audit summary saved: %s\n', fullfile(cfg.out_dir, 'audit_summary.csv'));

export_rtl_reference_vectors(cfg.out_dir, cfg.input_fs_list, cfg.modes, ...
    cfg.quant.coeff_bits(2), cfg.quant.frac_bits(cfg.quant.coeff_bits(2)), ...
    cfg.quant.data_bits, cfg.quant.acc_guard_bits);

rom_summary = export_shared_coeff_rom(cfg.out_dir, cfg.rtl_dir, ...
    cfg.quant.coeff_bits(2), cfg.quant.frac_bits(cfg.quant.coeff_bits(2)));
disp(rom_summary);
fprintf('Shared coefficient map saved: %s\n', fullfile(cfg.out_dir, 'shared_coeff_map.csv'));
fprintf('Shared RTL coefficient ROM saved: %s\n', fullfile(cfg.rtl_dir, 'shared_cascade_coeff_rom.v'));

%% ---------------------------- Local functions ----------------------------
function count = prefix_stage_count(mode_L)
% Output modes are taps on one common four-stage cascade.
switch mode_L
    case 4
        count = 2;
    case 8
        count = 3;
    case 128
        count = 4;
    otherwise
        error('Unsupported mode %d. Use 4, 8, or 128.', mode_L);
end
end

function prefix = prefix_design(shared, count)
prefix = shared;
prefix.stage = shared.stage(1:count);
prefix.fs_out = prefix.stage(end).fs_out;
prefix.total_L = prod([prefix.stage.L]);
end

function design = design_prefix_shared_fir(fs_in, f_pass, Ap_db, As_db)
% Preserve the validated 8x front end, then append a 16x stage. The 4x and
% 8x modes are literal taps after stages 2 and 3 of this same design.
design = design_multistage_fir(fs_in, [2 2 2], f_pass, Ap_db, As_db);

if fs_in == 44100
    stage2_weight = 47.6725209;
    stage4_weight = 26.7634479;
else
    stage2_weight = 697.072935746;
    stage4_weight = 18.5980130975;
end

stage2_fs = fs_in * 4;
stage2_stop = fs_in * 2 - f_pass;
stage2_fo = [0 f_pass stage2_stop stage2_fs/2] / (stage2_fs/2);
stage2_b = firpm(16, stage2_fo, [1 1 0 0], [1 stage2_weight]);
design.stage(2).b = stage2_b(:).';
design.stage(2).order = 16;

fs_prev = fs_in * 8;
L = 16;
fs_stage = fs_prev * L;
f_stop = fs_prev - f_pass;
fo = [0 f_pass f_stop fs_stage/2] / (fs_stage/2);
n = 68;
b = firpm(n, fo, [1 1 0 0], [1 stage4_weight]);

design.stage(4).L = L;
design.stage(4).b = b(:).';
design.stage(4).order = n;
design.stage(4).fs_out = fs_stage;
design.fs_out = fs_stage;
design.total_L = 128;
end

function design = design_multistage_fir(fs_in, stage_L, f_pass, Ap_db, As_db)
% Each stage uses linear-phase FIR. Budgets are tightened per stage so
% cascade result still satisfies end-to-end requirements.

n_stage = numel(stage_L);
design.stage = struct([]);
fs_prev = fs_in;

for k = 1:n_stage
    Ap_stage_db = Ap_db / n_stage;
    As_stage_db = As_db + 10;
    rp = (10^(Ap_stage_db/20)-1) / (10^(Ap_stage_db/20)+1);
    rs = 10^(-As_stage_db/20);

    L = stage_L(k);
    fs_stage = fs_prev * L;

    f_stop = fs_prev - f_pass;
    if f_stop <= f_pass
        error('Invalid transition at stage %d: f_stop <= f_pass.', k);
    end

    [n, fo, ao, w] = firpmord([f_pass f_stop], [1 0], [rp rs], fs_stage);
    n = max(n, 16);
    if mod(n, 2) == 1
        n = n + 1;
    end

    b = firpm(n, fo, ao, w);

    design.stage(k).L = L;
    design.stage(k).b = b(:).';
    design.stage(k).order = n;
    design.stage(k).fs_out = fs_stage;

    fs_prev = fs_stage;
end

design.fs_in = fs_in;
design.fs_out = fs_prev;
design.total_L = prod(stage_L);
end

function report = evaluate_cascade(design, fs_in, passband_hz, max_ripple_db, min_stop_db)
% Evaluate end-to-end frequency response in Hz.

f_max = design.fs_out/2;
Nf = 120000;
f = linspace(0, f_max, Nf).';

H = ones(size(f));
for k = 1:numel(design.stage)
    H = H .* freqz(design.stage(k).b, 1, f, design.stage(k).fs_out);
end
Hdb = 20*log10(max(abs(H), 1e-15));

pb_mask = (f >= passband_hz(1)) & (f <= passband_hz(2));
pb = Hdb(pb_mask);
ripple_db = max(pb) - min(pb);
pb_max_db = max(pb);
pb_min_db = min(pb);

stop_start = fs_in - passband_hz(2);
sb_mask = (f >= stop_start) & (f <= f_max);
sb = Hdb(sb_mask);
stop_att_db = -max(sb);

report.f = f;
report.Hdb = Hdb;
report.passband_ripple_db = ripple_db;
report.passband_pos_dev_db = pb_max_db;
report.passband_neg_dev_db = pb_min_db;
report.stopband_atten_db = stop_att_db;
report.pb_pp_pass = ripple_db <= (2*max_ripple_db);
report.pb_abs_pass = (pb_max_db <= max_ripple_db) && (pb_min_db >= -max_ripple_db);
report.pb_pass = report.pb_abs_pass;
report.sb_pass = stop_att_db >= min_stop_db;
report.pass_fail = report.pb_pass && report.sb_pass;
end

function tf = check_linear_phase(design)
% Type-I linear-phase FIR should be symmetric.
tf = true;
tol = 1e-10;
for k = 1:numel(design.stage)
    b = design.stage(k).b(:);
    if max(abs(b - flipud(b))) > tol
        tf = false;
        return;
    end
end
end

function plot_and_save_response(design, report, cfg, fs_in, mode_L)
fig = figure('Color', 'w', 'Position', [100 100 1200 680]);

subplot(2,1,1);
plot(report.f/1e3, report.Hdb, 'LineWidth', 1.1);
grid on;
xlabel('Frequency (kHz)');
ylabel('Magnitude (dB)');
title(sprintf('Cascade response | fs_{in}=%.1fkHz, mode=%dx, fs_{out}=%.3fMHz', ...
    fs_in/1e3, mode_L, design.fs_out/1e6));
xlim([0, min(report.f(end), 120e3)/1e3]);
ylim([-140 3]);
yline(-cfg.min_stopband_db, '--r', '70dB target');

subplot(2,1,2);
pb_idx = (report.f >= cfg.passband_hz(1)) & (report.f <= cfg.passband_hz(2));
plot(report.f(pb_idx), report.Hdb(pb_idx), 'LineWidth', 1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Passband zoom (10Hz-20kHz)');
ylim([-0.2 0.2]);
yline(cfg.max_ripple_db, '--k', '+0.05dB');
yline(-cfg.max_ripple_db, '--k', '-0.05dB');

saveas(fig, fullfile(cfg.out_dir, sprintf('response_fs%d_mode%d.png', fs_in, mode_L)));
close(fig);
end

function export_shared_coefficients(design, out_dir, fs_in)
for k = 1:numel(design.stage)
    b = design.stage(k).b(:);
    fname = sprintf('coeff_fs%d_shared_stage%d_L%d.csv', fs_in, k, design.stage(k).L);
    writematrix(b, fullfile(out_dir, fname));
end
save(fullfile(out_dir, sprintf('shared_design_meta_fs%d.mat', fs_in)), 'design');
end

function summary = summarize_quant_audit(design, fs_in, cfg)
summary.best_bits = NaN;
summary.best_ripple_db = NaN;
summary.best_stopband_db = NaN;
summary.best_passband_max_db = NaN;
summary.best_passband_min_db = NaN;
summary.best_pass = false;

if ~cfg.quant.enable
    return;
end

fprintf('  Quantization audit (coefficient-only):\n');

best_idx = 0;
best_bits = inf;
best_report = struct('passband_ripple_db', NaN, 'stopband_atten_db', NaN, ...
    'pb_pass', false, 'sb_pass', false, 'pass_fail', false);

for i = 1:numel(cfg.quant.coeff_bits)
    nb = cfg.quant.coeff_bits(i);
    q_design = quantize_design_coeffs(design, nb, cfg.quant.frac_bits(nb));
    q_report = evaluate_cascade(q_design, fs_in, cfg.passband_hz, cfg.max_ripple_db, cfg.min_stopband_db);

    fprintf('    %2d-bit: ripple=%.4f dB, stop=%.2f dB => %s\n', ...
        nb, q_report.passband_ripple_db, q_report.stopband_atten_db, string(q_report.pass_fail));

    if q_report.pass_fail && nb < best_bits
        best_idx = i;
        best_bits = nb;
        best_report = q_report;
    end
end

if best_idx > 0
    summary.best_bits = best_bits;
    summary.best_ripple_db = best_report.passband_ripple_db;
    summary.best_stopband_db = best_report.stopband_atten_db;
    summary.best_passband_max_db = best_report.passband_pos_dev_db;
    summary.best_passband_min_db = best_report.passband_neg_dev_db;
    summary.best_pass = true;
    fprintf('    Recommended coeff width: %d-bit\n', best_bits);
else
    fprintf('    No tested coefficient width passed.\n');
end
end

function q_design = quantize_design_coeffs(design, total_bits, frac_bits)
q_design = design;
scale = 2^frac_bits;
max_int = 2^(total_bits - 1) - 1;
min_int = -2^(total_bits - 1);

for k = 1:numel(design.stage)
    b = design.stage(k).b(:);
    q_int = round(b * scale);
    q_int = min(max(q_int, min_int), max_int);
    q_design.stage(k).b = (q_int / scale).';
    q_design.stage(k).quant_coeff_bits = total_bits;
    q_design.stage(k).quant_frac_bits = frac_bits;
end
end

function summary = summarize_fixed_datapath_audit(design, fs_in, cfg)
summary.best_bits = NaN;
summary.best_ripple_db = NaN;
summary.best_stopband_db = NaN;
summary.best_passband_max_db = NaN;
summary.best_passband_min_db = NaN;
summary.best_pass = false;

if ~cfg.quant.enable
    return;
end

fprintf('  Fixed-point datapath audit:\n');

best_idx = 0;
best_bits = inf;
best_report = struct('passband_ripple_db', NaN, 'stopband_atten_db', NaN, ...
    'pb_pass', false, 'sb_pass', false, 'pass_fail', false);

for i = 1:numel(cfg.quant.coeff_bits)
    nb = cfg.quant.coeff_bits(i);
    fp_design = realize_fixed_datapath_response(design, cfg.quant.data_bits, cfg.quant.data_frac_bits, ...
        nb, cfg.quant.frac_bits(nb), cfg.quant.acc_guard_bits);
    fp_report = evaluate_cascade(fp_design, fs_in, cfg.passband_hz, cfg.max_ripple_db, cfg.min_stopband_db);

    fprintf('    %2d-bit coeff + %2d-bit data: ripple=%.4f dB, stop=%.2f dB => %s\n', ...
        nb, cfg.quant.data_bits, fp_report.passband_ripple_db, fp_report.stopband_atten_db, string(fp_report.pass_fail));

    if fp_report.pass_fail && nb < best_bits
        best_idx = i;
        best_bits = nb;
        best_report = fp_report;
    end
end

if best_idx > 0
    summary.best_bits = best_bits;
    summary.best_ripple_db = best_report.passband_ripple_db;
    summary.best_stopband_db = best_report.stopband_atten_db;
    summary.best_passband_max_db = best_report.passband_pos_dev_db;
    summary.best_passband_min_db = best_report.passband_neg_dev_db;
    summary.best_pass = true;
    fprintf('    Recommended fixed-point coeff width: %d-bit\n', best_bits);
else
    fprintf('    No tested fixed-point datapath width passed.\n');
end
end

function fp_design = realize_fixed_datapath_response(design, data_bits, data_frac_bits, coeff_bits, coeff_frac_bits, acc_guard_bits)
fp_design = design;
impulse_len = estimate_impulse_length(design);
impulse_int = zeros(impulse_len, 1);
impulse_int(1) = 2^(data_bits - 1) - 1;

stage_in = impulse_int;
for k = 1:numel(design.stage)
    coeff = design.stage(k).b(:);
    q_coeff = quantize_vector(coeff, coeff_bits, coeff_frac_bits);
    stage_out = fixed_fir_interpolator(stage_in, q_coeff, design.stage(k).L, ...
        data_bits, data_frac_bits, coeff_bits, coeff_frac_bits, acc_guard_bits);

    fp_design.stage(k).b = double(stage_out(:)).' / double(impulse_int(1));
    fp_design.stage(k).quant_coeff_bits = coeff_bits;
    fp_design.stage(k).quant_data_bits = data_bits;
    fp_design.stage(k).quant_acc_guard_bits = acc_guard_bits;
    stage_in = stage_out;
end
end

function n = estimate_impulse_length(design)
n = 1;
for k = 1:numel(design.stage)
    n = n * design.stage(k).L + numel(design.stage(k).b) + 32;
end
n = max(n, 1024);
end

function y_int = fixed_fir_interpolator(x_int, h_float, L, data_bits, data_frac_bits, ~, coeff_frac_bits, acc_guard_bits)
h_int = round(h_float(:) * 2^coeff_frac_bits);
x_up = upsample(double(x_int(:)), L);
conv_int = conv(x_up, double(h_int(:)));

rounding = 2^(coeff_frac_bits - 1);
y_scaled = floor((conv_int + rounding) / 2^coeff_frac_bits);
y_int = saturate_to_bits(y_scaled, data_bits + acc_guard_bits);
y_int = saturate_to_bits(y_int, data_bits);
end

function export_rtl_reference_vectors(result_dir, fs_values, modes, coeff_bits, ...
    frac_bits, data_bits, acc_guard_bits)
% Generate exact 24-bit streaming vectors for an independent RTL comparison.
test_input = [0; 1048576; -524288; 2097152; -1572864; 262144];
rows = table();

for fs_idx = 1:numel(fs_values)
    loaded = load(fullfile(result_dir, sprintf('shared_design_meta_fs%d.mat', fs_values(fs_idx))));
    design = loaded.design;
    stage_data = test_input;

    for stage_idx = 1:numel(design.stage)
        stage_data = fixed_fir_interpolator(stage_data, design.stage(stage_idx).b, ...
            design.stage(stage_idx).L, data_bits, data_bits-1, coeff_bits, ...
            frac_bits, acc_guard_bits);

        mode_idx = find(arrayfun(@prefix_stage_count, modes) == stage_idx, 1);
        if isempty(mode_idx)
            continue;
        end

        mode_id = (fs_idx-1) * numel(modes) + mode_idx - 1;
        expected_count = numel(test_input) * modes(mode_idx);
        expected = stage_data(1:expected_count);
        vector_name = sprintf('expected_mode%d.hex', mode_id);
        fid = fopen(fullfile(result_dir, vector_name), 'w');
        assert(fid >= 0, 'Unable to create %s', vector_name);
        cleanup = onCleanup(@() fclose(fid)); %#ok<NASGU>
        for value_idx = 1:numel(expected)
            word = mod(round(expected(value_idx)), 2^data_bits);
            fprintf(fid, '%06X\n', uint32(word));
        end
        clear cleanup;

        new_row = table(mode_id, fs_values(fs_idx), modes(mode_idx), expected_count, ...
            string(vector_name), 'VariableNames', ...
            {'mode_id','fs_in_hz','interpolation_x','sample_count','file'});
        rows = [rows; new_row]; %#ok<AGROW>
    end
end

writetable(rows, fullfile(result_dir, 'rtl_reference_vectors.csv'));
end

function summary = export_shared_coeff_rom(result_dir, rtl_dir, coeff_bits, frac_bits)
% Pack exactly four shared stages per input sample rate into one synchronous ROM.
fs_values = [44100, 48000];
factors = [2, 2, 2, 16];
rom_data = [];
rows = table();

for fs_idx = 1:numel(fs_values)
    for stage_idx = 1:numel(factors)
        filename = sprintf('coeff_fs%d_shared_stage%d_L%d.csv', ...
            fs_values(fs_idx), stage_idx, factors(stage_idx));
        coeff = readmatrix(fullfile(result_dir, filename));
        quantized = round(coeff(:) * 2^frac_bits);
        quantized = min(max(quantized, -2^(coeff_bits-1)), 2^(coeff_bits-1)-1);
        base = numel(rom_data);
        rom_data = [rom_data; quantized]; %#ok<AGROW>

        new_row = table(fs_idx-1, fs_values(fs_idx), stage_idx, factors(stage_idx), ...
            numel(quantized), base, 'VariableNames', ...
            {'fs_id','fs_in_hz','stage','stage_factor','coefficient_count','rom_base'});
        rows = [rows; new_row]; %#ok<AGROW>
    end
end

if ~exist(rtl_dir, 'dir')
    mkdir(rtl_dir);
end
writetable(rows, fullfile(result_dir, 'shared_coeff_map.csv'));
writematrix(rom_data, fullfile(result_dir, 'shared_coeff_rom_decimal.csv'));

rom_path = fullfile(rtl_dir, 'shared_cascade_coeff_rom.v');
fid = fopen(rom_path, 'w');
assert(fid >= 0, 'Unable to create %s', rom_path);
cleanup = onCleanup(@() fclose(fid)); %#ok<NASGU>

addr_bits = ceil(log2(numel(rom_data)));
fprintf(fid, '`timescale 1ns/1ps\n\n');
fprintf(fid, '// Auto-generated by matlab/shared_cascade_model.m. Do not edit manually.\n');
fprintf(fid, 'module shared_cascade_coeff_rom (\n');
fprintf(fid, '    input  wire                  clk,\n');
fprintf(fid, '    input  wire [%d:0]           addr,\n', addr_bits-1);
fprintf(fid, '    output reg  signed [%d:0]    data\n', coeff_bits-1);
fprintf(fid, ');\n\n');
fprintf(fid, '    localparam integer ROM_DEPTH = %d;\n', numel(rom_data));
fprintf(fid, '    (* rom_style = "block" *) reg signed [%d:0] mem [0:ROM_DEPTH-1];\n', coeff_bits-1);
fprintf(fid, '    integer i;\n\n');
fprintf(fid, '    initial begin\n');
fprintf(fid, '        for (i = 0; i < ROM_DEPTH; i = i + 1)\n');
fprintf(fid, '            mem[i] = %d''sd0;\n', coeff_bits);
for coeff_idx = 1:numel(rom_data)
    value = rom_data(coeff_idx);
    if value < 0
        fprintf(fid, '        mem[%d] = -%d''sd%d;\n', coeff_idx-1, coeff_bits, abs(value));
    else
        fprintf(fid, '        mem[%d] = %d''sd%d;\n', coeff_idx-1, coeff_bits, value);
    end
end
fprintf(fid, '    end\n\n');
fprintf(fid, '    always @(posedge clk)\n');
fprintf(fid, '        data <= mem[addr];\n\n');
fprintf(fid, 'endmodule\n');

summary = table(numel(fs_values), height(rows), numel(rom_data), addr_bits, coeff_bits, ...
    'VariableNames', {'sample_rate_count','shared_stage_count','rom_words', ...
    'rom_address_bits','rom_word_bits'});
writetable(summary, fullfile(result_dir, 'shared_rom_summary.csv'));
end

function q = quantize_vector(x, total_bits, frac_bits)
scale = 2^frac_bits;
q = round(x * scale) / scale;
q = min(max(q, -2^(total_bits-1)/scale), (2^(total_bits-1)-1)/scale);
end

function y = saturate_to_bits(x, total_bits)
max_val = 2^(total_bits - 1) - 1;
min_val = -2^(total_bits - 1);
y = min(max(round(x), min_val), max_val);
end
