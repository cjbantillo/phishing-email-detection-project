# Phishing Email Detector - AI Model Evaluation System

A full-stack web application for evaluating the effectiveness of a machine learning model in detecting phishing emails. Built with **Vue 3** frontend and **Flask** backend, utilizing a Random Forest classifier trained on 82,486 emails.

## Project Overview

This application is part of an IT 113 thesis project demonstrating the practical application of machine learning in cybersecurity. The model achieves **98.54% accuracy** in distinguishing between legitimate and phishing emails.

### Key Features

- **Real-time Email Analysis**: Paste any email content and get instant phishing detection results
- **Model Effectiveness Tracking**: View statistics on predictions, detection rates, and confidence levels
- **Confidence Scoring**: See how confident the model is in its predictions
- **Sample Test Cases**: Pre-loaded phishing and legitimate email samples for testing
- **Live Statistics**: Track total predictions, phishing detection rate, and average confidence
- **Detailed Model Information**: View accuracy, precision, recall, and training details

## Architecture

### Backend (Flask REST API)

- **Framework**: Flask with Flask-CORS
- **ML Model**: Random Forest Classifier with TF-IDF Vectorization
- **Model File**: `best_phishing_model.joblib`
- **Endpoints**:
  - `GET /api/health` - Health check
  - `POST /api/predict` - Single email prediction
  - `POST /api/batch-predict` - Multiple email predictions
  - `GET /api/statistics` - Model effectiveness statistics
  - `GET /api/model-info` - Model details and capabilities

### Frontend (Vue 3)

- **Framework**: Vue 3 with Composition API
- **Build Tool**: Vite
- **HTTP Client**: Axios
- **Styling**: Custom CSS with modern gradient design

## Installation & Setup

### Prerequisites

- Python 3.8+
- Node.js 16+
- npm or yarn

### Quick Start (Automated)

**Windows:**

```bash
# Double-click start.bat or run in terminal:
start.bat
```

**Linux/Mac:**

```bash
chmod +x start.sh
./start.sh
```

The automated script will:

1. Check all dependencies
2. Verify the model file exists
3. Start the Flask backend (port 5000)
4. Start the Vue frontend (port 3000)
5. Test the connection

### Manual Setup

#### Backend Setup

1. Navigate to the Backend directory:

```bash
cd Backend
```

2. Create virtual environment (recommended):

```bash
python -m venv venv

# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

3. Install Python dependencies:

```bash
pip install -r requirements.txt
```

4. Ensure the model file exists:

```
Backend/
├── best_phishing_model.joblib  ← This file must be present
├── api.py
└── requirements.txt
```

**If model file is missing:** Run [final_project_for_113.ipynb](Backend/final_project_for_113.ipynb) to generate it.

5. Start the Flask server:

```bash
python api.py
```

The API will run at `http://localhost:5000`

You should see:

```
✓ Model loaded successfully!
🚀 Phishing Detection API Server
🌐 Running on: http://localhost:5000
```

#### Frontend Setup

1. Open a **new terminal** and navigate to the Frontend directory:

```bash
cd Frontend
```

2. Install dependencies:

```bash
npm install
```

3. Start the development server:

```bash
npm run dev
```

The application will run at `http://localhost:3000`

### Testing the Connection

Run the PowerShell test script to verify everything is connected:

```powershell
.\test-connection.ps1
```

Or test manually with curl:

```bash
# Health check
curl http://localhost:5000/api/health

# Test prediction
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -d "{\"email_text\":\"Urgent! Click httpwwwsuspicious to verify\"}"
```

## Usage

### Testing the Model

1. **Open the application** in your browser at `http://localhost:3000`

2. **View Model Information**: The top card displays the model's accuracy, precision, recall, and algorithm details

3. **Test an Email**:

   - Paste email content into the text area, OR
   - Click "Load Sample" to load a random test case, OR
   - Click on one of the sample cards at the bottom

4. **Analyze**: Click the "Analyze Email" button

5. **Review Results**:

   - See if the email is classified as Phishing or Legitimate
   - View confidence level (percentage)
   - Check email statistics (length, word count)
   - Read explanation of detected patterns

