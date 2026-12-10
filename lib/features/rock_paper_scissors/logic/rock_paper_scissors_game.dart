import 'dart:math';

enum RpsMove { rock, paper, scissors }

enum RoundResult { playerWon, computerWon, draw }

class RpsScore {
  const RpsScore({
    required this.playerWins,
    required this.computerWins,
    required this.draws,
  });

  final int playerWins;
  final int computerWins;
  final int draws;
}

class RockPaperScissorsGame {
  RpsMove? _playerMove;
  RpsMove? _computerMove;
  RoundResult? _result;
  int _playerWins = 0;
  int _computerWins = 0;
  int _draws = 0;

  RpsMove? get playerMove => _playerMove;
  RpsMove? get computerMove => _computerMove;
  RoundResult? get result => _result;
  RpsScore get score => RpsScore(
    playerWins: _playerWins,
    computerWins: _computerWins,
    draws: _draws,
  );

  void play(RpsMove playerMove, Random random) {
    _playerMove = playerMove;
    _computerMove = RpsMove.values[random.nextInt(RpsMove.values.length)];
    _result = _determineResult(_playerMove!, _computerMove!);
    _recordResult(_result!);
  }

  void clearRound() {
    _playerMove = null;
    _computerMove = null;
    _result = null;
  }

  void resetScores() {
    _playerWins = 0;
    _computerWins = 0;
    _draws = 0;
  }

  RoundResult _determineResult(RpsMove playerMove, RpsMove computerMove) {
    if (playerMove == computerMove) return RoundResult.draw;
    final playerWon = (playerMove == RpsMove.rock && computerMove == RpsMove.scissors) ||
        (playerMove == RpsMove.paper && computerMove == RpsMove.rock) ||
        (playerMove == RpsMove.scissors && computerMove == RpsMove.paper);
    return playerWon ? RoundResult.playerWon : RoundResult.computerWon;
  }

  void _recordResult(RoundResult result) {
    switch (result) {
      case RoundResult.playerWon:
        _playerWins++;
        break;
      case RoundResult.computerWon:
        _computerWins++;
        break;
      case RoundResult.draw:
        _draws++;
        break;
    }
  }
}
