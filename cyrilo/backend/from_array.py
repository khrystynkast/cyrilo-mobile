import json
import cv2
import numpy as np

# Путь к файлу с массивом пикселей
input_file = 'test-input/test.json'
# Путь для сохранения выходного изображения
output_image_file = 'output_image.png'

# Чтение массива пикселей из файла
with open(input_file, 'r') as f:
    pixel_data = json.load(f)

# Преобразование списка в numpy массив
pixels = np.array(pixel_data, dtype=np.uint8)

# Убедитесь, что размер соответствует ожидаемому (например, 410x400)
height, width = 400, 410
if pixels.size != height * width:
    raise ValueError(f"Размер массива пикселей ({pixels.size}) не соответствует ожидаемому размеру ({height*width}).")

# Изменение формы массива
pixels = pixels.reshape((height, width))

# Сохранение изображения
cv2.imwrite(output_image_file, pixels)

print(f"Изображение сохранено как {output_image_file}")
