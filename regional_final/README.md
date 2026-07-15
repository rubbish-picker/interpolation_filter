# Regional Final Package

本目录整理分区决赛阶段形成的提交材料、实验数据、报告源码、答辩准备资料和可复现实验结果。工程源码主体不在本目录内移动；本目录主要用于集中保存报告和验证证据。

## 目录标注

| 目录 | 内容说明 |
|---|---|
| `technical_document_latex/` | 技术文档 LaTeX 源码、最终 PDF、图表资源和系数表。最终报告文件为 `report.pdf`，源码为 `report.tex`。 |
| `ppt_defense_guidance/` | 10 分钟答辩 PPT 制作指导文档，包含 MATLAB/RTL 技术讲解、逐页大纲和答辩问答。 |
| `matlab_results/` | MATLAB 频响审核结果、各模式 FIR 系数导出和响应图。 |
| `rtl_function_simulation_results/` | 六种模式 RTL 功能仿真日志和输出数量汇总。 |
| `matlab_rtl_compare_44k1_128x/` | 44.1 kHz、128 倍目标模式 MATLAB 定点参考模型与 RTL/SDF 输出逐点对比结果。 |
| `sdf_postsim_44k1_128x/` | 44.1 kHz、128 倍目标 FIR 核 post-implementation SDF 后仿材料与结果摘要。 |
| `fpga_usage_simulation_results/` | Vivado 资源、时序、功耗复跑脚本、汇总表和各顶层报告。 |
| `focus_44k1_128x_20260715/` | 面向 44.1 kHz、128 倍目标模式的重点数据归档，便于快速查找分区决赛关注结果。 |
| `document_drafts/` | 技术文档早期思路、提交材料整理和草稿。 |
| `vivado_logs/` | Vivado 运行过程相关日志归档。 |

## 关键结论

44.1 kHz 输入、128 倍插值目标模式的输出采样率为 5.6448 MHz。MATLAB 审核结果显示通带波动峰峰值为 0.03099 dB，阻带衰减为 77.58 dB。RTL 功能仿真对 13 个输入样本输出 1664 个样本，与理论值 `13 x 128` 一致，并与 MATLAB 定点参考模型逐点完全一致，最大误差为 0 LSB。SDF 后仿输出同样为 1664 点，并与 MATLAB 定点参考模型逐点一致。

Vivado 复跑结果显示，44.1 kHz、128 倍单模式 FIR 核占用 1031 个 LUT、1559 个 FF、3 个 DSP 和 0 个 BRAM，40 ns 时钟约束下 WNS 为 20.711 ns。完整 TFT/DAC 展示顶层占用 10647 个 LUT、18386 个 FF、13 个 DSP48E1 和 4 个 RAMB18，20 ns 时钟约束下 WNS 为 3.102 ns。

## 提交说明

Git 提交中保留报告、图表、CSV 汇总、仿真脚本、后仿输入文件、Vivado 报告和答辩资料。Vivado/ModelSim/LaTeX 可再生成的缓存、中间数据库、临时日志和备份 PDF 已通过根目录 `.gitignore` 排除。
