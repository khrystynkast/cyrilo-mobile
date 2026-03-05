import cv2
import numpy as np
import json
import os

# Загружаем изображение
image_path = 'img/img4.png'  # Убедитесь, что изображение находится в этой же папке или укажите полный путь
image = cv2.imread(image_path, cv2.IMREAD_GRAYSCALE)
resized_image = cv2.resize(image, (410, 400))

# Преобразуем изображение в массив пикселей
pixels = resized_image.flatten().tolist()

# Генерируем содержимое HTTP запроса
http_request_content = f"""
POST http://127.0.0.1:5000/predict
Content-Type: application/json

{{
  "pixels": {json.dumps(pixels)}
}}
"""

# Убедитесь, что папка api-test существует
os.makedirs('api-test', exist_ok=True)

# Записываем HTTP запрос в файл
with open('api-test/test_post.http', 'w') as f:
    f.write(http_request_content)

print("HTTP запрос успешно сгенерирован и записан в api-test/test_post.http")
