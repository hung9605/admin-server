echo "Stoping OAuthServer..."
powershell -Command "Get-CimInstance Win32_Process -Filter \"Name = 'java.exe'\" | Where-Object { $_.CommandLine -like '*OAuthServer*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"

echo "Stoping CustomerManagement..."
powershell -Command "Get-CimInstance Win32_Process -Filter \"Name = 'java.exe'\" | Where-Object { $_.CommandLine -like '*Customer*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"

echo "Stop Successfully"
