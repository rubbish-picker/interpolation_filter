$ErrorActionPreference = 'Stop'

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$vivado = 'D:\vivado\Vivado\2017.4\bin\vivado.bat'
$script = Join-Path $here 'run_all_resource_nonproject.tcl'
$journal = Join-Path $here 'vivado_resource.jou'
$log = Join-Path $here 'vivado_resource.log'

& $vivado -mode batch -source $script -journal $journal -log $log
exit $LASTEXITCODE
