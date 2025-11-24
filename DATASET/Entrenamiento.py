# Entrenamiento.py
import numpy as np
import tensorflow as tf
import os

IMG_SIZE = 150
NPZ_PATH = "fish_dataset.npz"
CLASSES_PATH = "label_classes.npy"
MODEL_DIR = "reconocimiento-peces/1"
os.makedirs(MODEL_DIR, exist_ok=True)

def build_model(num_classes: int):
    model = tf.keras.Sequential([
        tf.keras.layers.Input(shape=(IMG_SIZE, IMG_SIZE, 3)),
        tf.keras.layers.Conv2D(32, (3, 3), activation="relu"),
        tf.keras.layers.MaxPooling2D(2, 2),

        tf.keras.layers.Conv2D(64, (3, 3), activation="relu"),
        tf.keras.layers.MaxPooling2D(2, 2),

        tf.keras.layers.Conv2D(128, (3, 3), activation="relu"),
        tf.keras.layers.MaxPooling2D(2, 2),

        tf.keras.layers.Flatten(),
        tf.keras.layers.Dense(128, activation="relu"),
        tf.keras.layers.Dropout(0.5),
        tf.keras.layers.Dense(num_classes, activation="softmax"),
    ])
    model.compile(
        optimizer="adam",
        loss="sparse_categorical_crossentropy",
        metrics=["accuracy"],
    )
    return model

if __name__ == "__main__":
    data = np.load(NPZ_PATH)
    X_train, X_val = data["X_train"], data["X_val"]
    y_train, y_val = data["y_train"], data["y_val"]

    class_names = np.load(CLASSES_PATH)
    num_classes = len(class_names)
    print("Clases:", class_names)

    model = build_model(num_classes)
    model.summary()

    model.fit(
        X_train, y_train,
        validation_data=(X_val, y_val),
        batch_size=32,
        epochs=15,
    )

    # Guardamos SOLO el modelo Keras, que usará tu API
    keras_path = os.path.join(MODEL_DIR, "modelo.keras")
    model.save(keras_path)
    print("Modelo Keras guardado en", keras_path)
