import 'dart:typed_data';

abstract class Level3Event {}

class CheckUserInput extends Level3Event {

  final Uint8List? imgBuffer;
  CheckUserInput(this.imgBuffer);

}

class ClearUserInput extends Level3Event {}
