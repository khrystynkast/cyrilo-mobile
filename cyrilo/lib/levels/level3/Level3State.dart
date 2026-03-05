abstract class Level3State {}

class Init extends Level3State {
  final String imageUrl;
  final String correctLetter;

  Init(this.imageUrl, this.correctLetter);
}

class Loading extends Level3State {}

class CheckFailed extends Level3State {}

class CheckSuccessful extends Level3State {}
