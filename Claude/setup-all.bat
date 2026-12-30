@echo off
call "%~dp0..\setup-all.bat" -Target Claude %*
exit /b %ERRORLEVEL%
