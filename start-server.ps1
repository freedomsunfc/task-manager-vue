$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $scriptPath
npm install
Write-Output "Starting Vite development server..."
$process = Start-Process npm -ArgumentList 'run dev' -WorkingDirectory $scriptPath -NoNewWindow -PassThru
$process.Id | Out-File -FilePath "$scriptPath\dev-server.pid" -Encoding ascii
Write-Output "Development server started with PID $($process.Id)."
Write-Output "Use ./stop-server.ps1 to stop it."
Pop-Location
