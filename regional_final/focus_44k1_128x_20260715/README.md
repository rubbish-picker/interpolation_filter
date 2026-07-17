# 分区决赛聚焦组数据：44.1 kHz / 128x

本目录只整理分区决赛现场重点展示的一组数据：

- 输入采样率：44.1 kHz
- 插值倍率：128x
- 输出采样率：5.6448 MHz
- RTL 模块：`interp_44k1_128x_fir`

所有文件均从工程现有结果中复制得到，源数据未移动。

## 目录说明

| 目录 | 内容 |
|---|---|
| `matlab_model/` | MATLAB 设计元数据、三级 FIR 系数、全模式审核表 |
| `figures/` | 44.1 kHz / 128x 级联频率响应图 |
| `rtl_function_sim/` | Icarus Verilog RTL 功能仿真编译产物与运行日志 |
| `post_impl_core/` | Vivado 后实现单核资源、时序、功耗、DRC、SDF、网表与 DCP |
| `summaries/` | RTL 仿真汇总、资源汇总表 |

## 关键结果

| 项目 | 结果 |
|---|---|
| MATLAB 通带波动峰峰值 | 0.03099 dB |
| MATLAB 阻带衰减 | 77.58 dB |
| RTL 输入样本数 | 13 |
| RTL 输出样本数 | 1664 |
| 理论输出样本数 | 13 x 128 = 1664 |
| Vivado LUT | 1031 / 4.96% |
| Vivado FF | 1559 / 3.75% |
| Vivado DSP48E1 | 3 / 3.33% |
| Vivado RAMB18 | 0 / 0.00% |
| Vivado WNS/WHS | 20.711 ns / 0.134 ns |
| Vivado 片上功耗估算 | 0.076 W |

## 主要文件

### MATLAB 与频响

- `matlab_model/audit_summary.csv`
- `matlab_model/coeff_fs44100_mode128_stage1_L2.csv`
- `matlab_model/coeff_fs44100_mode128_stage2_L2.csv`
- `matlab_model/coeff_fs44100_mode128_stage3_L32.csv`
- `matlab_model/design_meta_fs44100_mode128.mat`
- `figures/response_fs44100_mode128.png`（0 至 200 kHz 全频段响应）
- `figures/response_fs44100_mode128_passband.png`（0 至 20 kHz 通带响应）

### RTL 功能仿真

- `rtl_function_sim/interp_44k1_128x_fir.vvp`
- `rtl_function_sim/interp_44k1_128x_fir_run.log`

### Vivado 后实现单核数据

- `post_impl_core/interp_44k1_128x_fir_utilization.rpt`
- `post_impl_core/interp_44k1_128x_fir_timing.rpt`
- `post_impl_core/interp_44k1_128x_fir_power.rpt`
- `post_impl_core/interp_44k1_128x_fir_route_status.rpt`
- `post_impl_core/interp_44k1_128x_fir_drc.rpt`
- `post_impl_core/interp_44k1_128x_fir_timesim.v`
- `post_impl_core/interp_44k1_128x_fir_timesim.sdf`
- `post_impl_core/interp_44k1_128x_fir_routed.dcp`

## 原始来源

- RTL 仿真来源：`regional_final/rtl_function_simulation_results/`
- MATLAB 结果来源：`regional_final/matlab_results/results/`
- 频响图片来源：`regional_final/technical_document_latex/figures/`
- Vivado 后实现来源：`regional_final/resource_20260715/fir_cores/interp_44k1_128x_fir/`
