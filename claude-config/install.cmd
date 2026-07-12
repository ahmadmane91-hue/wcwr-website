@echo off
rem Double-click this file to install the Claude quality standards
rem into %USERPROFILE%\.claude (CLAUDE.md, skills, agent sections).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1"
pause
