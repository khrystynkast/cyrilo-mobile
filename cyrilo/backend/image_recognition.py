import joblib
import cv2
import numpy as np

# Завантаження моделі класифікатора
model = joblib.load("model/digit_recognizer")

# Функція для передобробки зображення
def preprocess_image(pixels):
    im_gray = cv2.cvtColor(pixels, cv2.COLOR_BGR2GRAY)
    im_gray = cv2.GaussianBlur(im_gray, (15, 15), 0)
    ret, im_th = cv2.threshold(im_gray, 100, 255, cv2.THRESH_BINARY)
    roi = cv2.resize(im_th, (28, 28), interpolation=cv2.INTER_AREA)
    rows, cols = roi.shape
    X = []

    # Заповнення масиву даних з пікселів по одному
    for i in range(rows):
        for j in range(cols):
            k = roi[i, j]
            if k > 100:
                k = 1
            else:
                k = 0
            X.append(k)
    
    return np.array(X).reshape(1, -1)

# Функція для прогнозування
def predict(pixels):
    X = preprocess_image(pixels)
    predictions = model.predict(X)
    return predictions[0]

# Приклад використання
if __name__ == "__main__":
    # Тут буде приклад зображення у вигляді масиву пікселів
    example_pixels = np.zeros((500, 500, 3), dtype=np.uint8)  # замінити на реальні дані
    prediction = predict(example_pixels)
    print("Prediction:", prediction)
