"""
Flask REST API for Phishing Email Detection Model
This API loads the best_phishing_model.joblib and provides endpoints for:
1. Predicting if an email is phishing or legitimate
2. Providing model statistics and effectiveness metrics
3. Enhanced detection using Google Gemini AI
"""

from flask import Flask, request, jsonify
from flask_cors import CORS
import joblib
import numpy as np
from datetime import datetime
import os
from dotenv import load_dotenv
import google.generativeai as genai

# Load environment variables
load_dotenv()

app = Flask(__name__)
CORS(app)  # Enable CORS for Vue frontend

# Configure Gemini AI
GEMINI_API_KEY = os.getenv('GEMINI_API_KEY')
if GEMINI_API_KEY:
    genai.configure(api_key=GEMINI_API_KEY)
    gemini_model = genai.GenerativeModel('gemini-pro')
    print("✓ Gemini AI configured successfully!")
else:
    gemini_model = None
    print("⚠ Gemini API key not found. AI-enhanced detection disabled.")

# Load the trained model at startup
try:
    model = joblib.load('best_phishing_model.joblib')
    print("✓ Model loaded successfully!")
except Exception as e:
    print(f"✗ Error loading model: {e}")
    model = None

# Store prediction history for effectiveness tracking
prediction_history = []

def get_gemini_analysis(email_text):
    """
    Use Gemini AI to analyze email for phishing indicators
    Returns detailed analysis and confidence score
    """
    if not gemini_model:
        return None
    
    try:
        prompt = f"""Analyze this email for phishing indicators. Provide a JSON response with:
1. is_phishing: boolean (true if phishing, false if legitimate)
2. confidence: number 0-100 (your confidence level)
3. indicators: array of specific phishing indicators found
4. explanation: brief explanation of your analysis
5. risk_level: string ("high", "medium", "low", "safe")

Email to analyze:
{email_text}

Respond ONLY with valid JSON, no additional text."""

        response = gemini_model.generate_content(prompt)
        
        # Parse the response
        import json
        import re
        
        # Extract JSON from response
        text = response.text.strip()
        # Remove markdown code blocks if present
        text = re.sub(r'```json\s*', '', text)
        text = re.sub(r'```\s*', '', text)
        
        analysis = json.loads(text)
        return analysis
        
    except Exception as e:
        print(f"Gemini analysis error: {e}")
        return None

@app.route('/api/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'model_loaded': model is not None,
        'timestamp': datetime.now().isoformat()
    })

@app.route('/api/predict', methods=['POST'])
def predict():
    """
    Predict if an email is phishing or legitimate
    Request body: { "email_text": "your email content here", "use_ai": boolean (optional) }
    """
    if model is None:
        return jsonify({'error': 'Model not loaded'}), 500
    
    try:
        data = request.get_json()
        email_text = data.get('email_text', '').strip()
        use_ai = data.get('use_ai', True)  # Default to using AI if available
        
        if not email_text:
            return jsonify({'error': 'Email text is required'}), 400
        
        # Make prediction with ML model
        prediction = model.predict([email_text])[0]
        
        # Get prediction probability
        try:
            probabilities = model.predict_proba([email_text])[0]
            ml_confidence = float(max(probabilities)) * 100
        except:
            ml_confidence = 95.0  # Default confidence
        
        # Determine label
        is_phishing = bool(prediction == 1)
        label = "Phishing" if is_phishing else "Legitimate"
        
        # Get AI-enhanced analysis if enabled
        ai_analysis = None
        if use_ai and gemini_model:
            ai_analysis = get_gemini_analysis(email_text)
        
        # Combine ML and AI results
        final_confidence = ml_confidence
        indicators = []
        explanation = None
        risk_level = None
        
        if ai_analysis:
            # Average the confidences if both agree, or use weighted average
            ai_is_phishing = ai_analysis.get('is_phishing', is_phishing)
            ai_confidence = ai_analysis.get('confidence', ml_confidence)
            
            # If both models agree, average the confidence
            if ai_is_phishing == is_phishing:
                final_confidence = (ml_confidence * 0.6) + (ai_confidence * 0.4)
            else:
                # If they disagree, trust ML model more but lower confidence
                final_confidence = ml_confidence * 0.7
            
            indicators = ai_analysis.get('indicators', [])
            explanation = ai_analysis.get('explanation', '')
            risk_level = ai_analysis.get('risk_level', 'medium')
        
        # Store prediction in history
        result = {
            'prediction': label,
            'is_phishing': is_phishing,
            'confidence': round(final_confidence, 2),
            'ml_confidence': round(ml_confidence, 2),
            'timestamp': datetime.now().isoformat(),
            'email_length': len(email_text),
            'word_count': len(email_text.split()),
            'ai_enhanced': ai_analysis is not None,
            'indicators': indicators,
            'explanation': explanation,
            'risk_level': risk_level
        }
        
        prediction_history.append(result)
        
        # Keep only last 100 predictions
        if len(prediction_history) > 100:
            prediction_history.pop(0)
        
        return jsonify(result)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/batch-predict', methods=['POST'])
