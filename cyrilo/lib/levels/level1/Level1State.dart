abstract class Level1State {}

class Init extends Level1State {
  final String imageUrl;
  final String correctLetter;

  Init(this.imageUrl, this.correctLetter);
}

class Loading extends Level1State {}

class CheckFailed extends Level1State {}

class CheckSuccessful extends Level1State {}
