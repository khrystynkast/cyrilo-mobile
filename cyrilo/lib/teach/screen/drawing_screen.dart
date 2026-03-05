import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:Cyrilo/teach/bloc/drawing_bloc.dart';
import 'package:Cyrilo/teach/event/drawing_event.dart';
import 'package:Cyrilo/teach/state/drawing_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:signature/signature.dart';


class DrawingScreen extends StatelessWidget {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 10,
    strokeCap: StrokeCap.round,
    strokeJoin: StrokeJoin.round,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final Logger logger = Logger();
  final String letter;
  final String readableLetter;

  DrawingScreen({super.key, required this.letter, required this.readableLetter});

  Future<void> _onDoneClick(BuildContext context) async {
    // Получаем пользовательский ввод
    final image = await _controller.toPngBytes(width: 410, height: 400);

    if (image != null) {
      logger.i("User finished drawing the letter $readableLetter [$letter]");

      // Кодирование изображения в base64
      final base64Image = base64Encode(image);

      context.read<DrawingBloc>().add(CheckUserInput(base64Image, letter));
    }

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Narysuj literę: $readableLetter [$letter]'),
      ),
      backgroundColor: const Color(0xFFFFE395),
      body: Center(
        child: BlocProvider(
          create: (_) => DrawingBloc(),
          child: BlocBuilder<DrawingBloc, DrawingState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 100),
                  Container(
                    width: 410,
                    height: 400,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Signature(
                      controller: _controller,
                      width: 410,
                      height: 400,
                      backgroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 60),
                  ElevatedButton(
                    onPressed: () {
                      _onDoneClick(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFE395),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                        side: const BorderSide(color: Colors.white, width: 10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Gotowe',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 45,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
