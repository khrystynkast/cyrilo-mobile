from flask import Flask, request, jsonify
import os
import base64
from datetime import datetime
import cv2
import numpy as np

app = Flask(__name__)

# Список папок для каждой буквы
letters = ['a', 'b', 'c', 'ch', 'cz', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'ja', 'je', 'ji', 'ju', 'k', 'l', 'm', 'n', 'o', 'p', 'r', 's', 'sz', 'szcz', 't', 'u', 'w', 'y', 'z', 'zz']

# Создаем папки, если их нет
base_dir = 'captured_images'
if not os.path.exists(base_dir):
    os.makedirs(base_dir)

for letter in letters:
    letter_dir = os.path.join(base_dir, letter)
    if not os.path.exists(letter_dir):
        os.makedirs(letter_dir)

def get_next_filename(letter):
    letter_dir = os.path.join(base_dir, letter)
    files = os.listdir(letter_dir)
    numbers = [int(f.split('.')[0]) for f in files if f.split('.')[0].isnumeric()]
    next_number = max(numbers, default=99) + 1
    return f"{next_number}.png"

@app.route('/upload', methods=['POST'])
def upload_image():
    data = request.json
    letter = data['letter']
    img_data = data['image'].encode('utf-8')  # Ensure image data is in bytes
    img_data = base64.b64decode(img_data)

    # Конвертация изображения из байтов в numpy массив
    nparr = np.frombuffer(img_data, np.uint8)
    img_np = cv2.imdecode(nparr, cv2.IMREAD_GRAYSCALE)

    # Инвертирование изображения
    inverted_img = cv2.bitwise_not(img_np)

    # Создание черного фона
    height, width = 400, 410
    background = np.zeros((height, width), dtype=np.uint8)

    # Нахождение ограничивающего прямоугольника буквы
    coords = cv2.findNonZero(inverted_img)
    x, y, w, h = cv2.boundingRect(coords)

    # Масштабирование буквы до максимального размера, который вписывается в новый фон
    scale = min(height / h, width / w)
    resized_letter = cv2.resize(inverted_img[y:y+h, x:x+w], None, fx=scale, fy=scale, interpolation=cv2.INTER_AREA)

    # Координаты для вставки буквы в центр фона
    center_x = (width - resized_letter.shape[1]) // 2
    center_y = (height - resized_letter.shape[0]) // 2

    # Вставка буквы в фон
    background[center_y:center_y+resized_letter.shape[0], center_x:center_x+resized_letter.shape[1]] = resized_letter

    # Сохранение изображения
    filename = get_next_filename(letter)
    file_path = os.path.join(base_dir, letter, filename)
    cv2.imwrite(file_path, background)

    return jsonify({'status': 'success', 'message': f"Image saved in folder {letter} as {filename}."})

if __name__ == '__main__':
    app.run(port=5000, debug=True)
