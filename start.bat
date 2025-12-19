@echo off
REM Startup script for Phishing Email Detector Application (Windows)

echo ================================
echo [STARTUP] Starting Phishing Detector
echo ================================

REM Check if we're in the right directory
if not exist "Backend" (
    echo [ERROR] Backend directory not found
    exit /b 1
)
if not exist "Frontend" (
    echo [ERROR] Frontend directory not found
    exit /b 1
)

REM Check Python
echo.
echo [CHECK] Checking Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed
    exit /b 1
)
python --version

REM Check Node.js
echo.
echo [CHECK] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed
    exit /b 1
)
node --version

REM Check if model file exists
echo.
echo [CHECK] Checking model file...
if not exist "Backend\best_phishing_model.joblib" (
    echo [ERROR] Model file not found: Backend\best_phishing_model.joblib
    echo    Please run the Jupyter notebook to generate the model first
    exit /b 1
)
echo [OK] Model file found

REM Start Backend
echo.
echo ================================
echo [BACKEND] Starting Backend (Flask)...
echo ================================
cd Backend

REM Check if virtual environment exists
if not exist "venv" (
    echo [SETUP] Creating virtual environment...
    python -m venv venv
)

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Install dependencies
echo [SETUP] Installing Python dependencies...
pip install -q -r requirements.txt

REM Start Flask in background
echo [STARTUP] Launching Flask API on http://localhost:5000
start /B python api.py

REM Wait for backend to start
echo [WAIT] Waiting for backend to initialize...
timeout /t 5 /nobreak >nul

REM Check if backend is running
curl -s http://localhost:5000/api/health >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Backend might not be running. Please check manually.
) else (
    echo [OK] Backend is running
)

cd ..

REM Start Frontend
echo.
echo ================================
echo [FRONTEND] Starting Frontend (Vue)...
echo ================================
cd Frontend

REM Install dependencies if needed
if not exist "node_modules" (
    echo [SETUP] Installing Node.js dependencies...
    call npm install
)

REM Start Vite dev server
echo [STARTUP] Launching Vite dev server on http://localhost:3000
echo.
echo ================================
echo [SUCCESS] Application Ready!
echo ================================
echo [FRONTEND] http://localhost:3000
echo [BACKEND]  http://localhost:5000
echo.
echo Press Ctrl+C to stop the frontend
echo Close the Python window to stop the backend
echo ================================
echo.

REM Start frontend (this will run in foreground)
npm run dev
