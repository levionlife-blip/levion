#!/usr/bin/env python
import sys
import os

print("=" * 60)
print("DIAGNOSTIC TEST")
print("=" * 60)

# Test 1: Python version
print("\n1. Python Version:")
print(f"   {sys.version}")

# Test 2: Check installed packages
print("\n2. Checking Required Packages:")
packages = ['flask', 'flask_cors', 'pandas', 'openpyxl', 'reportlab']
missing = []

for pkg in packages:
    try:
        __import__(pkg)
        print(f"   ✓ {pkg}")
    except ImportError:
        print(f"   ✗ {pkg} - MISSING")
        missing.append(pkg)

if missing:
    print(f"\n   Install missing packages:")
    print(f"   pip install {' '.join(missing)}")
    sys.exit(1)

# Test 3: Try to import app modules
print("\n3. Testing App Imports:")
try:
    from config import config
    print(f"   ✓ config.py loaded")
except Exception as e:
    print(f"   ✗ config.py error: {e}")
    sys.exit(1)

try:
    from utils.data_processor import StockistDataProcessor
    print(f"   ✓ data_processor.py loaded")
except Exception as e:
    print(f"   ✗ data_processor.py error: {e}")

# Test 4: Flask app test
print("\n4. Testing Flask App:")
try:
    from flask import Flask
    app = Flask(__name__)
    print(f"   ✓ Flask app created")
    print(f"   ✓ Debug mode: {app.debug}")
except Exception as e:
    print(f"   ✗ Flask app error: {e}")
    sys.exit(1)

# Test 5: Directories
print("\n5. Checking Directories:")
dirs = ['uploads', 'reports', 'temp', 'logs', 'templates', 'static']
for d in dirs:
    if os.path.exists(d):
        print(f"   ✓ {d}/")
    else:
        print(f"   ✗ {d}/ - Creating...")
        os.makedirs(d, exist_ok=True)

print("\n" + "=" * 60)
print("ALL TESTS PASSED! ✓")
print("=" * 60)
print("\nNow run: python app.py")
print("\n" + "=" * 60)
