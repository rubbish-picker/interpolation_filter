# RTL 功能仿真运行记录

## 运行时间

本次在当前工程目录下使用 Icarus Verilog 进行 RTL 功能仿真。

## 使用工具

- 编译器：`iverilog`
- 运行器：`vvp`

工具路径：

```text
D:\iverilog\bin\iverilog.exe
D:\iverilog\bin\vvp.exe
```

## 仿真对象

本次完成 6 个插值滤波器 RTL 模块的功能仿真：

| 模块 | 输入采样率 | 插值倍率 | 对应 testbench |
|---|---:|---:|---|
| `interp_44k1_4x_fir` | 44.1 kHz | 4x | `interp_44k1_4x_fir_tb.v` |
| `interp_44k1_8x_fir` | 44.1 kHz | 8x | `interp_44k1_8x_fir_tb.v` |
| `interp_44k1_128x_fir` | 44.1 kHz | 128x | `interp_44k1_128x_fir_tb.v` |
| `interp_48k_4x_fir` | 48 kHz | 4x | `interp_48k_4x_fir_tb.v` |
| `interp_48k_8x_fir` | 48 kHz | 8x | `interp_48k_8x_fir_tb.v` |
| `interp_48k_128x_fir` | 48 kHz | 128x | `interp_48k_128x_fir_tb.v` |

## 仿真输入

testbench 输入序列包含：

- 1 个满幅正样本
- 8 个零样本
- 若干正负测试样本

总输入样本数为 13 个。

## 输出数量检查

| 模块 | 编译结果 | 运行结果 | 输出样本数 | 理论输出样本数 | 结果 |
|---|---:|---:|---:|---:|---|
| `interp_44k1_4x_fir` | 通过 | 通过 | 52 | 13 x 4 = 52 | 通过 |
| `interp_44k1_8x_fir` | 通过 | 通过 | 104 | 13 x 8 = 104 | 通过 |
| `interp_44k1_128x_fir` | 通过 | 通过 | 1664 | 13 x 128 = 1664 | 通过 |
| `interp_48k_4x_fir` | 通过 | 通过 | 52 | 13 x 4 = 52 | 通过 |
| `interp_48k_8x_fir` | 通过 | 通过 | 104 | 13 x 8 = 104 | 通过 |
| `interp_48k_128x_fir` | 通过 | 通过 | 1664 | 13 x 128 = 1664 | 通过 |

## 日志文件

仿真输出已保存到：

```text
sim_results/
```

主要文件：

```text
sim_results/rtl_sim_summary.txt
sim_results/interp_44k1_4x_fir_run.log
sim_results/interp_44k1_8x_fir_run.log
sim_results/interp_44k1_128x_fir_run.log
sim_results/interp_48k_4x_fir_run.log
sim_results/interp_48k_8x_fir_run.log
sim_results/interp_48k_128x_fir_run.log
```

## 仿真结论

6 个 RTL 插值滤波器均可成功编译并完成功能仿真。输出样本数量与插值倍率严格对应，说明各模式的基本插值输出节拍正确。

需要注意：本次 Icarus Verilog 仿真主要验证 RTL 功能流程和输出数量关系，不包含 Vivado 后实现 SDF 时序回标，也未对所有输出样本与 MATLAB 参考模型逐点比对。若用于最终提交，建议继续补充 ModelSim SDF 后仿或软件参考逐点比对结果。

## MATLAB 运行状态

尝试重新运行 MATLAB 指标审计和频响图生成时，MATLAB 启动失败，报错为 MathWorks 服务通信错误：

```text
无法与所需的 MathWorks 服务通信(错误 5201)
```

因此本次没有重新生成 MATLAB 频响图片。当前可使用已有文件：

```text
results/audit_summary.csv
```

作为 MATLAB 数值审计结果。
