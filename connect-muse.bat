@echo off
setlocal
title Connect Muse4AI
set "M4="
for /f "delims=" %%p in ('where muse4ai.cmd 2^>nul') do if not defined M4 set "M4=%%p"
if exist "%LOCALAPPDATA%\Programs\Muse4AI\bin\muse4ai.cmd" set "M4=%LOCALAPPDATA%\Programs\Muse4AI\bin\muse4ai.cmd"
for /d %%d in ("%LOCALAPPDATA%\Programs\Muse4AI\app-*") do if exist "%%d\resources\cli\muse4ai.cmd" set "M4=%%d\resources\cli\muse4ai.cmd"
if exist "%LOCALAPPDATA%\Programs\Muse4AI\resources\cli\muse4ai.cmd" set "M4=%LOCALAPPDATA%\Programs\Muse4AI\resources\cli\muse4ai.cmd"
if not defined M4 goto none
echo Keep Muse4AI open. In it: Settings - API ^& agent - create a key with the "generate" permission.
echo Paste the key below. It is not shown while you paste.
echo.
call "%M4%" login
echo.
echo Your Muse employees (use the HANDLE column in the workbench):
call "%M4%" employees
goto end
:none
echo The muse4ai command was not found. Update Muse4AI first, then run this file again.
:end
echo.
pause
