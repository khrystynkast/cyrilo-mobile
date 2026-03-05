abstract class DrawingEvent {}

class CheckUserInput extends DrawingEvent {
  final String imgBuffer; // Изменено на String для хранения base64 изображения
  final String letter;

  CheckUserInput(this.imgBuffer, this.letter);
}

class ClearUserInput extends DrawingEvent {}
