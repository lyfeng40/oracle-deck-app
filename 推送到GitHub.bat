@echo off
chcp 65001 >nul
cd /d "C:\Users\PC201077\Desktop\AI TRY\oracle-deck-app"
git config --global credential.helper manager
git remote get-url origin >nul 2>&1 || git remote add origin https://github.com/lyfcbo40/oracle-deck-app.git
git add .
git commit -m "Update oracle-deck-app"
git push -u origin main
if "%~1"=="--nopause" exit /b %errorlevel%
pause
