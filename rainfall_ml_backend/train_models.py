import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from sklearn.preprocessing import StandardScaler
import xgboost as xgb
import joblib
import json
import os
from datetime import datetime

# Load datasets
anuradhapura_df = pd.read_csv('data/Anuradhapura.csv', encoding='ISO-8859-1')
polonnaruwa_df = pd.read_csv('data/Polonnaruwa.csv', encoding='ISO-8859-1')

print("Anuradhapura columns:", anuradhapura_df.columns.tolist())
print("Anuradhapura shape:", anuradhapura_df.shape)

# Analyze rainfall distribution
print("\nRainfall Analysis:")
print("Anuradhapura rainfall stats:")
print(anuradhapura_df['Daily precipitation (mm)'].describe())
print("\nPolonnaruwa rainfall stats:")
print(polonnaruwa_df['Daily precipitation (mm)'].describe())

# Check divisions
print(f"\nAnuradhapura divisions: {anuradhapura_df['Division'].unique()}")
print(f"Polonnaruwa divisions: {polonnaruwa_df['Division'].unique()}")

# Use exact feature names from your data
features = [
    'Avg. Temparature (°C)',  
    'Max temperature',
    'Min temperature', 
    'Relative humidity (%)',
    'Surface pressure (kPa)',
    'Wind speed at 10m (m/s)',
    'Surface soil wetness'
]

target_column = 'Daily precipitation (mm)'

def prepare_division_specific_data(df, features, target_column):
    """Prepare data with division-specific information"""
    
    # Check for missing columns
    missing_cols = [col for col in features + [target_column] if col not in df.columns]
    if missing_cols:
        print(f"Missing columns: {missing_cols}")
        return None
    
    # Clean data
    df_clean = df.copy()
    
    # Remove rows with missing target values
    df_clean = df_clean.dropna(subset=[target_column])
    
    # Fill missing feature values with median
    for feature in features:
        df_clean[feature] = df_clean[feature].fillna(df_clean[feature].median())
    
    # Remove extreme outliers in rainfall (likely data errors)
    q99 = df_clean[target_column].quantile(0.99)
    df_clean = df_clean[df_clean[target_column] <= q99]
    
    # Ensure non-negative rainfall
    df_clean[target_column] = df_clean[target_column].clip(lower=0)
    
    print(f"Data cleaned - Final shape: {df_clean.shape}")
    print(f"Rainfall range: {df_clean[target_column].min():.2f} - {df_clean[target_column].max():.2f} mm")
    
    return df_clean

# Prepare data for both districts
print("\nPreparing Anuradhapura data...")
anuradhapura_clean = prepare_division_specific_data(anuradhapura_df, features, target_column)

print("\nPreparing Polonnaruwa data...")
polonnaruwa_clean = prepare_division_specific_data(polonnaruwa_df, features, target_column)

if anuradhapura_clean is None or polonnaruwa_clean is None:
    print("Data preparation failed!")
    exit(1)

