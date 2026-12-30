@echo off
setlocal
title Install AI command lines
echo This installs the official Antigravity CLI and Claude Code, then opens their sign-in pages.
echo Nothing is installed until you press Y.
echo.
if exist "%LOCALAPPDATA%\agy\bin\agy.exe" goto agylogin
where agy >nul 2>nul && goto agylogin
choice /m "Install Antigravity CLI from antigravity.google"
if errorlevel 2 goto claude
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://antigravity.google/cli/install.ps1 -OutFile $env:TEMP\agy-install.ps1; & $env:TEMP\agy-install.ps1; del $env:TEMP\agy-install.ps1"
:agylogin
set "PATH=%LOCALAPPDATA%\agy\bin;%PATH%"
call agy login --status >nul 2>nul || call agy login
:claude
if exist "%USERPROFILE%\.local\bin\claude.exe" set "PATH=%USERPROFILE%\.local\bin;%PATH%"
where claude >nul 2>nul && goto claudelogin
choice /m "Install Claude Code from claude.ai"
if errorlevel 2 goto end
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://claude.ai/install.ps1 | iex"
set "PATH=%USERPROFILE%\.local\bin;%PATH%"
:claudelogin
call claude auth status >nul 2>nul || call claude auth login
goto end
:end
echo.
echo Done. Now run start.bat.
pause
