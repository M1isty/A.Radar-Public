@echo off
rem Signal Radar launcher. Keep this file ASCII-only: cmd.exe mis-reads UTF-8 Chinese in batch files.
cd /d "%~dp0"
set PY=
where py >nul 2>nul && set PY=py
if not defined PY where python >nul 2>nul && set PY=python
if not defined PY (echo Python 3 was not found. Please install it from https://www.python.org/downloads/ & pause & exit /b)
%PY% launcher.py %* & exit /b
