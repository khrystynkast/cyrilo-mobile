import 'dart:convert';
import 'package:Cyrilo/teach/event/drawing_event.dart';
import 'package:Cyrilo/teach/state/drawing_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class DrawingBloc extends Bloc<DrawingEvent, DrawingState> {
  final Logger logger = Logger();

  DrawingBloc() : super(Init()) {
    on<CheckUserInput>((event, emit) async {
      await _processUserInput(event, emit);
    });
  }

  Future<void> _processUserInput(CheckUserInput event, Emitter<DrawingState> emit) async {
    logger.i("Starting recognition");
    emit(Loading());

    try {
      logger.i("body:${jsonEncode(<String, dynamic>{
        'letter': event.letter,
        'image': event.imgBuffer,
      })}");

      // Отправка данных на сервер
      final response = await http.post(
        // wyrzuczic URL do pliku properties
        Uri.parse('http://10.0.2.2:5000/upload'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, dynamic>{
          'letter': event.letter,
          'image': event.imgBuffer,
        }),
      );

      logger.d("Server response: ${response.statusCode}");
      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        logger.i("Server response: ${result['message']}");
        emit(CheckSuccessful());
      } else {
        logger.e("Failed to upload image to server");
        emit(CheckFailed());
      }
    } catch (error) {
      logger.e("Error occurred during recognition: $error");
      emit(CheckFailed());
    }
  }
}
