from flask import Flask, request, jsonify
from flask_cors import CORS
import pickle
import numpy as np
import pandas as pd
import os
from datetime import datetime
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = Flask(__name__)
CORS(app)

# Global variables to store loaded models
models = {}
scalers = {}
label_encoders = {}

def load_models():
    """Load all trained models, scalers, and encoders"""
    districts = ['anuradhapura', 'polonnaruwa']
    
    for district in districts:
        try:
            # Load model
            model_path = f'saved_crop_models/rf_{district}.pkl'
            with open(model_path, 'rb') as f:
                models[district] = pickle.load(f)
            
            # Load scaler
            scaler_path = f'saved_crop_models/scaler_{district}.pkl'
            with open(scaler_path, 'rb') as f:
                scalers[district] = pickle.load(f)
            
            # Load label encoder
            encoder_path = f'saved_crop_models/label_encoder_{district}.pkl'
            with open(encoder_path, 'rb') as f:
                label_encoders[district] = pickle.load(f)
            
            logger.info(f"Successfully loaded model for {district}")
            
        except FileNotFoundError as e:
            logger.error(f"Model files not found for {district}: {e}")
        except Exception as e:
            logger.error(f"Error loading model for {district}: {e}")

def get_crop_descriptions():
    """Return descriptions for different crops"""
    descriptions = {
        'rice': 'Perfect for high rainfall areas with consistent water supply',
        'maize': 'Suitable for moderate rainfall with good drainage',
        'wheat': 'Thrives in cooler temperatures with moderate rainfall',
        'barley': 'Good for areas with limited water and cooler climate',
        'sugarcane': 'Requires high rainfall and warm temperatures',
        'cotton': 'Best for warm climate with moderate to high rainfall',
        'jute': 'Suitable for high humidity and good rainfall',
        'coconut': 'Tropical crop requiring consistent moisture',
        'papaya': 'Thrives in warm, humid conditions',
        'banana': 'Requires high humidity and consistent rainfall',
        'mango': 'Suitable for warm climate with seasonal rainfall',
        'grapes': 'Good for areas with moderate rainfall and temperature',
        'watermelon': 'Requires warm weather and moderate water',
        'muskmelon': 'Thrives in warm, dry conditions',
        'apple': 'Best for cooler temperatures with moderate rainfall',
        'orange': 'Suitable for warm climate with good rainfall',
        'papaya': 'Tropical fruit requiring warm, humid conditions',
        'pomegranate': 'Drought tolerant, suitable for semi-arid regions',
        'kidney_beans': 'Good for moderate climate and rainfall',
        'pigeonpeas': 'Drought tolerant legume for dry areas',
        'mothbeans': 'Suitable for arid and semi-arid regions',
        'chickpea': 'Winter crop requiring cool, dry weather',
        'lentil': 'Cool season crop with low water requirement'
    }
    return descriptions

@app.route('/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    return jsonify({
        'status': 'healthy',
        'timestamp': datetime.now().isoformat(),
        'models_loaded': len(models),
        'available_districts': list(models.keys())
    })

