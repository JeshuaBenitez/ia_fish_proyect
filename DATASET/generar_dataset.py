# generar_dataset.py
import os
import numpy as np
from PIL import Image
from sklearn.model_selection import train_test_split

IMG_SIZE = 150
DATA_DIR = "data"
NPZ_PATH = "fish_dataset.npz"
CLASSES_PATH = "label_classes.npy"

def load_images():
    X = []
    y = []
    class_names = sorted(
        d for d in os.listdir(DATA_DIR)
        if os.path.isdir(os.path.join(DATA_DIR, d))
    )

    print("Clases encontradas:", class_names)

    for label, class_name in enumerate(class_names):
        class_dir = os.path.join(DATA_DIR, class_name)
        for fname in os.listdir(class_dir):
            fpath = os.path.join(class_dir, fname)
            try:
                img = Image.open(fpath).convert("RGB")
                img = img.resize((IMG_SIZE, IMG_SIZE))
                X.append(np.array(img))
                y.append(label)
            except Exception as e:
                print("Error con", fpath, "->", e)

    X = np.array(X, dtype="float32") / 255.0
    y = np.array(y, dtype="int32")
    np.save(CLASSES_PATH, np.array(class_names))
    print("Shape X:", X.shape, "Shape y:", y.shape)

    return X, y, class_names

if __name__ == "__main__":
    X, y, class_names = load_images()
    X_train, X_val, y_train, y_val = train_test_split(
        X, y, test_size=0.2, random_state=42, stratify=y
    )

    np.savez(
        NPZ_PATH,
        X_train=X_train,
        X_val=X_val,
        y_train=y_train,
        y_val=y_val,
    )

    print("Dataset guardado en", NPZ_PATH)
    print("Clases guardadas en", CLASSES_PATH)
