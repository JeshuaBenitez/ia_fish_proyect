# main.py
from fastapi import FastAPI, UploadFile, File, HTTPException
import numpy as np
import cv2
import os
import tensorflow as tf

app = FastAPI(
    title="API Reconocimiento de Peces (TensorFlow)",
    description="Clasifica imágenes de peces en 5 especies usando un modelo Keras",
    version="1.0.0"
)

# ---------- CONFIGURACIÓN ----------
MODEL_PATH = "reconocimiento-peces/1/modelo.keras"
CLASSES_PATH = "label_classes.npy"
IMG_SIZE = 150
CONFIDENCE_THRESHOLD = 0.60  # umbral del 60%

if not os.path.exists(MODEL_PATH):
    raise RuntimeError(f"No se encontró el modelo Keras en {MODEL_PATH}")

if not os.path.exists(CLASSES_PATH):
    raise RuntimeError(f"No se encontró el archivo de clases en {CLASSES_PATH}")

# Cargar nombres de clases
class_names = np.load(CLASSES_PATH)

# Cargar modelo Keras
model = tf.keras.models.load_model(MODEL_PATH)


def preprocess_image(img_bytes: bytes) -> np.ndarray:
    """Decodifica, redimensiona y normaliza la imagen."""
    nparr = np.frombuffer(img_bytes, np.uint8)
    img = cv2.imdecode(nparr, cv2.IMREAD_COLOR)
    if img is None:
        raise HTTPException(status_code=400, detail="No se pudo leer la imagen")

    img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)
    img = cv2.resize(img, (IMG_SIZE, IMG_SIZE))
    img = img.astype("float32") / 255.0
    img = np.expand_dims(img, axis=0)  # (1, 150, 150, 3)
    return img


def predict(img_tensor: np.ndarray):
    """Hace la predicción con el modelo Keras."""
    preds = model.predict(img_tensor)[0]  # (num_classes,)
    best_idx = int(np.argmax(preds))
    best_conf = float(preds[best_idx])
    return best_idx, best_conf, preds


@app.post("/predict-fish")
async def predict_fish(file: UploadFile = File(...)):
    # A veces desde móviles llega como application/octet-stream, así que no bloqueamos por content_type
    if file.content_type and not file.content_type.startswith("image/"):
        print("Advertencia: content_type recibido:", file.content_type)

    img_bytes = await file.read()
    img_tensor = preprocess_image(img_bytes)

    best_idx, best_conf, preds = predict(img_tensor)
    predicted_class = class_names[best_idx]

    if best_conf < CONFIDENCE_THRESHOLD:
        return {
            "prediction": None,
            "confidence": best_conf,
            "message": "No se reconoce claramente la especie del pez"
        }

    return {
        "prediction": str(predicted_class),
        "confidence": best_conf,
        "probabilities": preds.tolist()
    }
