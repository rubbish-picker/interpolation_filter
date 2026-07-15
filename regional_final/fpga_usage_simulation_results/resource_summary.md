# Non-Project 资源仿真汇总

运行时间：2026-07-15  
工具版本：Vivado 2017.4  
器件型号：`xc7a35tfgg484-2`  
运行方式：Vivado Non-Project Tcl flow  
结果目录：`regional_final/resource_nonproject_20260715`

## 运行入口

- 主脚本：`run_all_resource_nonproject.tcl`
- Vivado 日志：`vivado_resource.log`
- Vivado 控制台输出：`vivado_console.log`
- 六个 FIR 单核报告目录：`fir_cores/<module_name>/`
- 最终上板展示 top 报告目录：`tft_top/`

六个 FIR 单核使用 `create_clock -period 40.000` 作为资源/时序约束。最终上板展示 top 使用 `anotherversion/fpga/board_tft.xdc`，主时钟周期为 20 ns；同时对 TFT 显示渲染路径添加了 `setup 4 / hold 3` 的多周期约束，Vivado 匹配到 14 个 `pixel_rgb_latched_reg` 端点。

## 六个 FIR 核资源与时序

| 模块 | 输入采样率 | 插值倍数 | LUT | FF | DSP | RAMB18 | BRAM Tile | WNS/ns | WHS/ns | 总功耗/W | 路由错误 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `interp_44k1_4x_fir` | 44.1 kHz | 4x | 743 / 3.57% | 1385 / 3.33% | 2 | 2 | 1 | 21.855 | 0.141 | 0.075 | 0 |
| `interp_44k1_8x_fir` | 44.1 kHz | 8x | 812 / 3.90% | 1632 / 3.92% | 1 | 2 | 1 | 18.944 | 0.135 | 0.075 | 0 |
| `interp_44k1_128x_fir` | 44.1 kHz | 128x | 1031 / 4.96% | 1559 / 3.75% | 3 | 0 | 0 | 20.711 | 0.134 | 0.076 | 0 |
| `interp_48k_4x_fir` | 48 kHz | 4x | 626 / 3.01% | 953 / 2.29% | 2 | 0 | 0 | 22.807 | 0.129 | 0.074 | 0 |
| `interp_48k_8x_fir` | 48 kHz | 8x | 599 / 2.88% | 1174 / 2.82% | 1 | 0 | 0 | 21.031 | 0.116 | 0.073 | 0 |
| `interp_48k_128x_fir` | 48 kHz | 128x | 900 / 4.33% | 1080 / 2.60% | 3 | 0 | 0 | 20.826 | 0.150 | 0.076 | 0 |

说明：FIR 单核是作为独立顶层单独实现，没有加载板级引脚约束，因此 DRC 中会出现 `NSTD-1` 和 `UCIO-1` Critical Warning。这两项来自 standalone 单核端口没有绑定实际管脚，不影响单核资源、时序和路由结果；这些单核本次也没有生成 bitstream。

## 最终上板展示 Top

最终上板展示 top 为 `interpolation_filter_tft_top`，源码入口是 `anotherversion/fpga/top_module_tft.v`。

| 项目 | 使用量 | 可用量 | 占用率 |
|---|---:|---:|---:|
| Slice LUTs | 10647 | 20800 | 51.19% |
| Slice Registers | 18386 | 41600 | 44.20% |
| DSP48E1 | 13 | 90 | 14.44% |
| RAMB18 | 4 | 100 | 4.00% |
| Block RAM Tile | 2 | 50 | 4.00% |
| Bonded IOB | 44 | 250 | 17.60% |
| BUFGCTRL | 1 | 32 | 3.13% |

| 项目 | 结果 |
|---|---:|
| WNS | 3.102 ns |
| TNS | 0.000 ns |
| WHS | 0.016 ns |
| THS | 0.000 ns |
| TNS failing endpoints | 0 |
| THS failing endpoints | 0 |
| Logical nets | 35359 |
| Fully routed nets | 27171 |
| Routing errors | 0 |
| Total on-chip power | 0.107 W |
| Dynamic power | 0.035 W |
| Device static power | 0.072 W |

最终 top 的 DRC 结果为 52 个 Warning、0 个 Error、0 个 Critical Warning。Warning 类型为 DSP48 输入/输出流水建议：

| Rule | Severity | Description | Violations |
|---|---|---|---:|
| DPIP-1 | Warning | Input pipelining | 26 |
| DPOP-1 | Warning | PREG Output pipelining | 13 |
| DPOP-2 | Warning | MREG Output pipelining | 13 |

## 输出文件结构

每个 FIR 单核目录下包含：

- `*_utilization.rpt`
- `*_utilization_hier.rpt`
- `*_timing.rpt`
- `*_power.rpt`
- `*_route_status.rpt`
- `*_drc.rpt`
- `*_routed.dcp`
- `*_timesim.v`
- `*_timesim.sdf`

最终 top 目录 `tft_top/` 下包含：

- `interpolation_filter_tft_top_utilization.rpt`
- `interpolation_filter_tft_top_utilization_hier.rpt`
- `interpolation_filter_tft_top_timing.rpt`
- `interpolation_filter_tft_top_power.rpt`
- `interpolation_filter_tft_top_route_status.rpt`
- `interpolation_filter_tft_top_drc.rpt`
- `interpolation_filter_tft_top_routed.dcp`

结构化表格另存为 `resource_summary.csv`。
