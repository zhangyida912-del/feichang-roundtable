@echo off
cd /d "%~dp0"
title Feichang Roundtable
set ROUNDTABLE_LOOP=1
set PYRUN=
where py >nul 2>nul && set PYRUN=py -3
if not defined PYRUN where python >nul 2>nul && set PYRUN=python
if not defined PYRUN goto nopy
%PYRUN% server.py
:again
if not "%errorlevel%"=="3" goto end
%PYRUN% server.py --no-browser
goto again
:nopy
echo Python 3.9+ was not found. Install it from https://www.python.org/downloads/ and run this file again.
:end
pause
