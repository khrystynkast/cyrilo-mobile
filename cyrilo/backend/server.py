from flask import Flask, request, jsonify
import numpy as np
import joblib
import cv2

# Загружаем модель
model = joblib.load("model/digit_recognizer")

app = Flask(__name__)

def preprocess_image(pixels):

    pixels = np.array(pixels, dtype=np.uint8).reshape((400, 410))

    im_gray = cv2.GaussianBlur(pixels, (15, 15), 0)
    ret, im_th = cv2.threshold(im_gray, 100, 255, cv2.THRESH_BINARY)
    roi = cv2.resize(im_th, (28, 28), interpolation=cv2.INTER_AREA)
    rows, cols = roi.shape
    X = []

    for i in range(rows):
        for j in range(cols):
            k = roi[i, j]
            if k > 100:
                k = 1
            else:
                k = 0
            X.append(k)
    
    return np.array(X).reshape(1, -1)

@app.route('/hello', methods=['GET'])
def hello():
    return jsonify({'answer': 'HELLO!'})

@app.route('/predict', methods=['POST'])
def predict_digit():
    data = request.json
    pixels = data['pixels']
    X = preprocess_image(pixels)
    predictions = model.predict(X)
    return jsonify({'prediction': predictions[0]})

if __name__ == '__main__':
    app.run(port=5000, debug=True)
