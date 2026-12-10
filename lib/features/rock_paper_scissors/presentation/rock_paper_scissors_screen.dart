import 'dart:math';

import 'package:flutter/material.dart';

import '../logic/rock_paper_scissors_game.dart';

class RockPaperScissorsScreen extends StatefulWidget {
  const RockPaperScissorsScreen({super.key});

  @override
  State<RockPaperScissorsScreen> createState() => _RockPaperScissorsScreenState();
}

class _RockPaperScissorsScreenState extends State<RockPaperScissorsScreen> {
  final _game = RockPaperScissorsGame();

  void _play(RpsMove move) => setState(() => _game.play(move, Random()));
  void _resetRound() => setState(_game.clearRound);
  void _resetScores() => setState(_game.resetScores);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Rock Paper Scissors')),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                children: [
                  Text(_headline(), style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text('Choose your move.', style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 28),
                  _ScoreBoard(score: _game.score, onReset: _resetScores),
                  const SizedBox(height: 28),
                  if (_game.result != null) ...[
                    _RoundResult(playerMove: _game.playerMove!, computerMove: _game.computerMove!),
                    const SizedBox(height: 24),
                  ],
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: RpsMove.values.map((move) => _MoveButton(move: move, onPressed: () => _play(move))).toList(),
                  ),
                  if (_game.result != null) ...[
                    const SizedBox(height: 20),
                    TextButton.icon(onPressed: _resetRound, icon: const Icon(Icons.refresh_rounded), label: const Text('Clear round')),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _headline() {
    switch (_game.result) {
      case RoundResult.playerWon:
        return 'You win!';
      case RoundResult.computerWon:
        return 'Computer wins!';
      case RoundResult.draw:
        return 'It is a draw!';
      case null:
        return 'Rock, paper, scissors';
    }
  }
}

class _RoundResult extends StatelessWidget {
  const _RoundResult({required this.playerMove, required this.computerMove});
  final RpsMove playerMove;
  final RpsMove computerMove;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      _MoveDisplay(label: 'You', move: playerMove),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('vs')),
      _MoveDisplay(label: 'Computer', move: computerMove),
    ],
  );
}

class _MoveDisplay extends StatelessWidget {
  const _MoveDisplay({required this.label, required this.move});
  final String label;
  final RpsMove move;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(_symbolFor(move), style: Theme.of(context).textTheme.displaySmall),
      Text(label),
      Text(_labelFor(move)),
    ],
  );
}

class _MoveButton extends StatelessWidget {
  const _MoveButton({required this.move, required this.onPressed});
  final RpsMove move;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 130,
    child: OutlinedButton(
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(children: [Text(_symbolFor(move), style: Theme.of(context).textTheme.headlineMedium), Text(_labelFor(move))]),
      ),
    ),
  );
}

class _ScoreBoard extends StatelessWidget {
  const _ScoreBoard({required this.score, required this.onReset});
  final RpsScore score;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(16)),
    child: Row(children: [
      _Score(label: 'You', value: score.playerWins),
      _Score(label: 'Draws', value: score.draws),
      _Score(label: 'Computer', value: score.computerWins),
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

String _labelFor(RpsMove move) => switch (move) {
  RpsMove.rock => 'Rock',
  RpsMove.paper => 'Paper',
  RpsMove.scissors => 'Scissors',
};

String _symbolFor(RpsMove move) => switch (move) {
  RpsMove.rock => '✊',
  RpsMove.paper => '✋',
  RpsMove.scissors => '✌',
};
