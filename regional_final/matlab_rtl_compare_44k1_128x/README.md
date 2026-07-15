# MATLAB 定点模型与 RTL 输出逐点对比

本目录保存 44.1 kHz 输入、128 倍插值目标 FIR 核的数值一致性验证结果。

## 对比方法

1. 使用 `regional_final/matlab_results` 中 MATLAB 导出的三阶段 FIR 系数。
2. 将系数量化为 Q17，按照 RTL 中的 50 bit 累加、加 `2^16` 舍入、右移 17 位和 24 bit 饱和规则生成定点参考输出。
3. 从 RTL 功能仿真日志中提取 `dout` 序列，与定点参考输出逐点比较。
4. 若 SDF 后仿输出文件存在，同时提取 SDF 后仿 `dout` 序列进行同样比较。

## 结果摘要

| 对比对象 | 输出点数 | 是否完全一致 | 不一致点数 | 最大绝对误差/LSB |
|---|---:|---:|---:|---:|
| RTL 功能仿真输出 | 1664 | 1 | 0 | 0 |
| SDF 后仿输出 | 1664 | 1 | 0 | 0 |

其中 `是否完全一致=1` 表示逐点完全一致。

## 关键结论

RTL 功能仿真输出与 MATLAB 定点参考模型 **1664 点逐点完全一致**，最大绝对误差为 **0 LSB**。这说明 RTL 中的三级多相遍历、系数表、乘加累加、舍入与饱和逻辑和 MATLAB 定点模型一致。

## 文件说明

| 文件 | 说明 |
|---|---|
| `compare_matlab_rtl_44k1_128x.py` | 生成本目录结果的可复现脚本 |
| `matlab_fixed_stage_summary.csv` | 三阶段定点模型样本数和系数统计 |
| `matlab_fixed_reference_44k1_128x.csv` | MATLAB 定点参考输出 |
| `rtl_function_sim_vs_matlab_compare_44k1_128x.csv` | RTL 功能仿真逐点对比 |
| `sdf_postsim_vs_matlab_compare_44k1_128x.csv` | SDF 后仿逐点对比，若 SDF 输出存在 |
| `comparison_summary.csv` | 汇总误差指标 |