6. **Track Effectiveness**:
   - Scroll to the "Model Effectiveness Statistics" section
   - View total predictions made
   - See phishing vs. legitimate detection counts
   - Monitor average confidence levels
   - Click "Refresh Statistics" to update

### Sample Test Cases

The app includes 4 pre-loaded samples:

- **2 Phishing Emails**: Containing urgency keywords, suspicious URLs
- **2 Legitimate Emails**: Normal communication patterns

Click any sample card to load it and test the model.

## Model Details

### Training Data

- **Total Emails**: 82,486
- **Training Split**: 70% training, 30% testing
- **Label Distribution**: Balanced phishing (1) and legitimate (0)

### Algorithm

- **Classifier**: Random Forest (100 estimators)
- **Feature Extraction**: TF-IDF Vectorizer (5000 max features)
- **Preprocessing**: Lowercase, stripped punctuation, tokenized

### Performance Metrics

- **Accuracy**: 98.54%
- **Precision (Phishing)**: 99%
- **Recall (Phishing)**: 99%
- **F1-Score**: 99%

### Detection Capabilities

The model can detect:

- Flattened URL patterns (`httpwww...`)
- Urgency-based language manipulation
- Obfuscation/gibberish patterns
- Financial phishing keywords
- Pretexting and social engineering language

## Project Structure

```
IT 113/
├── Backend/
│   ├── api.py                          # Flask REST API server
│   ├── requirements.txt                # Python dependencies
│   ├── best_phishing_model.joblib     # Trained ML model
│   ├── final_project_for_113.ipynb    # Model training notebook
│   └── datasets/                       # Training datasets
│       ├── phishing_email.csv
│       └── ...
│
└── Frontend/
    ├── src/
    │   ├── App.vue                     # Main Vue component
    │   ├── main.js                     # Vue app entry point
    │   └── style.css                   # Global styles
    ├── index.html                      # HTML template
    ├── package.json                    # Node dependencies
    └── vite.config.js                  # Vite configuration
```

## API Documentation

### POST /api/predict

Analyze a single email for phishing indicators.

**Request Body**:

```json
{
  "email_text": "Your email content here..."
}
```

**Response**:

```json
{
  "prediction": "Phishing",
  "is_phishing": true,
  "confidence": 98.5,
  "timestamp": "2025-12-19T10:30:00",
  "email_length": 245,
  "word_count": 42
}
```

### GET /api/statistics

Get model effectiveness statistics.

**Response**:

```json
{
  "total_predictions": 50,
  "phishing_detected": 25,
  "legitimate_detected": 25,
  "phishing_percentage": 50.0,
  "average_confidence": 97.3,
  "model_accuracy": 98.54,
  "model_type": "Random Forest + TF-IDF"
}
```

### GET /api/model-info

Get detailed model information.

**Response**:

```json
{
  "model_name": "Phishing Email Detection Model",
  "algorithm": "Random Forest Classifier",
  "accuracy": 98.54,
  "precision_phishing": 99,
  "recall_phishing": 99,
  "training_samples": 82486
}
```

## Features Showcase

### Real-time Analysis

- Instant feedback on email content
- Visual confidence meter with color-coded results
- Detailed breakdown of email characteristics

### Interactive Statistics

- Live tracking of all predictions made
- Phishing vs. legitimate detection ratios
- Average confidence scoring
- Model performance metrics

### User Experience

- Modern gradient design
- Responsive layout for all devices
- Hover effects and smooth animations
- Clear visual indicators (red for phishing, green for safe)
- Loading states and error handling

## Security Notes

This model is designed for **educational and demonstration purposes**. While it achieves high accuracy:

- **WARNING**: No model is 100% accurate
- Always verify suspicious emails through official channels
- Use as part of a multi-layered security approach
- Train users to recognize phishing patterns manually

## Contributing

This is a thesis project for IT 113. For questions or suggestions, please contact the project maintainer.

## License

This project is created for academic purposes as part of the IT 113 thesis requirements.

## Acknowledgments

- Dataset: Compiled from multiple public phishing email datasets
- Framework: Vue 3, Flask, scikit-learn
- Model Training: Jupyter Notebook environment
- Inspiration: NIST Cybersecurity Framework

---

**Built for IT 113 Thesis Project**  
_Demonstrating the power of Machine Learning in Cybersecurity_
# phishing-email-detection-project
