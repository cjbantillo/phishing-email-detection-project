# Test Backend Connection Script

Write-Host "================================" -ForegroundColor Cyan
Write-Host "[TEST] Testing Phishing Detector API" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Health Check
Write-Host "Test 1: Health Check" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/health" -Method Get
    Write-Host "[OK] Health Check: " -ForegroundColor Green -NoNewline
    Write-Host "$($response.status)" -ForegroundColor White
} catch {
    Write-Host "[FAIL] Health Check Failed: Backend is not running" -ForegroundColor Red
    Write-Host "  Please start the backend first with: cd Backend && python api.py" -ForegroundColor Yellow
    exit 1
}

# Test 2: Model Info
Write-Host "`nTest 2: Model Information" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/model-info" -Method Get
    Write-Host "[OK] Model: " -ForegroundColor Green -NoNewline
    Write-Host "$($response.model_name)" -ForegroundColor White
    Write-Host "  Algorithm: $($response.algorithm)" -ForegroundColor Gray
    Write-Host "  Accuracy: $($response.accuracy)%" -ForegroundColor Gray
} catch {
    Write-Host "[FAIL] Model Info Failed" -ForegroundColor Red
}

# Test 3: Phishing Email Detection
Write-Host "`nTest 3: Phishing Email Detection" -ForegroundColor Yellow
$phishingEmail = @{
    email_text = "Urgent! Your account will be suspended. Click httpwwwsuspiciouslink immediately to verify your identity and avoid account closure."
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/predict" -Method Post -Body $phishingEmail -ContentType "application/json"
    Write-Host "[OK] Prediction: " -ForegroundColor Green -NoNewline
    Write-Host "$($response.prediction)" -ForegroundColor $(if ($response.is_phishing) { "Red" } else { "Green" })
    Write-Host "  Confidence: $($response.confidence)%" -ForegroundColor Gray
    Write-Host "  Email Length: $($response.email_length) characters" -ForegroundColor Gray
} catch {
    Write-Host "[FAIL] Prediction Failed" -ForegroundColor Red
}

# Test 4: Legitimate Email Detection
Write-Host "`nTest 4: Legitimate Email Detection" -ForegroundColor Yellow
$legitEmail = @{
    email_text = "Hello, I wanted to follow up on our meeting yesterday. Could you please send me the quarterly report when you get a chance? Thanks for your help with this project."
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/predict" -Method Post -Body $legitEmail -ContentType "application/json"
    Write-Host "[OK] Prediction: " -ForegroundColor Green -NoNewline
    Write-Host "$($response.prediction)" -ForegroundColor $(if ($response.is_phishing) { "Red" } else { "Green" })
    Write-Host "  Confidence: $($response.confidence)%" -ForegroundColor Gray
} catch {
    Write-Host "[FAIL] Prediction Failed" -ForegroundColor Red
}

# Test 5: Statistics
Write-Host "`nTest 5: Statistics" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:5000/api/statistics" -Method Get
    Write-Host "[OK] Statistics Retrieved" -ForegroundColor Green
    Write-Host "  Total Predictions: $($response.total_predictions)" -ForegroundColor Gray
    Write-Host "  Phishing Detected: $($response.phishing_detected)" -ForegroundColor Gray
    Write-Host "  Legitimate: $($response.legitimate_detected)" -ForegroundColor Gray
} catch {
    Write-Host "✗ Statistics Failed" -ForegroundColor Red
}

Write-Host "`n================================" -ForegroundColor Cyan
Write-Host "[SUCCESS] All Tests Completed!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Cyan
Write-Host "`nYou can now access the application at:" -ForegroundColor White
Write-Host "  Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host "  Backend:  http://localhost:5000" -ForegroundColor Cyan