@app.route('/recommend_crops', methods=['POST'])
def recommend_crops():
    """Main endpoint for crop recommendations"""
    try:
        data = request.get_json()
        
        # Validate required fields
        required_fields = ['district', 'division', 'rainfall_forecast', 'environmental_conditions']
        for field in required_fields:
            if field not in data:
                return jsonify({
                    'success': False,
                    'error': f'Missing required field: {field}'
                }), 400
        
        district = data['district'].lower()
        division = data['division']
        rainfall_data = data['rainfall_forecast']
        env_conditions = data['environmental_conditions']
        
        logger.info(f"Processing crop recommendation for {division}, {district}")
        
        # Check if model exists for district
        if district not in models:
            return jsonify({
                'success': False,
                'error': f'Model not available for district: {district}'
            }), 404
        
        # Extract features
        try:
            total_rainfall = rainfall_data['total_rainfall']
            temperature = env_conditions['temperature']
            humidity = env_conditions['humidity']
            
            # Prepare features for prediction
            features = np.array([[total_rainfall, temperature, humidity]])
            
            # Scale features
            features_scaled = scalers[district].transform(features)
            
            # Get predictions and probabilities
            model = models[district]
            probabilities = model.predict_proba(features_scaled)[0]
            
            # Get top crop recommendations (top 3-5)
            top_n = min(5, len(probabilities))  # Get top 5 or less if fewer crops available
            top_indices = np.argsort(probabilities)[-top_n:][::-1]
            
            # Get crop descriptions
            crop_descriptions = get_crop_descriptions()
            
            recommendations = []
            for idx in top_indices:
                crop_name = label_encoders[district].inverse_transform([idx])[0]
                confidence = float(probabilities[idx])
                
                # Only include crops with reasonable confidence (>0.1 or 10%)
                if confidence > 0.1:
                    description = crop_descriptions.get(
                        crop_name.lower(), 
                        f'Suitable for the predicted conditions in {division}'
                    )
                    
                    recommendations.append({
                        'crop_name': crop_name.title(),
                        'confidence': confidence,
                        'description': description
                    })
            
            # If no good recommendations found, provide top 3 anyway
            if not recommendations:
                for i in range(min(3, len(top_indices))):
                    idx = top_indices[i]
                    crop_name = label_encoders[district].inverse_transform([idx])[0]
                    confidence = float(probabilities[idx])
                    
                    recommendations.append({
                        'crop_name': crop_name.title(),
                        'confidence': confidence,
                        'description': f'Moderately suitable for current conditions'
                    })
            
            logger.info(f"Generated {len(recommendations)} recommendations")
            
            return jsonify({
                'success': True,
                'district': district.title(),
                'division': division,
                'recommendations': recommendations,
                'conditions_analyzed': {
                    'total_rainfall_mm': total_rainfall,
                    'temperature_c': temperature,
                    'humidity_percent': humidity
                },
                'timestamp': datetime.now().isoformat()
            })
            
        except KeyError as e:
            return jsonify({
                'success': False,
                'error': f'Missing required data field: {e}'
            }), 400
        except Exception as e:
            logger.error(f"Error in prediction: {e}")
            return jsonify({
                'success': False,
                'error': f'Prediction error: {str(e)}'
            }), 500
            
    except Exception as e:
        logger.error(f"Error processing request: {e}")
        return jsonify({
            'success': False,
            'error': f'Server error: {str(e)}'
        }), 500

@app.route('/crops/info', methods=['GET'])
def get_crop_info():
    """Get information about available crops"""
    try:
        district = request.args.get('district', 'anuradhapura').lower()
        
        if district not in label_encoders:
            return jsonify({
                'success': False,
                'error': f'District {district} not available'
            }), 404
        
        # Get all crop names
        all_crops = label_encoders[district].classes_
        crop_descriptions = get_crop_descriptions()
        
        crops_info = []
        for crop in all_crops:
            crops_info.append({
                'name': crop.title(),
                'description': crop_descriptions.get(
                    crop.lower(), 
                    'Agricultural crop suitable for various conditions'
                )
            })
        
        return jsonify({
            'success': True,
            'district': district.title(),
            'total_crops': len(crops_info),
            'crops': crops_info
        })
        
    except Exception as e:
        logger.error(f"Error getting crop info: {e}")
        return jsonify({
            'success': False,
            'error': str(e)
        }), 500

if __name__ == '__main__':
    print("Loading crop recommendation models...")
    load_models()
    
    if not models:
        print("⚠️  Warning: No models loaded! Please run train_crop_models.py first.")
    else:
        print(f"✅ Successfully loaded models for {len(models)} districts")
        print(f"Available districts: {list(models.keys())}")
    
    print("Starting Crop Recommendation API server...")
    app.run(host='0.0.0.0', port=5001, debug=True)