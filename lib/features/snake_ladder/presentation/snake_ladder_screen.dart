import 'dart:math';

import 'package:flutter/material.dart';

import '../logic/snake_ladder_game.dart';

class SnakeLadderScreen extends StatefulWidget {
  const SnakeLadderScreen({super.key});

  @override
  State<SnakeLadderScreen> createState() => _SnakeLadderScreenState();
}

class _SnakeLadderScreenState extends State<SnakeLadderScreen> {
  final _game = SnakeLadderGame();
  String _message = 'Player 1, roll the dice to start.';

  void _rollDice() {
    final turn = _game.roll(Random().nextInt(6) + 1);
    if (turn == null) return;
    setState(() => _message = _messageFor(turn));
  }

  void _restart() => setState(() {
    _game.restart();
    _message = 'Player 1, roll the dice to start.';
  });

  void _resetScores() => setState(_game.resetScores);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Snake & Ladder')),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                children: [
                  Text(_title(), style: theme.textTheme.headlineSmall, textAlign: TextAlign.center),
                  const SizedBox(height: 6),
                  Text(_message, textAlign: TextAlign.center, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  _ScoreBoard(score: _game.score, onReset: _resetScores),
                  const SizedBox(height: 16),
                  _Board(game: _game),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _game.status == SnakeLadderStatus.inProgress ? _rollDice : null,
                    icon: const Icon(Icons.casino_outlined),
                    label: const Text('Roll dice'),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(onPressed: _restart, icon: const Icon(Icons.refresh_rounded), label: const Text('Restart game')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _title() => switch (_game.status) {
    SnakeLadderStatus.inProgress => '${_playerName(_game.currentPlayer)}\'s turn',
    SnakeLadderStatus.playerOneWon => 'Player 1 wins!',
    SnakeLadderStatus.playerTwoWon => 'Player 2 wins!',
  };

  String _messageFor(SnakeLadderTurn turn) {
    final player = _playerName(turn.player);
    if (turn.reachedGoal) return '$player rolled ${turn.roll} and reached 100!';
    if (turn.overshotGoal) return '$player rolled ${turn.roll}, but needs an exact roll to reach 100.';
    if (turn.usedLadder) return '$player rolled ${turn.roll} and climbed a ladder to ${turn.endPosition}!';
    if (turn.usedSnake) return '$player rolled ${turn.roll} and slid down to ${turn.endPosition}.';
    return '$player rolled ${turn.roll} and moved to ${turn.endPosition}.';
  }
}

class _Board extends StatelessWidget {
  const _Board({required this.game});
  final SnakeLadderGame game;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1,
    child: GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 100,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 10),
      itemBuilder: (context, index) {
        final square = _squareForIndex(index);
        return _BoardSquare(
          number: square,
          hasPlayerOne: game.playerOnePosition == square,
          hasPlayerTwo: game.playerTwoPosition == square,
          snakeHead: SnakeLadderGame.snakes.containsKey(square),
          ladderBottom: SnakeLadderGame.ladders.containsKey(square),
        );
      },
    ),
  );

  int _squareForIndex(int index) {
    final rowFromBottom = 9 - index ~/ 10;
    final column = index % 10;
    return rowFromBottom.isEven ? rowFromBottom * 10 + column + 1 : rowFromBottom * 10 + 10 - column;
  }
}

class _BoardSquare extends StatelessWidget {
  const _BoardSquare({required this.number, required this.hasPlayerOne, required this.hasPlayerTwo, required this.snakeHead, required this.ladderBottom});
  final int number;
  final bool hasPlayerOne;
  final bool hasPlayerTwo;
  final bool snakeHead;
  final bool ladderBottom;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: number == 100 ? const Color(0xFFFFE7AE) : number.isEven ? const Color(0xFFF8FAFD) : Colors.white,
      border: Border.all(color: const Color(0xFFD7DDEA)),
    ),
    padding: const EdgeInsets.all(2),
    child: Stack(children: [
      Text('$number', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600)),
      if (snakeHead) const Align(alignment: Alignment.topRight, child: Text('S', style: TextStyle(color: Color(0xFFC63F3F), fontSize: 9))),
      if (ladderBottom) const Align(alignment: Alignment.bottomRight, child: Text('L', style: TextStyle(color: Color(0xFF218D6A), fontSize: 9))),
      Align(alignment: Alignment.bottomLeft, child: Row(mainAxisSize: MainAxisSize.min, children: [if (hasPlayerOne) const _Token(color: Color(0xFF3157D5), label: '1'), if (hasPlayerTwo) const _Token(color: Color(0xFFE05C3A), label: '2')])),
    ]),
  );
}

class _Token extends StatelessWidget {
  const _Token({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    width: 15,
    height: 15,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
  );
}

class _ScoreBoard extends StatelessWidget {
  const _ScoreBoard({required this.score, required this.onReset});
  final SnakeLadderScore score;
  final VoidCallback onReset;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(16)),
    child: Row(children: [
      _Score(label: 'Player 1', value: score.playerOneWins),
      _Score(label: 'Player 2', value: score.playerTwoWins),
      IconButton(tooltip: 'Reset scores', onPressed: onReset, icon: const Icon(Icons.delete_outline)),
    ]),
  );
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value});
  final String label;
  final int value;
  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [Text('$value', style: Theme.of(context).textTheme.titleLarge), Text(label)]));
}

String _playerName(SnakeLadderPlayer player) => player == SnakeLadderPlayer.playerOne ? 'Player 1' : 'Player 2';
