enum SnakeLadderPlayer { playerOne, playerTwo }

enum SnakeLadderStatus { inProgress, playerOneWon, playerTwoWon }

class SnakeLadderScore {
  const SnakeLadderScore({
    required this.playerOneWins,
    required this.playerTwoWins,
  });

  final int playerOneWins;
  final int playerTwoWins;
}

class SnakeLadderTurn {
  const SnakeLadderTurn({
    required this.roll,
    required this.player,
    required this.startPosition,
    required this.endPosition,
    required this.usedSnake,
    required this.usedLadder,
    required this.reachedGoal,
  });

  final int roll;
  final SnakeLadderPlayer player;
  final int startPosition;
  final int endPosition;
  final bool usedSnake;
  final bool usedLadder;
  final bool reachedGoal;
  bool get overshotGoal => startPosition + roll > 100;
}

class SnakeLadderGame {
  static const ladders = <int, int>{
    4: 14,
    9: 31,
    20: 38,
    28: 84,
    40: 59,
    51: 67,
    63: 81,
    71: 91,
  };
  static const snakes = <int, int>{
    17: 7,
    54: 34,
    62: 19,
    64: 60,
    87: 36,
    93: 73,
    95: 75,
    99: 78,
  };

  int _playerOnePosition = 0;
  int _playerTwoPosition = 0;
  SnakeLadderPlayer _currentPlayer = SnakeLadderPlayer.playerOne;
  SnakeLadderStatus _status = SnakeLadderStatus.inProgress;
  int _playerOneWins = 0;
  int _playerTwoWins = 0;

  int get playerOnePosition => _playerOnePosition;
  int get playerTwoPosition => _playerTwoPosition;
  SnakeLadderPlayer get currentPlayer => _currentPlayer;
  SnakeLadderStatus get status => _status;
  SnakeLadderScore get score => SnakeLadderScore(
    playerOneWins: _playerOneWins,
    playerTwoWins: _playerTwoWins,
  );

  SnakeLadderTurn? roll(int diceValue) {
    if (diceValue < 1 ||
        diceValue > 6 ||
        _status != SnakeLadderStatus.inProgress)
      return null;

    final player = _currentPlayer;
    final start = _positionFor(player);
    final attemptedPosition = start + diceValue;
    var end = start;
    var usedSnake = false;
    var usedLadder = false;

    if (attemptedPosition <= 100) {
      end = attemptedPosition;
      if (ladders.containsKey(end)) {
        end = ladders[end]!;
        usedLadder = true;
      } else if (snakes.containsKey(end)) {
        end = snakes[end]!;
        usedSnake = true;
      }
      _setPosition(player, end);
    }

    final reachedGoal = end == 100;
    if (reachedGoal) {
      _status = player == SnakeLadderPlayer.playerOne
          ? SnakeLadderStatus.playerOneWon
          : SnakeLadderStatus.playerTwoWon;
      if (player == SnakeLadderPlayer.playerOne) {
        _playerOneWins++;
      } else {
        _playerTwoWins++;
      }
    } else {
      _currentPlayer = _otherPlayer(player);
    }

    return SnakeLadderTurn(
      roll: diceValue,
      player: player,
      startPosition: start,
      endPosition: end,
      usedSnake: usedSnake,
      usedLadder: usedLadder,
      reachedGoal: reachedGoal,
    );
  }

  void restart() {
    _playerOnePosition = 0;
    _playerTwoPosition = 0;
    _currentPlayer = SnakeLadderPlayer.playerOne;
    _status = SnakeLadderStatus.inProgress;
  }

  void resetScores() {
    _playerOneWins = 0;
    _playerTwoWins = 0;
  }

  int _positionFor(SnakeLadderPlayer player) =>
      player == SnakeLadderPlayer.playerOne
      ? _playerOnePosition
      : _playerTwoPosition;
  void _setPosition(SnakeLadderPlayer player, int position) {
    if (player == SnakeLadderPlayer.playerOne)
      _playerOnePosition = position;
    else
      _playerTwoPosition = position;
  }

  SnakeLadderPlayer _otherPlayer(SnakeLadderPlayer player) =>
      player == SnakeLadderPlayer.playerOne
      ? SnakeLadderPlayer.playerTwo
      : SnakeLadderPlayer.playerOne;
}
