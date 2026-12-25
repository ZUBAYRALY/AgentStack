@echo off
setlocal EnableExtensions
title AgentStack One-Click Setup (Antigravity)

echo ============================================================
echo  AgentStack One-Click Setup  (Antigravity)
echo  Installs 24 skills + instructions + permission defaults
echo  into Antigravity (~\.gemini\config).
echo ============================================================
echo.

rem %~dp0 always ends with a backslash; normalize and strip it
for %%F in ("%~dp0") do set "KIT=%%~dpF"

set "GEMINI_HOME=%USERPROFILE%\.gemini"

echo [1/4] Checking kit contents...
if not exist "%KIT%\.gemini\config\skills" goto :kitfail
if not exist "%KIT%\merge-settings.ps1"    goto :kitfail
echo       OK
echo.

echo [2/4] Installing skills into Antigravity...
if not exist "%GEMINI_HOME%\config\skills" mkdir "%GEMINI_HOME%\config\skills"
robocopy "%KIT%\.gemini\config\skills" "%GEMINI_HOME%\config\skills" /E /NFL /NDL /NJH /NJS /NC /NS >nul
if errorlevel 8 echo       [WARN] robocopy hit errors (code %errorlevel%)
echo       done
echo.

echo [3/4] Installing instruction file...
call :install "%KIT%\.gemini\config\GEMINI.md" "%GEMINI_HOME%\config\GEMINI.md"
echo.

echo [4/4] Merging permission settings (keeps your existing config)...
powershell -NoProfile -ExecutionPolicy Bypass -File "%KIT%\merge-settings.ps1"
echo.

echo ============================================================
echo  Setup complete.
echo  - Antigravity skills : %GEMINI_HOME%\config\skills
echo  Restart Antigravity to load the changes.
echo ============================================================
echo.
pause
goto :eof

:kitfail
echo [ERROR] Kit is incomplete. Run setup-all.bat from the folder that
echo         contains .gemini\config\skills and merge-settings.ps1 in the
echo         same directory.
echo.
pause
exit /b 1

rem ----------------------------------------------------------
rem  :install  SRC  DST   (goto-based, avoids block-expansion bugs)
rem  Backs up an existing DST to DST.bak (once), then writes SRC.
rem ----------------------------------------------------------
:install
set "SRC=%~1"
set "DST=%~2"
if not exist "%DST%" goto :install_new
set "BAK=%DST%.bak"
if not exist "%BAK%" copy "%DST%" "%BAK%" >nul
copy "%SRC%" "%DST%" >nul
echo       updated %DST%   (previous kept at %BAK%)
goto :eof

:install_new
copy "%SRC%" "%DST%" >nul
echo       installed %DST%
goto :eof
