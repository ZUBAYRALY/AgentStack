@echo off
call "%~dp0..\setup-all.bat" -Target Antigravity %*
exit /b %ERRORLEVEL%
