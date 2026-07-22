# PowerShell 脚本说明

以下命令都在仓库根目录运行。默认工具位置为：

- Vivado：`D:\vivado\Vivado\2018.1\bin\vivado.bat`
- Icarus Verilog：`C:\iverilog\bin`
- ModelSim：`D:\softwares\Modelsim_win64_SE_10.5_and_crack`

如安装位置不同，可设置环境变量 `VIVADO_BAT`、`IVERILOG_EXE`、
`VVP_EXE`、`PYTHON_EXE`、`MODELSIM_BIN`、`MODELSIM_LICENSE` 和
`VIVADO_VERILOG`。

## 最常用的烧录流程

### 代码改完后重新生成并烧录：一键方式

```powershell
.\fpga_workflow.ps1 rebuild-program
```

对应分项脚本：

```powershell
.\scripts\08_rebuild_and_program.ps1
```

该流程先根据当前源码重新生成 `interpolation_filter_tft_top.bit`，生成成功后
才进入烧录阶段。烧录脚本会停下来提示上电，按回车后才访问 JTAG。

### 代码改完后重新生成并烧录：分步方式

第一步，板子保持断电，生成新位流：

```powershell
.\scripts\05_build_tft_bitstream.ps1
```

第二步，确认新位流的生成时间和 SHA256 后直接烧录：

```powershell
.\scripts\07_program_tft_sram.ps1
```

第二步会停下来等待手动上电。这里烧入的是 FPGA SRAM，断电后会失效。

### 不改代码，直接重烧现有位流

```powershell
.\fpga_workflow.ps1 program
```

或者：

```powershell
.\scripts\07_program_tft_sram.ps1
```

这个流程不会运行综合、布局或布线，只会显示现有位流的生成时间和 SHA256，
随后等待手动上电并烧录。如果位流不存在，脚本会直接报错，不会自行生成。

## 实测频率响应扫频位流

扫频测量使用独立位流，不会覆盖正式的 `interpolation_filter_tft_top.bit`：

```powershell
# 构建并烧录扫频位流
.\fpga_workflow.ps1 sweep-rebuild-program

# 只构建
.\fpga_workflow.ps1 sweep-build

# 直接烧录已有扫频位流
.\fpga_workflow.ps1 sweep-program
```

扫频位流中，SW9 选择上一个频点、SW10 选择下一个频点，TFT 显示
`F00`～`F15`。完整频点表和示波器操作见
`reference\实测频率响应操作说明.md`。

## 各分项脚本用途

| 脚本 | 用途 | 是否访问板子 |
| --- | --- | --- |
| `common.ps1` | 公共路径、UTF-8、工具定位和错误检查，由其他脚本调用 | 否 |
| `01_run_rtl_sim.ps1` | 用 Icarus Verilog 跑 44.1 kHz/48 kHz、4x/8x/128x 共六种 RTL 行为仿真，并检查输出数量 | 否 |
| `02_run_core_impl.ps1` | 用 Vivado 分别实现六个 FIR 核，输出纯滤波器资源、时序报告以及时序网表/SDF | 否 |
| `03_run_postsim.ps1` | 用 ModelSim 对六种模式进行带 SDF 的实现后仿真；加 `-GenerateNetlists` 可先重新生成网表 | 否 |
| `04_run_board_reports.ps1` | 生成 AD/DA 板级设计和完整 TFT 展示设计的利用率、时序、功耗等报告 | 否 |
| `05_build_tft_bitstream.ps1` | 根据当前源码重新综合、布局布线并生成主程序位流 | 否 |
| `06_detect_jtag.ps1` | 等待手动上电后检测 JTAG 链和 FPGA 器件 | 是 |
| `07_program_tft_sram.ps1` | 不重新构建，直接把现有主程序位流烧入 FPGA SRAM | 是 |
| `08_rebuild_and_program.ps1` | 代码修改后的一键构建并烧录；构建结束后仍会停下来等待上电 | 仅最后一步 |
| `09_build_frequency_sweep.ps1` | 构建独立的实测频率响应扫频位流 | 否 |
| `10_program_frequency_sweep.ps1` | 烧录已有的扫频位流到 FPGA SRAM | 是 |
| `11_rebuild_and_program_frequency_sweep.ps1` | 一键构建并烧录扫频位流 | 仅最后一步 |
| `run_all.ps1` | 执行全部离线仿真、报告和位流构建；默认不烧录，加 `-Program` 才烧录 | 默认否 |

## 统一入口

根目录的 `fpga_workflow.ps1` 是统一调度脚本：

```powershell
.\fpga_workflow.ps1 sim
.\fpga_workflow.ps1 core-reports
.\fpga_workflow.ps1 postsim
.\fpga_workflow.ps1 postsim -GenerateNetlists
.\fpga_workflow.ps1 board-reports
.\fpga_workflow.ps1 build
.\fpga_workflow.ps1 detect
.\fpga_workflow.ps1 program
.\fpga_workflow.ps1 rebuild-program
.\fpga_workflow.ps1 sweep-build
.\fpga_workflow.ps1 sweep-program
.\fpga_workflow.ps1 sweep-rebuild-program
.\fpga_workflow.ps1 all
```

其中：

- `build`：只根据当前代码生成新位流，不访问板子。
- `program`：只烧录已有位流，不重新构建。
- `rebuild-program`：根据当前代码生成新位流，然后等待上电并烧录。
- `sweep-build`：生成独立的扫频测量位流，不覆盖正式位流。
- `sweep-program`：直接烧录已有扫频测量位流。
- `sweep-rebuild-program`：生成扫频位流，然后等待上电并烧录。
- `all`：完整离线验证并生成位流，默认不访问板子。
- `all -Program`：完整离线流程结束后等待上电并烧录。

## 输出位置

- RTL 仿真日志：`anotherversion\sim\main\`
- 六核资源与时序报告：`anotherversion\postsim\`
- 板级和 TFT 报告：`anotherversion\fpga\`
- 主程序位流：`anotherversion\fpga\interpolation_filter_tft_top.bit`
- 扫频测量位流：`anotherversion\fpga\interpolation_filter_tft_frequency_sweep.bit`
- 实现后仿真汇总：`anotherversion\postsim\postsim_regression_summary.csv`

生成的日志、报告、网表、SDF 和位流均已由 `.gitignore` 排除，不会污染提交。
