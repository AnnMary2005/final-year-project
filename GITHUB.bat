@echo off
echo ===============================
echo Git Clean Fix + Push Script
echo ===============================
echo.

REM Move to current directory
cd /d %~dp0

echo Deleting old git history...
rmdir /s /q .git

echo Initializing new git repository...
git init

echo Setting branch to main...
git branch -M main

echo Adding GitHub remote...
git remote add origin https://github.com/AnnMary2005/final-year-project.git

echo Adding files (large files ignored)...
git add .

echo Creating initial commit...
git commit -m "Initial commit – Driver drowsiness detection project"

echo Pushing to GitHub (force push)...
git push -u origin main --force

echo.
echo ===============================
echo ✅ DONE! PROJECT PUSHED SUCCESSFULLY
echo ===============================
pause