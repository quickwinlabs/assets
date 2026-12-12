@echo off
rem Docker account password never expires (avoid "password expired" prompt after default 42-day maxpwage)
wmic useraccount where name="Docker" set PasswordExpires=false >nul 2>&1
net accounts /maxpwage:unlimited >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v bootstrap /t REG_SZ /d "C:\OEM\bootstrap.bat" /f >nul 2>&1
shutdown -s -t 5
