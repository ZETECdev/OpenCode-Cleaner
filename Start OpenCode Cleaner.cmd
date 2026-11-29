@echo off
chcp 65001 >nul
cd /d "%~dp0"
title OpenCode Cleaner

echo.
echo  Cleanup assistant for the OpenCode data folder.
echo  It asks what to clean and shows a summary before touching anything.
echo.
echo  IMPORTANT: close OpenCode completely before continuing
echo             (the desktop app and any 'bun' processes too).
echo.

where python >nul 2>nul
if errorlevel 1 (
  echo  Python was not found on PATH. Install Python 3.9+ and try again.
  echo.
  pause
  exit /b 1
)

python clean_opencode.py --interactive
set "CODE=%ERRORLEVEL%"
echo.
if not "%CODE%"=="0" (
  echo  Finished with errors (exit code %CODE%). Read the messages above,
  echo  they say what failed; the window was kept open on purpose.
) else (
  echo  Done.
)
echo.
pause
