import 'package:flutter/material.dart';
import 'package:Cyrilo/drawing/LinePainter.dart';
import 'package:Cyrilo/levels/level2/Level2Bloc.dart';
import 'package:Cyrilo/levels/level2/Level2Event.dart';
import 'package:Cyrilo/levels/level2/Level2State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:signature/signature.dart';

class Level2Screen extends StatelessWidget {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 10,
    strokeCap: StrokeCap.round,
    strokeJoin: StrokeJoin.round,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final Logger logger = Logger();

  Level2Screen({super.key});

  void _onDoneClick(BuildContext context) async {
    final points = _controller.points;
    final image = await _controller.toPngBytes();

    if (points.isNotEmpty) {
      logger.i("User finished drawing with ${points.length} points");
      context.read<Level2Bloc>().add(CheckUserInput(image));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Poziom 2'),
      ),
      backgroundColor: const Color(0xFFCBE6FF),
      body: Stack(
        children: [
          // Clouds
          Positioned(
            top: -30,
            left: 180,
            child: Image.asset(
              'assets/images/zz1.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 420,
            right: -180,
            child: Image.asset(
              'assets/images/zz4.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 90,
            left: -50,
            child: Image.asset(
              'assets/images/zz2.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: 20,
            right: 200,
            child: Image.asset(
              'assets/images/zz3.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: -140,
            left: 180,
            child: Image.asset(
              'assets/images/zz4.png',
              width: 300,
              height: 300,
            ),
          ),
          // Adding the image based on the correctLetter
          Center(
            child: BlocProvider(
              create: (_) => Level2Bloc(),
              child: _buildBloc(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBloc() {
    return BlocBuilder<Level2Bloc, Level2State>(
      builder: (context, state) {
        return _buildBody(context, state);
      },
    );
  }

  Widget _buildBody(BuildContext context, Level2State state) {
    if (state is Loading) {
      return _buildLoadingState();
    } else if (state is CheckSuccessful) {
      return _buildSuccessfulState();
    } else if (state is CheckFailed) {
      return _buildErrorState();
    } else if (state is Init) {
      return _buildInitState(context, state.correctLetter);
    } else {
      return const Text("Unknown state");
    }
  }

  Widget _buildInitState(BuildContext context, String correctLetter) {
    // Map letters to their corresponding image file names
    final Map<String, String> imageMap = {
      'a': 'a.png',
      'b': 'b.png',
      'c': 'c.png',
      'ch': 'ch.png',
      'cz': 'cz.png',
      'd': 'd.png',
      'e': 'e.png',
      'f': 'f.png',
      'g': 'g.png',
      'h': 'h.png',
      'i': 'i.png',
      'j': 'j.png',
      'ja': 'ja.png',
      'je': 'je.png',
      'ji': 'ji.png',
      'ju': 'ju.png',
      'k': 'k.png',
      'l': 'l.png',
      'm': 'm.png',
      'n': 'n.png',
      'o': 'o.png',
      'p': 'p.png',
      'r': 'r.png',
      's': 's.png',
      'sz': 'sz.png',
      'szcz': 'szcz.png',
      't': 't.png',
      'u': 'u.png',
      'w': 'w.png',
      'y': 'y.png',
      'z': 'z.png',
      'zz': 'zz.png',
    };

    // Get the image file name based on correctLetter
    final imageFileName = imageMap[correctLetter] ?? 'a.png';

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 80),
        Align(
          alignment: Alignment.center,
          child: Text(
            correctLetter,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 55,
              color: Color(0xFFFE9F48),
            ),
          ),
        ),
        const SizedBox(height: 90),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(60),
              ),
            ),
            // Adding the image above the white square
            Positioned(
              top: 0,
              child: Image.asset(
                'assets/litera/$imageFileName',
                width: 280,
                height: 280,
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: Signature(
                controller: _controller,
                width: 280,
                height: 280,
                backgroundColor: Colors.transparent,
              ),
            ),
          ],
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
          color: const Color(0xFFFFA726),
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
          color: const Color(0xFFFFA726),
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
