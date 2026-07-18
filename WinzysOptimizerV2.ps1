# ====================================================================
# WINZYS OPTIMIZER - ULTIMATE MASTER EDITION V3 (MAXED OUT)
# Maximum FPS, Zero Delay, Total Bloatware Removal & Low Ping
# ====================================================================

# Admin Check
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Clear-Host
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host "     WINZYS OPTIMIZER V3 - TO THE MAX EDITION          " -ForegroundColor Cyan
Write-Host "=======================================================" -ForegroundColor Cyan
Write-Host ""

$choice = Read-Host "Do you want to apply ALL tweaks to the MAX? (Y/N)"

if ($choice -notmatch "^[Yy]$") {
    Write-Host "[-] Optimization canceled by user. Exiting..." -ForegroundColor Red
    Start-Sleep -Seconds 2
    exit
}

Write-Host ""
Write-Host "[+] Starting Winzys Ultimate Master Optimizer..." -ForegroundColor Green
Start-Sleep -Seconds 1

# 1. SAFETY: CREATE SYSTEM RESTORE POINT
Write-Host "[+] Creating Restore Point..." -ForegroundColor Yellow
Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
Checkpoint-Computer -Description "Winzys_Pre_Optimization" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue

# 2. POWER, HARDWARE & GPU
Write-Host "[+] Unlocking Power Plans & GPU Priority..." -ForegroundColor Cyan
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -h off
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v PowerThrottlingOff /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f
powercfg -setacvalueindex scheme_current sub_usb USBSELECTIVE 0
powercfg -setactive scheme_current

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v FeatureSettingsOverride /t REG_DWORD /d 3 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v FeatureSettingsOverrideMask /t REG_DWORD /d 3 /f

# 3. GAME DVR & FULLSCREEN
Write-Host "[+] Nuking Game DVR..." -ForegroundColor Cyan
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\GameBar" /v UseNexusForGameBarEnabled /t REG_DWORD /d 0 /f

# 4. ETHERNET
Write-Host "[+] Optimizing Network..." -ForegroundColor Cyan
$InterfacesPath = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
Get-ChildItem $InterfacesPath | ForEach-Object {
    New-ItemProperty -Path $_.PSPath -Name "TcpAckFrequency" -Value 1 -PropertyType DWORD -Force | Out-Null
    New-ItemProperty -Path $_.PSPath -Name "TCPNoDelay" -Value 1 -PropertyType DWORD -Force | Out-Null
}

# 5. DEBLOAT
Write-Host "[+] Stripping Telemetry..." -ForegroundColor Cyan
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f

# 6. MOUSE & KEYBOARD
Write-Host "[+] Optimizing Input..." -ForegroundColor Cyan
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f

# 7. SERVICES
Write-Host "[+] Disabling Services..." -ForegroundColor Cyan
$Services = @("Spooler", "Fax", "wisvc", "DiagTrack", "MapsBroker", "WerSvc", "BthServ", "WbioSrvc", "edgeupdate", "edgeupdatem")
foreach ($Service in $Services) {
    Set-Service -Name $Service -StartupType Disabled -ErrorAction SilentlyContinue
}

# 8. WINDOWS DEFENDER NUKING
Write-Host "[+] Disabling Windows Defender..." -ForegroundColor Yellow
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableRealtimeMonitoring /t REG_DWORD /d 1 /f
Set-MpPreference -DisableRealtimeMonitoring $true -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "=======================================================" -ForegroundColor Green
Write-Host "[+] WINZYS OPTIMIZER V3 APPLIED!                      " -ForegroundColor Green
Write-Host "[+] Please RESTART your PC now.                        " -ForegroundColor Green
Write-Host "=======================================================" -ForegroundColor Green
Read-Host "Press Enter to exit..."
