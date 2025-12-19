# Connection & Troubleshooting Guide

## Quick Connection Test

### Is the Backend Running?

Open a browser and go to: **http://localhost:5000/api/health**

**Expected Response:**

```json
{
  "status": "healthy",
  "model_loaded": true,
  "timestamp": "2025-12-19T..."
}
```

### Is the Frontend Connected?

1. Open **http://localhost:3000**
2. Check if the "Model Information" card shows data
3. Try the "Load Sample" button and click "Analyze Email"

## Common Issues & Solutions

### [ERROR] Backend Won't Start

**Error: `ModuleNotFoundError: No module named 'flask'`**

```bash
cd Backend
pip install -r requirements.txt
```

**Error: `FileNotFoundError: best_phishing_model.joblib`**

- Run the Jupyter notebook `final_project_for_113.ipynb` to generate the model
- Make sure you're in the Backend directory when running `python api.py`

**Error: `Port 5000 is already in use`**

```bash
# Windows - Find and kill process on port 5000
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:5000 | xargs kill -9
```

### [ERROR] Frontend Won't Start

**Error: `npm: command not found`**

- Install Node.js from https://nodejs.org/

**Error: `Port 3000 is already in use`**

- Change the port in `Frontend/vite.config.js`:

```javascript
export default defineConfig({
  server: {
    port: 3001, // Change to any available port
  },
});
```

### [ERROR] Frontend Can't Connect to Backend

**Symptoms:**

- Model information doesn't load
- "Error analyzing email" messages
- Network errors in browser console

**Solutions:**

1. **Verify Backend is Running:**

```bash
curl http://localhost:5000/api/health
```

2. **Check CORS Configuration:**
   Backend `api.py` should have:

```python
from flask_cors import CORS
CORS(app)  # This line is important!
```

3. **Check Proxy Configuration:**
   Frontend `vite.config.js` should have:

```javascript
server: {
  proxy: {
    "/api": {
      target: "http://localhost:5000",
      changeOrigin: true,
    },
  },
}
```

4. **Clear Browser Cache:**

- Press `Ctrl+Shift+R` (Windows) or `Cmd+Shift+R` (Mac)

### [ERROR] Model Not Detecting Correctly

**Low Confidence Scores:**

- Normal! The model reports actual confidence levels
- Phishing emails should show high confidence when detected
- Legitimate emails should show high confidence when marked safe

**Wrong Predictions:**

- Test with the provided sample emails first
- Remember: No model is 100% accurate (this one is 98.54%)
- Check if the email text is properly formatted (lowercase, no HTML)

## API Endpoint Testing

### Using PowerShell

```powershell
# Run the test script
.\test-connection.ps1
```

### Using curl (Command Line)

**Health Check:**

```bash
curl http://localhost:5000/api/health
```

**Get Model Info:**

```bash
curl http://localhost:5000/api/model-info
```

**Test Phishing Detection:**

```bash
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -d "{\"email_text\":\"Urgent! Your account will be suspended. Click httpwwwsuspiciouslink\"}"
```

**Get Statistics:**

```bash
curl http://localhost:5000/api/statistics
```

### Using Browser Developer Tools

1. Open the app: http://localhost:3000
2. Press `F12` to open Developer Tools
3. Go to **Network** tab
4. Click "Analyze Email"
5. Check the network requests:
   - Should see `POST` to `/api/predict`
   - Status should be `200 OK`
   - Response should contain prediction data

## Firewall Issues

### Windows Firewall

If prompted, allow Python and Node.js through the firewall:

- Python.exe
- Node.exe

### Antivirus Software

Some antivirus programs block local servers:

- Add exception for `localhost`
- Add exception for ports 3000 and 5000

## Port Configuration

### Change Backend Port

In `Backend/api.py` (last line):

```python
app.run(debug=True, host='0.0.0.0', port=5001)  # Change 5000 to 5001
```

Also update `Frontend/vite.config.js`:

```javascript
proxy: {
  "/api": {
    target: "http://localhost:5001",  // Update to match
    changeOrigin: true,
  },
}
```

### Change Frontend Port

In `Frontend/vite.config.js`:

```javascript
server: {
  port: 3001,  // Change from 3000
}
```

## Logs & Debugging

### Backend Logs

Check the terminal where you ran `python api.py`:

```
✓ Model loaded successfully!
🚀 Phishing Detection API Server
📊 Model Status: Loaded ✓
🌐 Running on: http://localhost:5000
```

### Frontend Logs

Check the terminal where you ran `npm run dev`:

```
  VITE v5.0.0  ready in 500 ms

  ➜  Local:   http://localhost:3000/
  ➜  Network: use --host to expose
```

### Browser Console

Press `F12` and check for errors in the Console tab.

## Still Having Issues?

1. **Restart Everything:**

   - Stop both servers (Ctrl+C)
   - Close all terminals
   - Run `start.bat` again

2. **Clean Installation:**

   ```bash
   # Backend
   cd Backend
   rm -rf venv __pycache__
   python -m venv venv
   source venv/bin/activate  # or venv\Scripts\activate on Windows
   pip install -r requirements.txt

   # Frontend
   cd Frontend
   rm -rf node_modules package-lock.json
   npm install
   ```

3. **Check System Requirements:**
   - Python 3.8 or higher
   - Node.js 16 or higher
   - At least 2GB free RAM
   - Ports 3000 and 5000 available

## Success Indicators

[OK] Backend running when you see:

```
✓ Model loaded successfully!
🚀 Phishing Detection API Server
🌐 Running on: http://localhost:5000
```

[OK] Frontend running when you see:

```
  ➜  Local:   http://localhost:3000/
```

[OK] Connected when:

- Model Information card shows accuracy: 98.54%
- Sample emails load correctly
- "Analyze Email" button works
- Results show prediction and confidence

---

**Need More Help?**
Check the main [README.md](README.md) for detailed setup instructions.
