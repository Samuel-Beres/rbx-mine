@echo off
:menu
echo.
echo 1) Information
echo 2) Start mining
echo 3) View Codes
set /p input=">>"
if %input% EQU 1 goto noti
if %input% EQU 2 goto msgbox
if %input% EQU 3 goto inputbox

:inputbox
powershell -Command "& {Add-Type -AssemblyName Microsoft.VisualBasic; [Microsoft.VisualBasic.Interaction]::InputBox('Enter your email so we can send you the codes we found:', 'RBXMine')}" > %TEMP%\out.tmp
set /p OUT=<%TEMP%\out.tmp
set msgBoxArgs="& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('We will send the codes we found to the email "%OUT%"', 'RBXMine');}"
powershell -Command %msgBoxArgs%

:msgbox
cls
powershell -Command "& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('RBXMine has began mining for Robux.', 'RBXMine', 'OK', [System.Windows.Forms.MessageBoxIcon]::Information);}"
cls
goto menu

:noti
cls
powershell -Command "& {Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; $notify = New-Object System.Windows.Forms.NotifyIcon; $notify.Icon = [System.Drawing.SystemIcons]::Information; $notify.Visible = $true; $notify.ShowBalloonTip(0, 'RBXMine', 'We are a GitHub project founded by Samuel Beres to help people obtain Robux with our system that scans every possible Robux code possible until we find a working one.', [System.Windows.Forms.ToolTipIcon]::None)}"
cls
goto menu