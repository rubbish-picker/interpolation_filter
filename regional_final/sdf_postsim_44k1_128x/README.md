# 44.1 kHz / 128x SDF 后仿结果

本目录整理 44.1 kHz 输入、128 倍插值目标 FIR 核的 post-implementation SDF 后仿结果。

## 仿真对象

| 项目 | 内容 |
|---|---|
| RTL/网表模块 | `interp_44k1_128x_fir` |
| 输入采样率 | 44.1 kHz |
| 插值倍率 | 128x |
| 输出采样率 | 5.6448 MHz |
| 器件 | `xc7a35tfgg484-2` |
| Vivado 版本 | 2017.4 |
| 仿真器 | ModelSim SE-64 10.4 |
| 后仿时钟 | 40 ns |

## 使用文件

| 文件 | 说明 |
|---|---|
| `interp_44k1_128x_fir_timesim.v` | Vivado 布局布线后 timing simulation netlist |
| `interp_44k1_128x_fir_timesim.sdf` | Vivado 布局布线后 SDF 延迟文件 |
| `interp_44k1_128x_fir_sdf_tb.v` | 本次专用 SDF 后仿 testbench |
| `run_sdf_postsim_44k1_128x.ps1` | 可复现实验脚本 |
| `compile.log` | ModelSim 编译日志 |
| `sdf_postsim_44k1_128x.log` | SDF 后仿运行日志 |
| `sdf_postsim_outputs_44k1_128x.txt` | 后仿输出样本文本记录 |

## 结果摘要

| 项目 | 结果 |
|---|---:|
| 输入样本数 | 13 |
| 理论输出样本数 | 1664 |
| SDF 后仿实际输出样本数 | 1664 |
| 输出数量结论 | 通过 |
| ModelSim 编译错误 | 0 |
| ModelSim 编译警告 | 0 |
| ModelSim 仿真 Error/Fatal | 0 |
| SDF 3261 匹配警告 | 8843 |
| SDF 3262 匹配警告 | 14067 |
| ModelSim 总 Warning | 22910 |

后仿日志结尾摘要为：

```text
SDF_POSTSIM_44K1_128X summary: inputs=13 outputs=1664 expected_outputs=1664 pass=1
Errors: 0, Warnings: 22910
```

## 说明

本次仿真使用 `-sdfmax` 对 Vivado 生成的 SDF 进行最大延迟回标，并使用 `-sdfnoerror` 将 SDF 匹配问题降级为 warning。日志中的 3261/3262 警告主要来自 SDF 中部分 specify path 或 timing constraint 与 ModelSim 使用的 Xilinx unisim 模型条目不完全匹配；它们没有导致仿真终止，也没有产生 Error/Fatal。

结合 Vivado timing report 中 WNS=20.711 ns、WHS=0.134 ns、TNS=0 ns、THS=0 ns 的结果，可以说明 44.1 kHz、128 倍目标 FIR 核在布局布线后仍保持功能输出数量正确，并满足 40 ns 时钟约束。
