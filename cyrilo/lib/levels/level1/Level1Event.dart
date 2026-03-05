import 'dart:typed_data';

abstract class Level1Event {}

class CheckUserInput extends Level1Event {

  final Uint8List? imgBuffer;
  CheckUserInput(this.imgBuffer);

}

class ClearUserInput extends Level1Event {}
