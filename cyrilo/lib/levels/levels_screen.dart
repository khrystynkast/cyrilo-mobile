import 'package:flutter/material.dart';
import 'level1/level1_screen.dart';
import 'level2/level2_screen.dart';
import 'level3/level3_screen.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFCBE6FF),
      appBar: AppBar(
        title: const Text('Poziomy'),
      ),
      body: Stack(
        children: [
          // Хмаринки
          Positioned(
            top: 500,
            left: 60,
            child: Transform.rotate(
              angle: 180 * 3.1415927 / 180, // Переведення градусів в радіани
              child: Image.asset(
                'assets/images/zz3.png', // Хмаринка 4
                width: 300,
                height: 300,
              ),
            ),
          ),
          Positioned(
            top: 430,
            right: -180,
            child: Image.asset(
              'assets/images/zz2.png', // Хмаринка 2
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 30,
            left: 50,
            child: Image.asset(
              'assets/images/zz1.png', // Хмаринка 3
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: 230,
            left: -60,
            child: Transform.rotate(
              angle: 0 * 3.1415927 / 180, // Переведення градусів в радіани
              child: Image.asset(
                'assets/images/zz5.png', // Хмаринка 4
                width: 300,
                height: 300,
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            right: -150,
            child: Image.asset(
              'assets/images/zz4.png', // Хмаринка 5
              width: 300,
              height: 300,
            ),
          ),


          // Кнопки рівнів
          Positioned(
            left: 95,
            bottom: 125,
            child: RoundedButton(
              text: '1',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Level1Screen()),
                );
              },
            ),
          ),
          Positioned(
            left: 245,
            bottom: 325,
            child: RoundedButton(
              text: '2',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Level2Screen()),
                );
              },
            ),
          ),
          Positioned(
            left: 100,
            bottom: 525,
            child: RoundedButton(
              text: '3',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Level3Screen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class RoundedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const RoundedButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        backgroundColor: Colors.orange,
        padding: const EdgeInsets.all(60),
        side: const BorderSide(width: 10, color: Colors.white),
        elevation: 0,
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 45,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
