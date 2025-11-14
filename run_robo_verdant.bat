# ROBO_VERDANT Smart Farm Backend (All-in-One)
# Features: Soil Health, Pest Control, Weed Control,
# Water Level, Erosion & Climate, Crop Monitoring

from flask import Flask, jsonify, request
from flask_cors import CORS
import sqlite3
import random
import os

# ----------------------------
# APP SETUP
# ----------------------------
app = Flask(__name__)
CORS(app)

# ----------------------------
# DATABASE SETUP
# ----------------------------
DB_PATH = "sensor_data.db"

def init_db():
    if not os.path.exists(DB_PATH):
        conn = sqlite3.connect(DB_PATH)
        conn.execute('''
        CREATE TABLE IF NOT EXISTS sensor_data (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            temperature REAL,
            moisture REAL,
            pest_detected TEXT,
            weed_level TEXT,
            water_level REAL,
            crop_health TEXT
        )
        ''')
        conn.close()
        print("✅ Database initialized successfully.")

def get_db_connection():
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn

# Initialize DB at startup
init_db()

# ----------------------------
# ROUTES
# ----------------------------
@app.route('/')
def home():
    return jsonify({
        "message": "🌿 ROBO_VERDANT Backend is Running Successfully!",
        "features": [
            "Soil Health", "Pest Control", "Weed Control",
            "Water Level", "Erosion & Climate", "Crop Monitoring"
        ]
    })

# --- SOIL HEALTH ---
@app.route('/soil', methods=['GET'])
def soil_health():
    moisture = round(random.uniform(25, 80), 2)
    ph = round(random.uniform(5.5, 7.5), 2)
    nitrogen = round(random.uniform(2, 10), 2)
    phosphorus = round(random.uniform(1, 6), 2)
    potassium = round(random.uniform(1, 6), 2)
    status = "Healthy" if 6.0 <= ph <= 7.0 and moisture > 40 else "Needs Attention"

    return jsonify({
        "moisture": moisture,
        "ph": ph,
        "nutrients": {"N": nitrogen, "P": phosphorus, "K": potassium},
        "status": status
    })

# --- PEST CONTROL ---
@app.route('/pests', methods=['GET'])
def pests():
    detected = random.choice([True, False])
    level = random.choice(["Low", "Medium", "High"]) if detected else "None"
    recommendation = "Apply organic pesticide" if detected else "No action needed"
    return jsonify({
        "pests_detected": detected,
        "infestation_level": level,
        "recommendation": recommendation
    })

# --- WEED CONTROL ---
@app.route('/weeds', methods=['GET'])
def weeds():
    weed_level = random.choice(["None", "Low", "Medium", "High"])
    recommendation = {
        "None": "No weeds detected.",
        "Low": "Manually remove visible weeds.",
        "Medium": "Use targeted herbicide.",
        "High": "Activate automated weed control."
    }[weed_level]
    return jsonify({
        "weed_level": weed_level,
        "recommendation": recommendation
    })

# --- WATER LEVEL ---
@app.route('/water', methods=['GET'])
def water_level():
    water = round(random.uniform(10, 100), 2)  # water level %
    status = "Sufficient" if water >= 50 else "Low"
    return jsonify({
        "water_level": water,
        "status": status
    })

# --- EROSION & CLIMATE ---
@app.route('/climate', methods=['GET'])
def climate():
    rainfall = round(random.uniform(0, 200), 2)  # mm
    temperature = round(random.uniform(10, 35), 2)  # Celsius
    erosion_risk = "High" if rainfall > 150 else "Low"
    return jsonify({
        "rainfall_mm": rainfall,
        "temperature_C": temperature,
        "erosion_risk": erosion_risk
    })

# --- CROP MONITORING ---
@app.route('/crops', methods=['GET'])
def crops():
    health_status = random.choice(["Excellent", "Good", "Average", "Poor"])
    growth_stage = random.choice(["Seedling", "Vegetative", "Flowering", "Harvest"])
    return jsonify({
        "health_status": health_status,
        "growth_stage": growth_stage
    })

# ----------------------------
# RUN APP
# ----------------------------
if __name__ == '__main__':
    app.run(host="127.0.0.1", port=5000, debug=False)
