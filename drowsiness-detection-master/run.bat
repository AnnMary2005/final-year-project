@echo off
title Driver Drowsiness Detection - Auto Runner
echo ==========================================
echo   DRIVER DROWSINESS DETECTION SYSTEM
echo ==========================================
echo.

:: Step 1: Check Python
echo Checking Python installation...
python --version >nul 2>&1
IF ERRORLEVEL 1 (
    echo ❌ Python is NOT installed.
    echo Please install Python 3.7 or above and add it to PATH.
    pause
    exit
)
echo ✅ Python is installed.
echo.

:: Step 2: Check pip
echo Checking pip...
pip --version >nul 2>&1
IF ERRORLEVEL 1 (
    echo ❌ pip is NOT available.
    echo Please reinstall Python with pip enabled.
    pause
    exit
)
echo ✅ pip is available.
echo.

:: Step 3: Check requirements.txt
IF NOT EXIST requirements.txt (
    echo ❌ requirements.txt file NOT found.
    echo Please place requirements.txt in this folder.
    pause
    exit
)

:: Step 4: Install dependencies
echo Installing required Python packages...
pip install -r requirements.txt

IF ERRORLEVEL 1 (
    echo ❌ Failed to install dependencies.
    pause
    exit
)

echo ✅ All dependencies installed successfully.
echo.

:: Step 5: Run the project
echo Starting Driver Drowsiness Detection System...
echo.

python drowsiness_detector.py

pause
