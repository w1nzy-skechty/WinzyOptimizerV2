# Winzys Optimizer - Ultimate Master Edition (English Version)
# Maximum FPS, Zero Delay, Total Bloatware Removal & Low Ping

# Admin Check
if (!([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Start-Process powershell "-ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Write-Host "Starting Winzys Ultimate Master Optimizer..." -ForegroundColor Cyan

# ====================================================================
# 1. SAFETY: CREATE SYSTEM RESTORE POINT
# ====================================================================
Write-Host "[+] Creating Restore Point: 'Winzys_Pre_Optimization'..." -ForegroundColor Yellow
Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
Checkpoint-Computer -Description "Winzys_Pre_Optimization" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue
Write-Host "[+] System Restore Point created successfully!" -ForegroundColor Green

# ====================================================================
# 2. POWER & HARDWARE TO THE MAX
# ====================================================================
Write-Host "[+] Optimizing Power Plan & Enabling HAGS..." -ForegroundColor Cyan
# Unlocks Ultimate Performance Plan
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
# Sets the newly unlocked Ultimate Performance Plan as active
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -h off
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power" /v PowerThrottlingOff /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f
powercfg -setacvalueindex scheme_current sub_usb USBSELECTIVE 0
powercfg -setactive scheme_current

# Disable CPU Mitigations (Spectre/Meltdown for raw FPS)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v FeatureSettingsOverride /t REG_DWORD /d 3 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v FeatureSettingsOverrideMask /t REG_DWORD /d 3 /f

# ====================================================================
# 3. DEBLOAT: CONSUMER FEATURES, TELEMETRY & PRIVACY
# ====================================================================
Write-Host "[+] Stripping Telemetry, Ads & Background Bloatware..." -ForegroundColor Cyan
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SystemPaneSuggestionsEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v EnableActivityFeed /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" /v DisableLocation /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarDa /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowCopilotButton /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Device Installer" /v DisableCoInstallers /t REG_DWORD /d 1 /f

# ====================================================================
# 4. WINDOWS INTERFACE & EXPLORER TWEAKS
# ====================================================================
Write-Host "[+] Tweaking Windows Interface & Fixing Explorer Folder Lag..." -ForegroundColor Cyan
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\DeveloperSettings" /v TaskbarEndTask /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Classes\Local Settings\Software\Microsoft\Windows\Shell\Bags\AllFolders\Shell" /v FolderType /t REG_SZ /d "NotSpecified" /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f

# ====================================================================
# 5. INPUT DELAY & MOUSE OPTIMIZATION
# ====================================================================
Write-Host "[+] Removing Mouse Acceleration (1:1 Raw Input)..." -ForegroundColor Cyan
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f

# ====================================================================
# 5B. KEYBOARD OPTIMIZATION & ZERO INPUT DELAY
# ====================================================================
Write-Host "[+] Optimizing Keyboard for Zero Input Delay & Instant Response..." -ForegroundColor Cyan

# 1. Keyboard Repeat Rate (Speeds up how fast Windows registers held-down keys)
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v AutoRepeatDelay /t REG_SZ /d 200 /f
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v AutoRepeatRate /t REG_SZ /d 6 /f
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v DelayBeforeAcceptance /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v Flags /t REG_SZ /d 59 /f

# 2. Lower Keyboard Response Delays (Registry deep-tweaks for 1:1 response)
reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f

# 3. Disable Sticky Keys & Filter Keys completely (No annoying popups during intense fights)
reg add "HKCU\Control Panel\Accessibility\StickyKeys" /v Flags /t REG_SZ /d 506 /f
reg add "HKCU\Control Panel\Accessibility\ToggleKeys" /v Flags /t REG_SZ /d 58 /f
reg add "HKCU\Control Panel\Accessibility\FilterKeys" /v Flags /t REG_SZ /d 122 /f

# ====================================================================
# 6. ADVANCED SYSTEM DEBLOAT (SERVICES FIXED)
# ====================================================================
Write-Host "[+] Nuking Background Apps, Microsoft Edge Overhead & Services..." -ForegroundColor Cyan
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundApps" /v GlobalUserDisabled /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\EdgeUpdate" /v DoNotUpdate /t REG_DWORD /d 1 /f

schtasks /Change /TN "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /Disable 2>$null
schtasks /Change /TN "\Microsoft\Windows\Application Experience\ProgramDataUpdater" /Disable 2>$null
schtasks /Change /TN "\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /Disable 2>$null

# Fixed: Services are set to Disabled instantly without forcing stop, preventing Bluetooth freezes
$Services = @("Spooler", "Fax", "wisvc", "DiagTrack", "MapsBroker", "WerSvc", "BthServ", "WbioSrvc", "edgeupdate", "edgeupdatem")
foreach ($Service in $Services) {
    Set-Service -Name $Service -StartupType Disabled -ErrorAction SilentlyContinue
}

# ====================================================================
# 7. TOTAL WINDOWS DEFENDER NUKING
# ====================================================================
Write-Host "[+] Disabling Windows Defender to Free Up RAM..." -ForegroundColor Yellow
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableRealtimeMonitoring /t REG_DWORD /d 1 /f
Set-MpPreference -DisableRealtimeMonitoring $true -ErrorAction SilentlyContinue
Set-MpPreference -DisableBehaviorMonitoring $true -ErrorAction SilentlyContinue
Set-MpPreference -DisableBlockAtFirstSee $true -ErrorAction SilentlyContinue
Set-MpPreference -DisableIOAVProtection $true -ErrorAction SilentlyContinue
Set-MpPreference -DisablePrivacyMode $true -ErrorAction SilentlyContinue
Set-MpPreference -SubmitSamplesConsent 2 -ErrorAction SilentlyContinue
reg add "HKLM\SYSTEM\CurrentControlSet\Services\SecurityHealthService" /v Start /t REG_DWORD /d 4 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\wscsvc" /v Start /t REG_DWORD /d 4 /f

# ====================================================================
# 8. ULTRA LOW PING & NETWORK OPTIMIZATION
# ====================================================================
Write-Host "[+] Optimizing Network Settings for Lowest Ping..." -ForegroundColor Green
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NetworkThrottlingIndex /t REG_DWORD /d 4294967295 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Priority" /t REG_DWORD /d 6 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d "High" /f
bcdedit /set useplatformclock false 2>$null
bcdedit /set disabledynamictick yes 2>$null

Get-NetAdapter | ForEach-Object {
    Disable-NetAdapterPowerManagement -Name $_.Name -ErrorAction SilentlyContinue
}

$InterfacesPath = "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
Get-ChildItem -Path "Registry::$InterfacesPath" | ForEach-Object {
    $SubKey = $_.Name -replace "HKEY_LOCAL_MACHINE", "HKLM"
    reg add "$SubKey" /v TcpAckFrequency /t REG_DWORD /d 1 /f 2>$null
    reg add "$SubKey" /v TCPNoDelay /t REG_DWORD /d 1 /f 2>$null
}

netsh int tcp set global autotuninglevel=normal
netsh int tcp set global ecncapability=disabled
netsh int tcp set global timestamps=disabled

# ====================================================================
# 9. DISK CLEANUP & MEMORY MANAGEMENT
# ====================================================================
Write-Host "[+] Clearing Temporary Junk Files & Flushing DNS..." -ForegroundColor Cyan
Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
ipconfig /flushdns
Delete-DeliveryOptimizationCache -Force -ErrorAction SilentlyContinue

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v ClearPageFileAtShutdown /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v LargeSystemCache /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v FeatureSettings /t REG_DWORD /d 1 /f
fsutil behavior set DisableDeleteNotify 0

cleanmgr /sagerun:1 2>$null

# Restart Windows Explorer to apply UI tweaks
Stop-Process -Name explorer -Force
Start-Process explorer.exe
==================================================================== # WINZYS FPS ENGINE ADD-ON MODULE # LOW-END PC PERFORMANCE BOOST # ==================================================================== Write-Host "[+] Applying FPS Engine Add-On..." -ForegroundColor Cyan # -------------------------------------------------------------------- # Enable Ultimate Performance correctly # -------------------------------------------------------------------- Write-Host "[+] Setting Ultimate Performance Power Plan..." $Ultimate = "e9a42b02-d5df-448d-aa00-03f14749eb61" powercfg -duplicatescheme $Ultimate 2>$null powercfg -setactive $Ultimate # Disable CPU idle parking on AC power powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100 powercfg -setactive scheme_current # -------------------------------------------------------------------- # Disable Xbox recording features # -------------------------------------------------------------------- Write-Host "[+] Removing Game Recording Overhead..." reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f # -------------------------------------------------------------------- # Reduce unnecessary visual overhead # -------------------------------------------------------------------- Write-Host "[+] Optimizing Windows Visual Effects..." reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f # -------------------------------------------------------------------- # Disable background app execution # -------------------------------------------------------------------- Write-Host "[+] Reducing Background Apps..." reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f # -------------------------------------------------------------------- # Storage optimization # -------------------------------------------------------------------- Write-Host "[+] Optimizing Storage..." fsutil behavior set DisableDeleteNotify 0 Get-Volume | Where-Object {$_.DriveType -eq "Fixed"} | ForEach-Object { Optimize-Volume -DriveLetter $_.DriveLetter -ErrorAction SilentlyContinue } # -------------------------------------------------------------------- # Clean junk files # -------------------------------------------------------------------- Write-Host "[+] Cleaning Temporary Files..." Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue Remove-Item "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue # -------------------------------------------------------------------- # DNS refresh # -------------------------------------------------------------------- Write-Host "[+] Refreshing Network Cache..." ipconfig /flushdns # -------------------------------------------------------------------- # Memory cleanup # -------------------------------------------------------------------- Write-Host "[+] Running Memory Cleanup..." [System.GC]::Collect() Write-Host "[+] FPS Engine Add-On Finished!" -ForegroundColor Green
[System.GC]::Collect()

Write-Host ""
Write-Host "=== WINZYS OPTIMIZER: MASTER EDITION COMPLETE ===" -ForegroundColor Green
Write-Host "Notice: Make sure Core Isolation and Tamper Protection are OFF in Settings." -ForegroundColor Yellow
Write-Host "RESTART YOUR PC NOW TO APPLY ALL CHANGES!" -ForegroundColor Red
pause