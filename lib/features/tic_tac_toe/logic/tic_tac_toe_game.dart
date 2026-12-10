import 'dart:math';

enum Player { x, o }

enum GameStatus { inProgress, draw, xWon, oWon }

enum GameMode { localTwoPlayer, vsComputer }

enum ComputerDifficulty { easy, medium, hard }

class TicTacToeScore {
  const TicTacToeScore({required this.xWins, required this.oWins, required this.draws});

  final int xWins;
  final int oWins;
  final int draws;
}

class TicTacToeGame {
  TicTacToeGame({
    required this.mode,
    this.difficulty = ComputerDifficulty.medium,
  }) : _board = List<Player?>.filled(9, null);

  final GameMode mode;
  final ComputerDifficulty difficulty;
  final List<Player?> _board;
  Player _currentPlayer = Player.x;
  GameStatus _status = GameStatus.inProgress;
  int _xWins = 0;
  int _oWins = 0;
  int _draws = 0;

  List<Player?> get board => List.unmodifiable(_board);
  Player get currentPlayer => _currentPlayer;
  GameStatus get status => _status;
  TicTacToeScore get score => TicTacToeScore(xWins: _xWins, oWins: _oWins, draws: _draws);
  bool get isComputerTurn => mode == GameMode.vsComputer && _currentPlayer == Player.o && status == GameStatus.inProgress;

  bool playAt(int cellIndex) {
    if (cellIndex < 0 || cellIndex >= _board.length) return false;
    if (_status != GameStatus.inProgress || _board[cellIndex] != null) return false;

    _board[cellIndex] = _currentPlayer;
    _status = _evaluateStatus();
    _recordCompletedGame();
    if (_status == GameStatus.inProgress) {
      _currentPlayer = _currentPlayer == Player.x ? Player.o : Player.x;
    }
    return true;
  }

  bool playComputerMove(Random random) {
    if (!isComputerTurn) return false;
    return playAt(_computerMove(random));
  }

  int _computerMove(Random random) {
    final availableCells = _availableCells();
    return switch (difficulty) {
      ComputerDifficulty.easy => _easyMove(availableCells, random),
      ComputerDifficulty.medium => _mediumMove(availableCells, random),
      ComputerDifficulty.hard => _hardMove(availableCells, random),
    };
  }

  int _easyMove(List<int> availableCells, Random random) {
    // A beginner usually overlooks an immediate win and does not reliably block.
    // Prefer non-winning moves 80% of the time to keep this level forgiving.
    final nonWinningMoves = availableCells
        .where((cell) => !_wouldWin(cell, Player.o))
        .toList();
    if (nonWinningMoves.isNotEmpty && random.nextInt(10) < 8) {
      return nonWinningMoves[random.nextInt(nonWinningMoves.length)];
    }
    return availableCells[random.nextInt(availableCells.length)];
  }

  int _mediumMove(List<int> availableCells, Random random) {
    final winningMove = _winningMove(Player.o, availableCells);
    if (winningMove != null) return winningMove;

    final playerWinningMove = _winningMove(Player.x, availableCells);
    // It blocks most, but not all, immediate threats so the player has room
    // to recover and the level stays noticeably less strict than Hard.
    if (playerWinningMove != null && random.nextInt(10) < 6) {
      return playerWinningMove;
    }

    final preferredMoves = <int>[4, 0, 2, 6, 8]
        .where(availableCells.contains)
        .toList();
    if (preferredMoves.isNotEmpty && random.nextBool()) {
      return preferredMoves[random.nextInt(preferredMoves.length)];
    }
    return availableCells[random.nextInt(availableCells.length)];
  }

  int _hardMove(List<int> availableCells, Random random) {
    var bestScore = -1000;
    final bestMoves = <int>[];
    for (final cell in availableCells) {
      _board[cell] = Player.o;
      final score = _minimax(Player.x, 0);
      _board[cell] = null;
      if (score > bestScore) {
        bestScore = score;
        bestMoves
          ..clear()
          ..add(cell);
      } else if (score == bestScore) {
        bestMoves.add(cell);
      }
    }
    // Prefer the center and corners when multiple perfect moves have the
    // same score. This makes Hard feel intentional from the first move.
    const preferredOrder = [4, 0, 2, 6, 8, 1, 3, 5, 7];
    return preferredOrder.firstWhere(
      bestMoves.contains,
      orElse: () => bestMoves[random.nextInt(bestMoves.length)],
    );
  }

  int _minimax(Player playerToMove, int depth) {
    switch (_evaluateStatus()) {
      case GameStatus.oWon:
        return 10 - depth;
      case GameStatus.xWon:
        return depth - 10;
      case GameStatus.draw:
        return 0;
      case GameStatus.inProgress:
        break;
    }

    final scores = <int>[];
    for (final cell in _availableCells()) {
      _board[cell] = playerToMove;
      scores.add(_minimax(
        playerToMove == Player.o ? Player.x : Player.o,
        depth + 1,
      ));
      _board[cell] = null;
    }
    return playerToMove == Player.o
        ? scores.reduce((first, second) => first > second ? first : second)
        : scores.reduce((first, second) => first < second ? first : second);
  }

  List<int> _availableCells() => [
    for (var index = 0; index < _board.length; index++)
      if (_board[index] == null) index,
  ];

  int? _winningMove(Player player, List<int> availableCells) {
    for (final cell in availableCells) {
      if (_wouldWin(cell, player)) return cell;
    }
    return null;
  }

  bool _wouldWin(int cell, Player player) {
    _board[cell] = player;
    final wins = _evaluateStatus() ==
        (player == Player.x ? GameStatus.xWon : GameStatus.oWon);
    _board[cell] = null;
    return wins;
  }

  void restart() {
    for (var index = 0; index < _board.length; index++) {
      _board[index] = null;
    }
    _currentPlayer = Player.x;
    _status = GameStatus.inProgress;
  }

  void resetScores() {
    _xWins = 0;
    _oWins = 0;
    _draws = 0;
  }

  void _recordCompletedGame() {
    switch (_status) {
      case GameStatus.xWon:
        _xWins++;
        break;
      case GameStatus.oWon:
        _oWins++;
        break;
      case GameStatus.draw:
        _draws++;
        break;
      case GameStatus.inProgress:
        break;
    }
  }

  GameStatus _evaluateStatus() {
    const winningLines = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6],
    ];
    for (final line in winningLines) {
      final mark = _board[line[0]];
      if (mark != null && mark == _board[line[1]] && mark == _board[line[2]]) {
        return mark == Player.x ? GameStatus.xWon : GameStatus.oWon;
      }
    }
    return _board.every((cell) => cell != null) ? GameStatus.draw : GameStatus.inProgress;
  }
}
