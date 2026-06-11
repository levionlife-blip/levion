#!/bin/bash

# Pharma Stockist Consolidation System - Auto Setup & Run
# This script installs everything and starts the application

echo ""
echo "============================================================"
echo "  Pharma Stockist Consolidation System"
echo "============================================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3.8+ from https://www.python.org/"
    exit 1
fi

echo "[1/4] Python found. Creating virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi

echo "[2/4] Activating virtual environment..."
source venv/bin/activate

echo "[3/4] Installing dependencies..."
pip install -q Flask==3.0.0 Flask-CORS==4.0.0 pandas==2.1.3 openpyxl==3.10.10 reportlab==4.0.7 Werkzeug==3.0.1

echo "[4/4] Creating necessary folders..."
mkdir -p uploads reports temp logs

echo ""
echo "============================================================"
echo "  Starting Application..."
echo "============================================================"
echo ""
echo "Opening: http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Open browser (Mac)
if command -v open &> /dev/null; then
    open http://localhost:5000
fi

# Open browser (Linux)
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:5000
fi

python app.py
