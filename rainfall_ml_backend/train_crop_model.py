import pandas as pd
import numpy as np
import pickle
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score, classification_report
from sklearn.preprocessing import MinMaxScaler, LabelEncoder
import os

def train_and_save_crop_models():
    # Create directories if they don't exist
    os.makedirs('saved_models', exist_ok=True)
    
    # Load data
    data = pd.read_csv("data/Crop_Recommendation.csv")
    
    print("Dataset shape:", data.shape)
    print("Dataset info:")
    print(data.info())
    print("\nMissing values:")
    print(data.isnull().sum())
    
    # Check unique crops
    print("\nUnique crops in dataset:")
    print(data['label'].unique())
    
    # Train models for each district 
    districts = ['anuradhapura', 'polonnaruwa'] 
    
    for district in districts:
        print(f"\n=== Training model for {district.upper()} ===")
        
        district_data = data.copy()
        
        label_encoder = LabelEncoder()
        scaler = MinMaxScaler()
        
        X = district_data[['rainfall', 'temperature', 'humidity']]
        y = district_data['label']
        
        y_encoded = label_encoder.fit_transform(y)

        X_scaled = scaler.fit_transform(X)

        X_train, X_test, y_train, y_test = train_test_split(
            X_scaled, y_encoded, test_size=0.2, random_state=42
        )
        
        # Train model
        rf_model = RandomForestClassifier(
            n_estimators=100,
            random_state=42,
            max_depth=10,
            min_samples_split=5
        )
        rf_model.fit(X_train, y_train)
        
        # Evaluate model
        y_pred = rf_model.predict(X_test)
        accuracy = accuracy_score(y_test, y_pred)
        
        print(f"Accuracy for {district}: {accuracy:.4f}")
        print(f"Classification Report for {district}:")
        
        # Get original crop names for report
        y_test_original = label_encoder.inverse_transform(y_test)
        y_pred_original = label_encoder.inverse_transform(y_pred)
        print(classification_report(y_test_original, y_pred_original))
        
        # Save model and encoders
        model_path = f'saved_crop_models/rf_{district}.pkl'
        scaler_path = f'saved_crop_models/scaler_{district}.pkl'
        encoder_path = f'saved_crop_models/label_encoder_{district}.pkl'

        with open(model_path, 'wb') as f:
            pickle.dump(rf_model, f)
        
        with open(scaler_path, 'wb') as f:
            pickle.dump(scaler, f)
        
        with open(encoder_path, 'wb') as f:
            pickle.dump(label_encoder, f)
        
        print(f"Model saved to: {model_path}")
        print(f"Scaler saved to: {scaler_path}")
        print(f"Label encoder saved to: {encoder_path}")
        
        # Test prediction
        print(f"\n=== Testing prediction for {district} ===")
        # Test with sample data
        test_rainfall = 150.0
        test_temp = 28.0
        test_humidity = 75.0
        
        test_sample = scaler.transform([[test_rainfall, test_temp, test_humidity]])
        prediction = rf_model.predict(test_sample)
        predicted_crops = label_encoder.inverse_transform(prediction)
        
        # Get top 3 predictions with probabilities
        probabilities = rf_model.predict_proba(test_sample)[0]
        top_3_indices = np.argsort(probabilities)[-3:][::-1]
        
        print(f"Top 3 crop recommendations for rainfall={test_rainfall}mm, temp={test_temp}°C, humidity={test_humidity}%:")
        for i, idx in enumerate(top_3_indices):
            crop_name = label_encoder.inverse_transform([idx])[0]
            confidence = probabilities[idx]
            print(f"{i+1}. {crop_name}: {confidence:.3f} ({confidence*100:.1f}%)")

if __name__ == "__main__":
    print("Training crop recommendation models...")
    train_and_save_crop_models()
    print("\nTraining completed!")