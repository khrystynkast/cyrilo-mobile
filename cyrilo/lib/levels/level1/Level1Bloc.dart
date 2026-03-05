import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:Cyrilo/levels/level1/Level1Event.dart';
import 'package:Cyrilo/levels/level1/Level1State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:opencv_dart/opencv_dart.dart' as cv;

class Level1Bloc extends Bloc<Level1Event, Level1State> {
  static final List<String> letters = [
    'a', 'b', 'c', 'ch', 'cz','d', 'e', 'f', 'g', 'h', 'i', 'j', 'ja', 'je', 'ji', 'ju',
    'k', 'l', 'm', 'n', 'o', 'p', 'r', 's', 'sz', 'szcz', 't', 'u', 'w', 'y', 'z', 'zz'
  ];

  final String correctLetter;
  final Logger logger = Logger();

  // Initialize correctLetter with a random letter from the list
  Level1Bloc()
      : correctLetter = letters[Random().nextInt(letters.length)],
        super(Init('', '')) { // Start with an empty Init state
    // Emit the Init state with the correct letter once the bloc is constructed
    emit(Init('url..', correctLetter)); // Pass both parameters

    on<CheckUserInput>((event, emit) async {
      await _processUserInput(event, emit);
    });
  }

  Future<void> _processUserInput(CheckUserInput event, Emitter<Level1State> emit) async {
    logger.i("Starting recognition");
    emit(Loading());

    try {
      final processedPixels = _processImage(event.imgBuffer!);

      logger.i("body:${jsonEncode(<String, dynamic>{
        'pixels': processedPixels,
      })}");

      // Отправка данных на сервер
      final response = await http.post(
        Uri.parse('http://10.0.2.2:5000/predict'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, dynamic>{
          'pixels': processedPixels,
        }),
      );

      logger.d("Server response: ${response.statusCode}");
      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        final userInput = result['prediction'];
        logger.i("Prediction from server: $userInput");
        final isCorrect = userInput == correctLetter;
        logger.i("Prediction is correct: $isCorrect");

        if (isCorrect) {
          emit(CheckSuccessful());
        } else {
          emit(CheckFailed());
        }
      } else {
        logger.e("Failed to get a valid response from server");
        emit(CheckFailed());
      }
    } catch (error) {
      logger.e("Error occurred during recognition: $error");
      emit(CheckFailed());
    }
  }

  List<int> _processImage(Uint8List data) {
    final mat = cv.imdecode(data, cv.IMREAD_GRAYSCALE);
    final resized = cv.resize(mat, (410, 400));

    // Инвертируем изображение, чтобы получить белую букву на черном фоне
    final inverted = cv.bitwiseNOT(resized);

    final list = inverted.toList();
    final processedImg = list.expand((i) => i).toList().map((e) => e.toInt()).toList();
    return processedImg;
  }
}
