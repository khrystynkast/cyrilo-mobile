# Cyrilo — Image Recognition System (Flutter + Python)

## General Information

**Cyrilo** is a mobile image-recognition system developed as part of an engineering thesis.  
The project demonstrates how a mobile application can communicate with a machine-learning backend to process images and return predictions in real time.

The system consists of two main components:

- **Flutter Application** – responsible for the user interface, camera access, image capture/upload, and communication with the backend API.
- **Python Backend** – responsible for image preprocessing, running the machine-learning model, and returning prediction results.

---

# System Architecture

The system follows a client–server architecture.

```
Flutter App
   ↓
HTTP Request (POST /predict)
   ↓
Python Backend (Flask)
   ↓
Image Preprocessing
   ↓
ML Model Inference
   ↓
JSON Response
```

The mobile application sends an image to the backend server.  
The server preprocesses the image, passes it to the trained ML model, and returns the prediction in JSON format.

---

# Project Structure

```
cyrilo/
│
├── lib/                     # Flutter UI and application logic
├── assets/                  # images and application resources
├── android/ ios/ web/       # platform-specific Flutter files
│
└── backend/
    ├── server.py            # main API server
    ├── image_recognition.py # machine learning model logic
    ├── image_prep.py        # image preprocessing utilities
    ├── model/               # trained model files
    ├── captured_images/     # stored input images
    ├── dataset.csv          # dataset (optional)
    └── requirements.txt     # Python dependencies
```

---

# Setup Instructions

## 1. Flutter Application

Clone the repository and install dependencies:

```bash
git clone https://github.com/your-repository/cyrilo.git
cd cyrilo
flutter pub get
flutter run
```

The application can be run on:

- Android device or emulator
- iOS simulator
- physical mobile device

---

## 2. Python Backend

Navigate to the backend directory and create a virtual environment.

```bash
cd backend
python3 -m venv newenv
source newenv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Start the server:

```bash
python server.py
```

The backend server will start at:

```
http://127.0.0.1:5000
```

---

# API Usage

## Endpoint

```
POST /predict
```

The endpoint accepts an image file and returns a prediction.

### Request Format

Content type:

```
multipart/form-data
```

Field:

```
file: <image>
```

---

## Example curl Request

```bash
curl -X POST http://127.0.0.1:5000/predict \
  -F "file=@test-input/example.jpg"
```

---

## Example Response

```json
{
  "status": "ok",
  "prediction": "class_name",
  "confidence": 0.92
}
```

---

# Testing

## Backend Tests

Run backend tests using:

```bash
cd backend
pytest
```

Tests may include:

- image preprocessing functions
- machine-learning inference
- API response validation

---

## Flutter Tests

Run Flutter tests using:

```bash
flutter test
```

---

# Technologies Used

### Frontend
- Flutter
- Dart

### Backend
- Python
- Flask
- OpenCV
- Machine Learning Model

---

# Author

**Khrystyna**

This project was created as part of an engineering thesis focused on:

- mobile image recognition
- machine learning integration
- mobile–backend communication
- real-time prediction systems

---

# Future Improvements

Possible future improvements include:

- improving model accuracy
- adding more training data
- cloud deployment
- real-time camera recognition
- better UI feedback for predictions

---

# License

This project was created for educational and research purposes.