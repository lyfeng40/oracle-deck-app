@echo off
git remote remove origin 2>nul
git remote add origin https://github.com/lyfeng40/oracle-deck-app.git
git add .
git commit -m "Update oracle-deck-app"
git push -u origin main
pause