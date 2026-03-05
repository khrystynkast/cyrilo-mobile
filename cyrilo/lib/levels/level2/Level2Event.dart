import 'dart:typed_data';

abstract class Level2Event {}

class CheckUserInput extends Level2Event {

  final Uint8List? imgBuffer;
  CheckUserInput(this.imgBuffer);

}

class ClearUserInput extends Level2Event {}