def train_district_model(df, district_name, features, target_column):
    """Train a model for a specific district"""
    
    print(f"\nTraining model for {district_name}...")
    
    # Prepare features and target
    X = df[features].copy()
    y = df[target_column].copy()
    
    print(f"Training data - X shape: {X.shape}, y range: {y.min():.2f}-{y.max():.2f}")
    
    # Split data
    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=42, stratify=pd.cut(y, bins=5, duplicates='drop')
    )
    
    # Scale features to improve model performance
    scaler = StandardScaler()
    X_train_scaled = scaler.fit_transform(X_train)
    X_test_scaled = scaler.transform(X_test)
    
    # Train Random Forest with parameters tuned for low rainfall values
    rf_model = RandomForestRegressor(
        n_estimators=200,
        max_depth=8,
        min_samples_split=10,
        min_samples_leaf=5,
        random_state=42,
        oob_score=True
    )
    rf_model.fit(X_train_scaled, y_train)
    
    # Train XGBoost with parameters for regression
    xgb_model = xgb.XGBRegressor(
        n_estimators=200,
        max_depth=6,
        learning_rate=0.1,
        subsample=0.8,
        colsample_bytree=0.8,
        random_state=42,
        objective='reg:squarederror'
    )
    xgb_model.fit(X_train_scaled, y_train)
    
    # Make predictions
    y_pred_rf = rf_model.predict(X_test_scaled)
    y_pred_xgb = xgb_model.predict(X_test_scaled)
    
    # Ensure non-negative predictions
    y_pred_rf = np.clip(y_pred_rf, 0, None)
    y_pred_xgb = np.clip(y_pred_xgb, 0, None)
    
    # Calculate metrics
    rf_metrics = {
        'mae': mean_absolute_error(y_test, y_pred_rf),
        'rmse': np.sqrt(mean_squared_error(y_test, y_pred_rf)),
        'r2': r2_score(y_test, y_pred_rf)
    }
    
    xgb_metrics = {
        'mae': mean_absolute_error(y_test, y_pred_xgb),
        'rmse': np.sqrt(mean_squared_error(y_test, y_pred_xgb)),
        'r2': r2_score(y_test, y_pred_xgb)
    }
    
    print(f"Random Forest - MAE: {rf_metrics['mae']:.3f}, RMSE: {rf_metrics['rmse']:.3f}, R²: {rf_metrics['r2']:.3f}")
    print(f"XGBoost - MAE: {xgb_metrics['mae']:.3f}, RMSE: {xgb_metrics['rmse']:.3f}, R²: {xgb_metrics['r2']:.3f}")
    
    # Check prediction ranges
    print(f"RF predictions range: {y_pred_rf.min():.2f} - {y_pred_rf.max():.2f}")
    print(f"XGB predictions range: {y_pred_xgb.min():.2f} - {y_pred_xgb.max():.2f}")
    print(f"Actual test range: {y_test.min():.2f} - {y_test.max():.2f}")
    
    return {
        'rf_model': rf_model,
        'xgb_model': xgb_model,
        'scaler': scaler,
        'rf_metrics': rf_metrics,
        'xgb_metrics': xgb_metrics,
        'divisions': df['Division'].unique().tolist(),
        'division_stats': df.groupby('Division')[target_column].agg(['mean', 'std', 'count']).to_dict()
    }

# Train models for both districts
anuradhapura_models = train_district_model(anuradhapura_clean, "Anuradhapura", features, target_column)
polonnaruwa_models = train_district_model(polonnaruwa_clean, "Polonnaruwa", features, target_column)

