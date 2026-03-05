import 'package:flutter/material.dart';
import 'package:Cyrilo/drawing/LinePainter.dart';
import 'package:Cyrilo/levels/level1/Level1Bloc.dart';
import 'package:Cyrilo/levels/level1/Level1Event.dart';
import 'package:Cyrilo/levels/level1/Level1State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:signature/signature.dart';

class Level1Screen extends StatelessWidget {
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 10,
    strokeCap: StrokeCap.round,
    strokeJoin: StrokeJoin.round,
    penColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  final Logger logger = Logger();

  Level1Screen({super.key});

  void _onDoneClick(BuildContext context) async {
    final points = _controller.points;
    final image = await _controller.toPngBytes();

    if (points.isNotEmpty) {
      logger.i("User finished drawing with ${points.length} points");
      context.read<Level1Bloc>().add(CheckUserInput(image));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Poziom 1'),
      ),
      backgroundColor: const Color(0xFFCBE6FF),
      body: Stack(
        children: [
          Positioned(
            top: -80,
            left: 190,
            child: Image.asset(
              'assets/images/zz3.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 30,
            left: -80,
            child: Transform.rotate(
              angle: 180 * 3.1415927 / 180,
              child: Image.asset(
                'assets/images/zz5.png',
                width: 300,
                height: 300,
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            right: -150,
            child: Image.asset(
              'assets/images/zz1.png',
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: -80,
            left: 10,
            child: Image.asset(
              'assets/images/zz2.png',
              width: 300,
              height: 300,
            ),
          ),
          Center(
            child: BlocProvider(
              create: (_) => Level1Bloc(),
              child: _buildBloc(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBloc() {
    return BlocBuilder<Level1Bloc, Level1State>(
      builder: (context, state) {
        return _buildBody(context, state);
      },
    );
  }

  Widget _buildBody(BuildContext context, Level1State state) {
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
    final Map<String, String> imageMap = {
      'a': 'a.gif',
      'b': 'b.gif',
      'c': 'c.gif',
      'ch': 'ch.gif',
      'cz': 'cz.gif',
      'd': 'd.gif',
      'e': 'e.gif',
      'f': 'f.gif',
      'g': 'g.gif',
      'h': 'h.gif',
      'i': 'i.gif',
      'j': 'j.gif',
      'ja': 'ja.gif',
      'je': 'je.gif',
      'ji': 'ji.gif',
      'ju': 'ju.gif',
      'k': 'k.gif',
      'l': 'l.gif',
      'm': 'm.gif',
      'n': 'n.gif',
      'o': 'o.gif',
      'p': 'p.gif',
      'r': 'r.gif',
      's': 's.gif',
      'sz': 'sz.gif',
      'szcz': 'szcz.gif',
      't': 't.gif',
      'u': 'u.gif',
      'w': 'w.gif',
      'y': 'y.gif',
      'z': 'z.gif',
      'zz': 'zz.gif',
    };

    final imageFileName = imageMap[correctLetter] ?? 'a.gif';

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
            Positioned(
              top: 0,
              child: Image.asset(
                'assets/giff/$imageFileName',
                width: 250,
                height: 250,
                color: Colors.white.withOpacity(0.2),
                colorBlendMode: BlendMode.modulate,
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
