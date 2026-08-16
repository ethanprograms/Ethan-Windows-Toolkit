@echo off
title Ethan's Windows Toolkit
color 0A
setlocal

:: Administrator check
net session >nul 2>&1
if %errorlevel% neq 0 (
    cls
    echo ==========================================
    echo        ETHAN'S WINDOWS TOOLKIT
    echo ==========================================
    echo.
    echo Please run this program as Administrator.
    echo.
    pause
    exit
)

:MENU
cls
echo ==========================================
echo        ETHAN'S WINDOWS TOOLKIT
echo ==========================================
echo.
echo  1. Windows Update
echo  2. Repair Windows
echo  3. Check Disk Health
echo  4. Check Storage
echo  5. Clean Temporary Files
echo  6. Local Users
echo  7. Network Information
echo  8. PowerShell
echo  9. Command Prompt
echo 10. Device Manager
echo 11. Services
echo 12. System Information
echo 13. Event Viewer
echo 14. Task Manager
echo 15. Restart Computer
echo 16. Shutdown Computer
echo  0. Exit
echo.
echo ==========================================
set /p "choice=Select an option: "

if "%choice%"=="1" goto UPDATE
if "%choice%"=="2" goto REPAIR
if "%choice%"=="3" goto DISK
if "%choice%"=="4" goto STORAGE
if "%choice%"=="5" goto CLEAN
if "%choice%"=="6" goto USERS
if "%choice%"=="7" goto NETWORK
if "%choice%"=="8" start powershell.exe & goto MENU
if "%choice%"=="9" start cmd.exe & goto MENU
if "%choice%"=="10" start devmgmt.msc & goto MENU
if "%choice%"=="11" start services.msc & goto MENU
if "%choice%"=="12" systeminfo & pause & goto MENU
if "%choice%"=="13" start eventvwr.msc & goto MENU
if "%choice%"=="14" start taskmgr.exe & goto MENU
if "%choice%"=="15" shutdown /r /t 10 & exit
if "%choice%"=="16" shutdown /s /t 10 & exit
if "%choice%"=="0" exit

goto MENU


:UPDATE
cls
echo ==========================================
echo              WINDOWS UPDATE
echo ==========================================
echo.
echo Searching for Windows Updates...
echo.

powershell.exe -NoProfile -Command ^
"$s=New-Object -ComObject Microsoft.Update.Session; ^
$q=$s.CreateUpdateSearcher(); ^
$r=$q.Search('IsInstalled=0 and IsHidden=0'); ^
Write-Host ('Updates found: '+$r.Updates.Count); ^
if($r.Updates.Count -gt 0){ ^
$d=$s.CreateUpdateDownloader(); ^
$d.Updates=$r.Updates; ^
Write-Host 'Downloading updates...'; ^
$d.Download(); ^
$i=$s.CreateUpdateInstaller(); ^
$i.Updates=$r.Updates; ^
Write-Host 'Installing updates...'; ^
$i.Install(); ^
Write-Host 'Update process completed.' ^
} else { ^
Write-Host 'Windows is already up to date.' ^
}"

echo.
pause
goto MENU


:REPAIR
cls
echo ==========================================
echo             WINDOWS REPAIR
echo ==========================================
echo.
echo Running DISM...
echo.

DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo Running System File Checker...
echo.

sfc /scannow

echo.
echo Windows repair completed.
pause
goto MENU


:DISK
cls
echo ==========================================
echo              DISK HEALTH
echo ==========================================
echo.

powershell.exe -NoProfile -Command ^
"Get-PhysicalDisk | Select FriendlyName,MediaType,HealthStatus,OperationalStatus,Size | Format-Table -AutoSize"

echo.
pause
goto MENU


:STORAGE
cls
echo ==========================================
echo             STORAGE INFORMATION
echo ==========================================
echo.

powershell.exe -NoProfile -Command ^
"Get-Volume | Select DriveLetter,FileSystem,HealthStatus,SizeRemaining,Size | Format-Table -AutoSize"

echo.
pause
goto MENU


:CLEAN
cls
echo ==========================================
echo          TEMPORARY FILE CLEANUP
echo ==========================================
echo.
echo This will remove temporary files.
echo It will NOT delete your documents,
echo pictures, videos or downloads.
echo.

choice /C YN /M "Continue"
if errorlevel 2 goto MENU

echo.
echo Cleaning user temporary files...

del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1

echo Cleaning Windows temporary files...

del /f /s /q "%WINDIR%\Temp\*" >nul 2>&1
for /d %%D in ("%WINDIR%\Temp\*") do rd /s /q "%%D" >nul 2>&1

echo.
echo Cleaning old Windows components...

DISM /Online /Cleanup-Image /StartComponentCleanup

echo.
echo Cleanup completed.
pause
goto MENU


:USERS
cls
echo ==========================================
echo               LOCAL USERS
echo ==========================================
echo.

net user

echo.
echo Detailed user information:
echo.

powershell.exe -NoProfile -Command ^
"Get-LocalUser | Select Name,Enabled,LastLogon,PasswordRequired | Format-Table -AutoSize"

echo.
pause
goto MENU


:NETWORK
cls
echo ==========================================
echo            NETWORK INFORMATION
echo ==========================================
echo.

ipconfig /all

echo.
echo Active connections:
echo.

netstat -ano

echo.
pause
goto MENU


