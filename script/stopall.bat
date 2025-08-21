@echo off
setlocal enabledelayedexpansion

:: Danh sách service name cần stop
set SERVICES="OAuthServer" "Customer Server" "AdminServer" "BeClenic"

echo ====================================================
echo Stopping Java Services...
echo ====================================================

for %%S in (%SERVICES%) do (
    echo Stopping %%~S ...
    powershell -Command ^
      "Get-Process java -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like '*%%~S*' -or $_.Path -like '*%%~S*' -or $_.StartInfo.Arguments -like '*%%~S*' } | ForEach-Object { Stop-Process -Id $_.Id -Force }"
)

echo ====================================================
echo All services stopped successfully.
echo ====================================================
pause
