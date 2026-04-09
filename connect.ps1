# OpenClaw Connection Script
# Usage: ./connect.ps1

$VPS_IP = "156.67.63.13"
$USER = "root"
$PORT = 18789

Write-Host "--- OpenClaw VPS Manager ---" -ForegroundColor Cyan

# 1. Establish SSH Tunnel for Gateway
Write-Host "[*] Establishing SSH Tunnel for gateway on localhost:$PORT..." -ForegroundColor Yellow
$TunnelProcess = Start-Process ssh -ArgumentList "-N", "-L", "$($PORT):127.0.0.1:$($PORT)", "$($USER)@$($VPS_IP)" -PassThru -NoNewWindow
Write-Host "[+] Tunnel established (PID: $($TunnelProcess.Id))" -ForegroundColor Green

Write-Host "[*] You can now access the local gateway at http://localhost:$PORT" -ForegroundColor Magenta
Write-Host "[*] Syncing local workspace to remote... (Placeholder for rsync logic)" -ForegroundColor Gray

# 2. Offer to open TUI
$Input = Read-Host "Would you like to open the OpenClaw TUI on the server? (y/n)"
if ($Input -eq 'y') {
    ssh -t "$($USER)@$($VPS_IP)" "openclaw tui"
}

# Cleanup handling if needed, but usually we just keep it running.
Write-Host "[!] To close the tunnel, kill process $($TunnelProcess.Id) or just close this window." -ForegroundColor Yellow
