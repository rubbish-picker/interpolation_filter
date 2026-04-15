# interpolation_filter

最小可复现版本，仅保留：

- MATLAB 设计脚本
- 6 组 RTL 与行为仿真 testbench
- 系数导出结果 `coeff_*.csv`
- Vivado post-impl 导出 TCL
- ModelSim SDF 回标 timing testbench

## 目录

- `anotherversion/interp_filter_project.m`：滤波器设计/审计/系数导出
- `anotherversion/rtl/`：44.1k / 48k，4x / 8x / 128x RTL 与行为仿真 tb
- `anotherversion/fpga/top_module.v`：顶层选择封装
- `anotherversion/results/coeff_*.csv`：MATLAB 导出的最小系数文件
- `anotherversion/postsim/run_postimpl*.tcl`：Vivado 综合布局布线并导出 timesim/sdf
- `anotherversion/postsim/*_timing_tb.v`：ModelSim SDF 回标后仿 tb
- `anotherversion/tools/run_postsim_regression.py`：后仿回归脚本

## 复现环境

- MATLAB（需 `firpmord` / `firpm` / `kaiserord` 等信号处理函数）
- Vivado 2018.3
- ModelSim SE 10.5

如本机安装路径不同，请先修改：

- `anotherversion/tools/run_postsim_regression.py`
  - `MODELSIM_BIN`
  - `MODELSIM_LICENSE`
  - `VIVADO_VERILOG`

## 复现步骤

### 1. 重新生成系数

在 MATLAB 中进入：

- `anotherversion/`

运行：

```matlab
interp_filter_project
```

会重新生成 `results/coeff_*.csv`。

### 2. 行为仿真

示例（Icarus Verilog）：

```powershell
iverilog -g2012 -o sim.out anotherversion/rtl/interp_44k1_4x_fir.v anotherversion/rtl/interp_44k1_4x_fir_tb.v
vvp sim.out
```

其它 5 组配置同理。

### 3. Vivado 导出 post-impl 网表与 SDF

示例：

```powershell
vivado -mode batch -source anotherversion/postsim/run_postimpl_44k1_4x.tcl
```

会生成对应的 timesim / sdf / report（这些大文件默认不进 git）。

### 4. ModelSim SDF 回标后仿

统一回归：

```powershell
python anotherversion/tools/run_postsim_regression.py
```

脚本会：

- 编译 Vivado primitive / glbl
- 编译 post-impl 网表与 timing tb
- 做 SDF backannotation
- 比对软件参考输出

## git 保留原则

仓库只保留“别人拿到后能重新生成结果”的最小输入与脚本；
以下内容默认不进 git：

- Vivado / ModelSim / XSim 工作目录
- timesim / sdf 导出物
- 各类 `.log` / `.jou` / `transcript`
- 临时图、缓存、回归输出文本
