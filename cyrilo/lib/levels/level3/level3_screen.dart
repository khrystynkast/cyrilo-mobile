import 'package:flutter/material.dart';
import 'package:Cyrilo/drawing/LinePainter.dart';
import 'package:Cyrilo/levels/level3/Level3Bloc.dart';
import 'package:Cyrilo/levels/level3/Level3Event.dart';
import 'package:Cyrilo/levels/level3/Level3State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:signature/signature.dart';

class Level3Screen extends StatelessWidget {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 10,
    strokeCap: StrokeCap.round,
    strokeJoin: StrokeJoin.round,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final Logger logger = Logger();

  Level3Screen({super.key});

  void _onDoneClick(BuildContext context) async {
    // Получаем пользовательский ввод
    final points = _controller.points;
    final image = await _controller.toPngBytes();

    if (points.isNotEmpty) {
      logger.i("User finished drawing with ${points.length} points");

      context.read<Level3Bloc>().add(CheckUserInput(image));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Poziom 3'),
      ),
      backgroundColor: const Color(0xFFCBE6FF),
      body: Stack(
        children: [
          // Хмари
          Positioned(
            top: -120,
            left: -40,
            child: Image.asset(
              'assets/images/zz3.png', // Хмара 1
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: -10,
            right: -60,
            child: Transform.rotate(
              angle: 180 * 3.1415927 / 180, // Переведення градусів в радіани
              child: Image.asset(
                'assets/images/zz5.png', // Хмара 2
                width: 300,
                height: 300,
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: -70,
            child: Image.asset(
              'assets/images/zz5.png', // Хмара 3
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: 100,
            left: -120,
            child: Transform.rotate(
              angle: 180 * 3.1415927 / 180, // Переведення градусів в радіани
              child: Image.asset(
                'assets/images/zz3.png', // Хмара 4
                width: 300,
                height: 300,
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            right: -160,
            child: Image.asset(
              'assets/images/zz1.png', // Хмара 5
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: -160,
            left: 80,
            child: Image.asset(
              'assets/images/zz2.png', // Хмара 6
              width: 300,
              height: 300,
            ),
          ),
          // Основний вміст
          Center(
            child: BlocProvider(
              create: (_) => Level3Bloc(),
              child: _buildBloc(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBloc() {
    return BlocBuilder<Level3Bloc, Level3State>(
      builder: (context, state) {
        return _buildBody(context, state);
      },
    );
  }

  Widget _buildBody(BuildContext context, Level3State state) {
    if (state is Loading) {
      return _buildLoadingState();
    } else if (state is CheckSuccessful) {
      return _buildSuccessfulState();
    } else if (state is CheckFailed) {
      return _buildErrorState();
    } else if (state is Init) {
      return _buildInitState(context, state.correctLetter); // Pass the correctLetter here
    } else {
      return const Text("Unknown state");
    }
  }

  Widget _buildInitState(BuildContext context, String correctLetter) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 80),
        Align(
          alignment: Alignment.center,
          child: Text(
            correctLetter, // Display the random letter here
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 55,
                color: Color(0xFFFE9F48)),
          ),
        ),
        const SizedBox(height: 90),
        Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(60), // Adjusted the corner radius here
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(60), // Ensure the Signature widget also has rounded corners
            child: Signature(
              controller: _controller,
              width: 410,
              height: 400,
              backgroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 60),
        CustomPaint(
          size: const Size(350, 2),
          painter: LinePainter(),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            _onDoneClick(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFCBE6FF),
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
  }

  Widget _buildLoadingState() {
    return const CircularProgressIndicator();
  }

  Widget _buildErrorState() {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFA726), // Background color
          borderRadius: BorderRadius.circular(40),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
        child: const Text(
          "Błędne",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 55,
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessfulState() {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFA726), // Background color
          borderRadius: BorderRadius.circular(40),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
        child: const Text(
          "Super",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 55,
          ),
        ),
      ),
    );
  }
}
