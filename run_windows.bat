@echo off
REM Pharma Stockist Consolidation System - Auto Setup & Run

echo.
echo ============================================================
echo  Pharma Stockist Consolidation System
echo ============================================================
echo.

python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed
    echo Download from: https://www.python.org/
    pause
    exit /b 1
)

echo [1/4] Creating virtual environment...
if not exist venv python -m venv venv

echo [2/4] Activating virtual environment...
call venv\Scripts\activate.bat

echo [3/4] Installing dependencies...
pip install -q Flask Flask-CORS pandas openpyxl reportlab

echo [4/4] Creating folders...
if not exist uploads mkdir uploads
if not exist reports mkdir reports
if not exist temp mkdir temp
if not exist logs mkdir logs

echo.
echo ============================================================
echo  Starting Application...
echo ============================================================
echo.
echo Web Address: http://localhost:5000
echo.

start http://localhost:5000
python app.py

pause
