#!/bin/bash
# Startup script for Phishing Email Detector Application

echo "================================"
echo "[STARTUP] Starting Phishing Detector"
echo "================================"

# Check if we're in the right directory
if [ ! -d "Backend" ] || [ ! -d "Frontend" ]; then
    echo "[ERROR] Please run this script from the IT 113 project root directory"
    exit 1
fi

# Function to check if a port is in use
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
        echo "[WARNING] Port $1 is already in use"
        return 1
    fi
    return 0
}

# Check Python
echo ""
echo "[CHECK] Checking Python..."
if ! command -v python &> /dev/null; then
    echo "[ERROR] Python is not installed"
    exit 1
fi
python --version

# Check Node.js
echo ""
echo "[CHECK] Checking Node.js..."
if ! command -v node &> /dev/null; then
    echo "[ERROR] Node.js is not installed"
    exit 1
fi
node --version

# Check if model file exists
echo ""
echo "[CHECK] Checking model file..."
if [ ! -f "Backend/best_phishing_model.joblib" ]; then
    echo "[ERROR] Model file not found: Backend/best_phishing_model.joblib"
    echo "   Please run the Jupyter notebook to generate the model first"
    exit 1
fi
echo "[OK] Model file found"

# Check ports
echo ""
echo "[CHECK] Checking ports..."
check_port 5000 || echo "   Backend port 5000 may be in use"
check_port 3000 || echo "   Frontend port 3000 may be in use"

# Start Backend
echo ""
echo "================================"
echo "[BACKEND] Starting Backend (Flask)..."
echo "================================"
cd Backend

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "[SETUP] Creating virtual environment..."
    python -m venv venv
fi

# Activate virtual environment
source venv/bin/activate 2>/dev/null || source venv/Scripts/activate 2>/dev/null

# Install dependencies
echo "[SETUP] Installing Python dependencies..."
pip install -q -r requirements.txt

# Start Flask in background
echo "[STARTUP] Launching Flask API on http://localhost:5000"
python api.py > ../backend.log 2>&1 &
BACKEND_PID=$!
echo "   Backend PID: $BACKEND_PID"

# Wait for backend to start
echo "[WAIT] Waiting for backend to initialize..."
sleep 3

# Check if backend is running
if ! curl -s http://localhost:5000/api/health > /dev/null; then
    echo "[ERROR] Backend failed to start. Check backend.log for errors"
    cat ../backend.log
    exit 1
fi
echo "[OK] Backend is running"

cd ..

# Start Frontend
echo ""
echo "================================"
echo "[FRONTEND] Starting Frontend (Vue)..."
echo "================================"
cd Frontend

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "[SETUP] Installing Node.js dependencies..."
    npm install
fi

# Start Vite dev server
echo "[STARTUP] Launching Vite dev server on http://localhost:3000"
echo ""
echo "================================"
echo "[SUCCESS] Application Ready!"
echo "================================"
echo "[FRONTEND] http://localhost:3000"
echo "[BACKEND]  http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop both servers"
echo "================================"
echo ""

# Start frontend (this will run in foreground)
npm run dev

# Cleanup on exit
trap "echo '[SHUTDOWN] Stopping servers...'; kill $BACKEND_PID 2>/dev/null; exit" INT TERM
