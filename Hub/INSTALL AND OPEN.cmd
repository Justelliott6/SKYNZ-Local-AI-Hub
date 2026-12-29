@echo off
cd /d "%~dp0"
title SKYNZ Local AI Hub
powershell.exe -NoProfile -Command "& ([scriptblock]::Create([IO.File]::ReadAllText((Join-Path (Get-Location) 'Install.ps1'))))"
if errorlevel 1 pause
