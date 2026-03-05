import 'package:flutter/material.dart';
import 'package:Cyrilo/teach/screen/letter_selection_screen.dart';
import 'levels/levels_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFCBE6FF), // Блакитний фон
      body: Stack(
        children: [
          // Хмаринки
          Positioned(
            top: -10,
            left: 120,
            child: Image.asset(
              'assets/images/zz3.png', // Хмаринка 1
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 140,
            right: -150,
            child: Image.asset(
              'assets/images/zz4.png', // Хмаринка 2
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            top: 90,
            left: -30,
            child: Image.asset(
              'assets/images/zz5.png', // Хмаринка 3
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: 270,
            left: -130,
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
            bottom: 50,
            right: -70,
            child: Image.asset(
              'assets/images/zz1.png', // Хмаринка 5
              width: 300,
              height: 300,
            ),
          ),
          Positioned(
            bottom: -80,
            left: 10,
            child: Image.asset(
              'assets/images/zz2.png', // Хмаринка 6
              width: 300,
              height: 300,
            ),
          ),
          // Центрування кнопок
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LevelsScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50), // Rounded corners
                    ),
                    backgroundColor: const Color(0xFFFE9F48),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 55, // Increase horizontal padding
                      vertical: 35,   // Adjust vertical padding
                    ),
                    side: const BorderSide(width: 10, color: Colors.white),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Grać',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LetterSelectionScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50), // Rounded corners
                    ),
                    backgroundColor: const Color(0xFFFFE395),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40, // Smaller horizontal padding
                      vertical: 15,   // Smaller vertical padding
                    ),
                    side: const BorderSide(width: 10, color: Colors.white),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Ucz się',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
