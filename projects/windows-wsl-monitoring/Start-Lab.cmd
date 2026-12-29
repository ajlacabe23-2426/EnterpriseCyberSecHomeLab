@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -Command "$names=(wsl.exe -l -q | Out-String).Replace([string][char]0,''); if ($names -match '(?m)^Ubuntu-24\.04\s*$') {exit 0}; exit 1"
if errorlevel 1 (
  wsl.exe --install -d Ubuntu-24.04 --no-launch
  if errorlevel 1 goto failed
)
echo If prompted, create your Ubuntu username and password locally.
wsl.exe -d Ubuntu-24.04 --cd "%CD%" -- bash ./setup.sh
if errorlevel 1 goto failed
echo Open http://127.0.0.1:8080 and follow the exercise.
echo Keep this window open while using the lab. Press Ctrl+C to release the session.
wsl.exe -d Ubuntu-24.04 --exec sleep infinity
exit /b 0
:failed
echo Setup stopped. Review the error above before retrying.
pause
exit /b 1