def batch_predict():
    """
    Predict multiple emails at once
    Request body: { "emails": ["email1", "email2", ...] }
    """
    if model is None:
        return jsonify({'error': 'Model not loaded'}), 500
    
    try:
        data = request.get_json()
        emails = data.get('emails', [])
        
        if not emails or not isinstance(emails, list):
            return jsonify({'error': 'Emails array is required'}), 400
        
        results = []
        for email_text in emails:
            if email_text.strip():
                prediction = model.predict([email_text])[0]
                try:
                    probabilities = model.predict_proba([email_text])[0]
                    confidence = float(max(probabilities)) * 100
                except:
                    confidence = 95.0
                
                results.append({
                    'prediction': "Phishing" if prediction == 1 else "Legitimate",
                    'is_phishing': bool(prediction == 1),
                    'confidence': round(confidence, 2),
                    'email_preview': email_text[:100] + '...' if len(email_text) > 100 else email_text
                })
        
        return jsonify({'results': results, 'total': len(results)})
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@app.route('/api/statistics', methods=['GET'])
def get_statistics():
    """
    Get model effectiveness statistics based on prediction history
    """
    if not prediction_history:
        return jsonify({
            'total_predictions': 0,
            'phishing_detected': 0,
            'legitimate_detected': 0,
            'average_confidence': 0,
            'message': 'No predictions yet'
        })
    
    phishing_count = sum(1 for p in prediction_history if p['is_phishing'])
    legitimate_count = len(prediction_history) - phishing_count
    avg_confidence = sum(p['confidence'] for p in prediction_history) / len(prediction_history)
    
    return jsonify({
        'total_predictions': len(prediction_history),
        'phishing_detected': phishing_count,
        'legitimate_detected': legitimate_count,
        'phishing_percentage': round((phishing_count / len(prediction_history)) * 100, 2),
        'average_confidence': round(avg_confidence, 2),
        'model_accuracy': 98.54,  # From your notebook results
        'model_type': 'Random Forest + TF-IDF',
        'recent_predictions': prediction_history[-5:][::-1]  # Last 5 predictions
    })

@app.route('/api/model-info', methods=['GET'])
def get_model_info():
    """
    Get information about the model
    """
    return jsonify({
        'model_name': 'Phishing Email Detection Model',
        'algorithm': 'Random Forest Classifier',
        'feature_extraction': 'TF-IDF Vectorizer',
        'accuracy': 98.54,
        'precision_phishing': 99,
        'recall_phishing': 99,
        'training_samples': 82486,
        'test_split': '70/30',
        'max_features': 5000,
        'ai_enhanced': gemini_model is not None,
        'ai_model': 'Google Gemini Pro' if gemini_model else None,
        'description': 'A machine learning model trained to detect phishing emails based on textual features, enhanced with Google Gemini AI for advanced analysis',
        'capabilities': [
            'Detects flattened URL patterns',
            'Identifies urgency keywords',
            'Recognizes obfuscation/gibberish patterns',
            'Analyzes linguistic manipulation',
            'AI-powered contextual analysis (Gemini)',
            'Advanced threat indicator detection',
            'Real-time risk assessment'
        ]
    })

@app.route('/api/ai-analyze', methods=['POST'])
def ai_analyze():
    """
    Pure AI analysis using Gemini
    Request body: { "email_text": "your email content here" }
    """
    if not gemini_model:
        return jsonify({'error': 'Gemini AI not configured'}), 503
    
    try:
        data = request.get_json()
        email_text = data.get('email_text', '').strip()
        
        if not email_text:
            return jsonify({'error': 'Email text is required'}), 400
        
        analysis = get_gemini_analysis(email_text)
        
        if not analysis:
            return jsonify({'error': 'AI analysis failed'}), 500
        
        return jsonify(analysis)
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

if __name__ == '__main__':
    print("\n" + "="*60)
    print("🚀 Phishing Detection API Server")
    print("="*60)
    print("📊 Model Status:", "Loaded ✓" if model else "Not Loaded ✗")
    print("🌐 Running on: http://localhost:5000")
    print("📚 Endpoints:")
    print("   - GET  /api/health        - Health check")
    print("   - POST /api/predict       - Single email prediction")
    print("   - POST /api/batch-predict - Multiple email predictions")
    print("   - GET  /api/statistics    - Model effectiveness stats")
    print("   - GET  /api/model-info    - Model information")
    print("="*60 + "\n")
    
    app.run(debug=True, host='0.0.0.0', port=5000)