# Save models with scalers
def save_models_with_division_data():
    """Save models with division-specific information"""
    
    os.makedirs('saved_models', exist_ok=True)
    
    try:
        # Save Random Forest models
        joblib.dump(anuradhapura_models['rf_model'], 'saved_models/rf_anuradhapura.pkl')
        joblib.dump(polonnaruwa_models['rf_model'], 'saved_models/rf_polonnaruwa.pkl')
        
        # Save XGBoost models
        anuradhapura_models['xgb_model'].save_model('saved_models/xgb_anuradhapura.json')
        polonnaruwa_models['xgb_model'].save_model('saved_models/xgb_polonnaruwa.json')
        
        # Save scalers (IMPORTANT for consistent predictions)
        joblib.dump(anuradhapura_models['scaler'], 'saved_models/scaler_anuradhapura.pkl')
        joblib.dump(polonnaruwa_models['scaler'], 'saved_models/scaler_polonnaruwa.pkl')
        
        # Save division-specific data for realistic predictions
        division_data = {}
        
        # Anuradhapura division stats
        for division in anuradhapura_models['divisions']:
            div_data = anuradhapura_clean[anuradhapura_clean['Division'] == division]
            if len(div_data) > 0:
                division_data[f"anuradhapura_{division.lower()}"] = {
                    'avg_rainfall': float(div_data[target_column].mean()),
                    'std_rainfall': float(div_data[target_column].std()),
                    'seasonal_pattern': div_data[target_column].values[:365].tolist() if len(div_data) >= 365 else div_data[target_column].values.tolist(),
                    'avg_features': div_data[features].mean().to_dict()
                }
        
        # Polonnaruwa division stats  
        for division in polonnaruwa_models['divisions']:
            div_data = polonnaruwa_clean[polonnaruwa_clean['Division'] == division]
            if len(div_data) > 0:
                division_data[f"polonnaruwa_{division.lower()}"] = {
                    'avg_rainfall': float(div_data[target_column].mean()),
                    'std_rainfall': float(div_data[target_column].std()),
                    'seasonal_pattern': div_data[target_column].values[:365].tolist() if len(div_data) >= 365 else div_data[target_column].values.tolist(),
                    'avg_features': div_data[features].mean().to_dict()
                }
        
        # Save comprehensive metadata
        metadata = {
            'features': features,
            'target_column': target_column,
            'districts': {
                'anuradhapura': anuradhapura_models['divisions'],
                'polonnaruwa': polonnaruwa_models['divisions']
            },
            'model_performance': {
                'anuradhapura_rf': anuradhapura_models['rf_metrics'],
                'anuradhapura_xgb': anuradhapura_models['xgb_metrics'],
                'polonnaruwa_rf': polonnaruwa_models['rf_metrics'],
                'polonnaruwa_xgb': polonnaruwa_models['xgb_metrics']
            },
            'data_ranges': {
                'anuradhapura_rainfall_range': [
                    float(anuradhapura_clean[target_column].min()),
                    float(anuradhapura_clean[target_column].max())
                ],
                'polonnaruwa_rainfall_range': [
                    float(polonnaruwa_clean[target_column].min()),
                    float(polonnaruwa_clean[target_column].max())
                ]
            },
            'division_data': division_data,
            'training_date': datetime.now().isoformat()
        }
        
        with open('saved_models/model_metadata.json', 'w') as f:
            json.dump(metadata, f, indent=2)
        
        print("Models and metadata saved successfully!")
        return True
        
    except Exception as e:
        print(f"Error saving models: {e}")
        return False

# Test predictions to verify realistic outputs
def test_realistic_predictions():
    """Test if models produce realistic rainfall values"""
    
    print("\nTesting model predictions...")
    
    # Sample weather data from your typical range
    sample_weather = np.array([[
        28.0,  # Avg temperature
        32.0,  # Max temperature  
        24.0,  # Min temperature
        75.0,  # Humidity
        101.3, # Pressure
        5.0,   # Wind speed
        30.0   # Soil wetness
    ]])
    
    # Scale the sample data
    sample_scaled_a = anuradhapura_models['scaler'].transform(sample_weather)
    sample_scaled_p = polonnaruwa_models['scaler'].transform(sample_weather)
    
    # Test predictions
    rf_pred_a = anuradhapura_models['rf_model'].predict(sample_scaled_a)[0]
    xgb_pred_a = anuradhapura_models['xgb_model'].predict(sample_scaled_a)[0]
    rf_pred_p = polonnaruwa_models['rf_model'].predict(sample_scaled_p)[0]
    xgb_pred_p = polonnaruwa_models['xgb_model'].predict(sample_scaled_p)[0]
    
    print(f"Anuradhapura RF prediction: {rf_pred_a:.2f}mm")
    print(f"Anuradhapura XGB prediction: {xgb_pred_a:.2f}mm")
    print(f"Polonnaruwa RF prediction: {rf_pred_p:.2f}mm")
    print(f"Polonnaruwa XGB prediction: {xgb_pred_p:.2f}mm")
    
    # Check if predictions are in realistic range (0-25mm based on your data)
    realistic_range = all(0 <= pred <= 50 for pred in [rf_pred_a, xgb_pred_a, rf_pred_p, xgb_pred_p])
    print(f"Predictions in realistic range: {realistic_range}")
    
    return realistic_range

# Save models and test
if save_models_with_division_data():
    test_realistic_predictions()
    print("\nModel training complete!")
else:
    print("Model saving failed!")