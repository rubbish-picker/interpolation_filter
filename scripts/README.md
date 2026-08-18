# 使用脚本

所有命令都在仓库根目录运行。现场只需要记住下面四个脚本。

## 改代码后的两步流程

第一步，重新综合、布局布线并生成位流：

```powershell
.\scripts\build_tft.ps1
```

生成文件：

`shared_cascade_version\fpga\shared_cascade_tft_top.bit`

第二步，烧录刚生成的位流：

```powershell
.\scripts\program_tft.ps1
```

烧录脚本会显示位流生成时间和 SHA256，然后等待板卡上电并按回车。

## 改代码后一键构建并烧录

```powershell
.\scripts\rebuild_and_program_tft.ps1
```

它等价于依次运行 `build_tft.ps1` 和 `program_tft.ps1`。

## 不改代码，直接烧录

```powershell
.\scripts\program_tft.ps1
```

该命令不会重新综合，只烧录现有 `shared_cascade_tft_top.bit`。只检查位流、不连接 JTAG：

```powershell
.\scripts\program_tft.ps1 -CheckOnly
```

## 启动网口展示

```powershell
.\scripts\start_dashboard.ps1
```

默认网页：`http://127.0.0.1:8011/`；UDP 端口：`4000`。不自动打开浏览器：

```powershell
.\scripts\start_dashboard.ps1 -NoBrowser
```

## 默认工具位置

- Vivado：`D:\vivado\Vivado\2018.1\bin\vivado.bat`
- Python：`%USERPROFILE%\.conda\envs\pytorch\python.exe`

安装位置不同时可设置 `VIVADO_BAT`，或为网口脚本传入 `-PythonExe`。

数字开头的文件是上述四个入口调用的底层脚本或保留的离线验证脚本，现场不需要直接运行。
