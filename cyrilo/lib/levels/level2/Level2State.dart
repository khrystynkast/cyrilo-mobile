abstract class Level2State {}

class Init extends Level2State {
  final String imageUrl;
  final String correctLetter;

  Init(this.imageUrl, this.correctLetter);
}

class Loading extends Level2State {}

class CheckFailed extends Level2State {}

class CheckSuccessful extends Level2State {}
