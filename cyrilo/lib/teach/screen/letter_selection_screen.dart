import 'package:flutter/material.dart';
import 'drawing_screen.dart';

class LetterSelectionScreen extends StatelessWidget {
  final List<String> letters = [
    'a',
    'b',
    'c',
    'ch',
    'cz',
    'd',
    'e',
    'f',
    'g',
    'h',
    'i',
    'j',
    'ja',
    'je',
    'ji',
    'ju',
    'k',
    'l',
    'm',
    'n',
    'o',
    'p',
    'r',
    's',
    'sz',
    'szcz',
    't',
    'u',
    'w',
    'y',
    'z',
    'zz'
  ];

  final Map<String, String> translitToUkrainian = {
    'a': 'а',
    'b': 'б',
    'c': 'ц',
    'ch': 'х',
    'cz': 'ч',
    'd': 'д',
    'e': 'е',
    'f': 'ф',
    'g': 'ґ',
    'h': 'г',
    'i': 'і',
    'j': 'й',
    'ja': 'я',
    'je': 'є',
    'ji': 'ї',
    'ju': 'ю',
    'k': 'к',
    'l': 'л',
    'm': 'м',
    'n': 'н',
    'o': 'о',
    'p': 'п',
    'r': 'р',
    's': 'с',
    'sz': 'ш',
    'szcz': 'щ',
    't': 'т',
    'u': 'у',
    'w': 'в',
    'y': 'и',
    'z': 'з',
    'zz': 'ж'
  };

  LetterSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wybierz literę'),
      ),
      backgroundColor: const Color(0xFFCBE6FF),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2,
        ),
        itemCount: letters.length,
        itemBuilder: (context, index) {
          final letter = letters[index];
          final readableLetter = translitToUkrainian[letters[index]]!;
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DrawingScreen(
                    letter: letter,
                    readableLetter: readableLetter,
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE395),
                border: Border.all(
                  color: Colors.white, // Border color
                  width: 6, // Border width
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "$readableLetter [$letter]",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // Ensuring the text is readable on the orange background
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
