$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $scriptPath
$pidFile = "$scriptPath\dev-server.pid"
if (-Not (Test-Path $pidFile)) {
    Write-Error "找不到 PID 文件，无法停止开发服务器。"
    Pop-Location
    exit 1
}

$pid = Get-Content $pidFile | Out-String
$pid = $pid.Trim()
if ($pid -match '^[0-9]+$') {
    try {
        Stop-Process -Id $pid -Force -ErrorAction Stop
        Write-Output "已停止开发服务器 (PID $pid)。"
        Remove-Item $pidFile -ErrorAction SilentlyContinue
    } catch {
        Write-Error "无法停止进程 PID $pid：$($_.Exception.Message)"
    }
} else {
    Write-Error "PID 文件内容无效：$pid"
}
Pop-Location
