import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../logic/tic_tac_toe_game.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  TicTacToeGame? _game;
  GameMode? _selectedMode;
  bool _computerThinking = false;
  Color? _resultFlashColor;
  Timer? _resultFlashTimer;

  void _chooseMode(GameMode mode) {
    if (mode == GameMode.localTwoPlayer) {
      _startGame(mode);
      return;
    }
    setState(() => _selectedMode = mode);
  }

  void _startGame(GameMode mode, {ComputerDifficulty difficulty = ComputerDifficulty.medium}) {
    setState(() {
      _selectedMode = null;
      _game = TicTacToeGame(mode: mode, difficulty: difficulty);
    });
  }

  void _playAt(int cellIndex) {
    final game = _game;
    if (game == null || _computerThinking || game.isComputerTurn) return;
    final wasPlayed = game.playAt(cellIndex);
    if (!wasPlayed) return;
    setState(() {});
    _showResultFlashIfNeeded();
    if (game.isComputerTurn) _playComputerTurn();
  }

  Future<void> _playComputerTurn() async {
    setState(() => _computerThinking = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted || _game == null) return;
    setState(() {
      _game!.playComputerMove(Random());
      _computerThinking = false;
    });
    _showResultFlashIfNeeded();
  }

  void _restart() => setState(() {
    _computerThinking = false;
    _clearResultFlash();
    _game!.restart();
  });

  void _resetScores() => setState(_game!.resetScores);

  void _changeMode() => setState(() {
    _computerThinking = false;
    _clearResultFlash();
    _selectedMode = null;
    _game = null;
  });

  void _showResultFlashIfNeeded() {
    final game = _game;
    if (game == null || game.status == GameStatus.inProgress || game.status == GameStatus.draw) return;
    final isComputerLoss = game.mode == GameMode.vsComputer && game.status == GameStatus.oWon;
    _resultFlashTimer?.cancel();
    setState(() => _resultFlashColor = isComputerLoss
        ? const Color(0xFFFCE8E7)
        : const Color(0xFFE7F5EC));
    _resultFlashTimer = Timer(const Duration(milliseconds: 850), () {
      if (mounted) setState(() => _resultFlashColor = null);
    });
  }

  void _clearResultFlash() {
    _resultFlashTimer?.cancel();
    _resultFlashColor = null;
  }

  @override
  void dispose() {
    _resultFlashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tic-Tac-Toe')),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        color: _resultFlashColor ?? Theme.of(context).scaffoldBackgroundColor,
        child: _game == null
            ? _selectedMode == GameMode.vsComputer
                ? _DifficultySelector(
                    onSelected: (difficulty) => _startGame(
                      GameMode.vsComputer,
                      difficulty: difficulty,
                    ),
                    onBack: () => setState(() => _selectedMode = null),
                  )
                : _ModeSelector(onSelected: _chooseMode)
            : _GameBoard(
                game: _game!,
                computerThinking: _computerThinking,
                onCellTap: _playAt,
                onRestart: _restart,
                onResetScores: _resetScores,
                onChangeMode: _changeMode,
              ),
      ),
    );
  }
}

class _DifficultySelector extends StatelessWidget {
  const _DifficultySelector({required this.onSelected, required this.onBack});

  final ValueChanged<ComputerDifficulty> onSelected;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Choose difficulty', style: theme.textTheme.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text('You play first as X.', style: theme.textTheme.bodyLarge, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              _DifficultyButton(
                title: 'Easy',
                description: 'A beginner opponent that often misses defensive moves.',
                icon: Icons.sentiment_satisfied_outlined,
                onPressed: () => onSelected(ComputerDifficulty.easy),
              ),
              const SizedBox(height: 12),
              _DifficultyButton(
                title: 'Medium',
                description: 'Uses tactics, but gives you chances to recover.',
                icon: Icons.psychology_outlined,
                onPressed: () => onSelected(ComputerDifficulty.medium),
              ),
              const SizedBox(height: 12),
              _DifficultyButton(
                title: 'Hard',
                description: 'An optimal opponent that capitalizes on mistakes.',
                icon: Icons.local_fire_department_outlined,
                onPressed: () => onSelected(ComputerDifficulty.hard),
              ),
              const SizedBox(height: 12),
              TextButton(onPressed: onBack, child: const Text('Back to game modes')),
            ],
          ),
        ),
      ),
    );
  }
}

class _DifficultyButton extends StatelessWidget {
  const _DifficultyButton({required this.title, required this.description, required this.icon, required this.onPressed});

  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onPressed,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(children: [
        Icon(icon),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title), Text(description, style: Theme.of(context).textTheme.bodySmall)])),
      ]),
    ),
  );
}

class _ModeSelector extends StatelessWidget {
  const _ModeSelector({required this.onSelected});

  final ValueChanged<GameMode> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Choose how to play', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 10),
              Text('You will always play first as X.', style: theme.textTheme.bodyLarge),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onSelected(GameMode.vsComputer),
                  icon: const Icon(Icons.smart_toy_outlined),
                  label: const Text('Play vs computer'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => onSelected(GameMode.localTwoPlayer),
                  icon: const Icon(Icons.people_outline),
                  label: const Text('Two players'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameBoard extends StatelessWidget {
  const _GameBoard({
    required this.game,
    required this.computerThinking,
    required this.onCellTap,
    required this.onRestart,
    required this.onResetScores,
    required this.onChangeMode,
  });

  final TicTacToeGame game;
  final bool computerThinking;
  final ValueChanged<int> onCellTap;
  final VoidCallback onRestart;
  final VoidCallback onResetScores;
  final VoidCallback onChangeMode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                Text(_statusText(), style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(_helperText(), textAlign: TextAlign.center, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 20),
                _ScoreBoard(score: game.score, onReset: onResetScores),
                const SizedBox(height: 24),
                AspectRatio(
                  aspectRatio: 1,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 9,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) => _BoardCell(
                      player: game.board[index],
                      enabled: game.status == GameStatus.inProgress && !computerThinking && !game.isComputerTurn && game.board[index] == null,
                      onTap: () => onCellTap(index),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.icon(onPressed: onRestart, icon: const Icon(Icons.refresh_rounded), label: const Text('Restart game')),
                    TextButton(onPressed: onChangeMode, child: const Text('Change mode')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _statusText() {
    switch (game.status) {
      case GameStatus.inProgress:
        if (computerThinking) return 'Computer is thinking...';
        if (game.mode == GameMode.vsComputer) return game.isComputerTurn ? "Computer's turn" : 'Your turn';
        return "${game.currentPlayer == Player.x ? 'X' : 'O'}'s turn";
      case GameStatus.xWon:
        return game.mode == GameMode.vsComputer ? 'You win!' : 'Player X wins!';
      case GameStatus.oWon:
        return game.mode == GameMode.vsComputer ? 'Computer wins!' : 'Player O wins!';
      case GameStatus.draw:
        return 'It is a draw!';
    }
  }

  String _helperText() {
    if (game.status != GameStatus.inProgress) return 'Start again whenever you are ready.';
    if (game.mode == GameMode.vsComputer && game.isComputerTurn) return 'Please wait for the computer to choose.';
    return 'Tap an empty square to make your move.';
  }
}

class _ScoreBoard extends StatelessWidget {
  const _ScoreBoard({required this.score, required this.onReset});

  final TicTacToeScore score;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          _Score(label: 'X wins', value: score.xWins),
          _Score(label: 'Draws', value: score.draws),
          _Score(label: 'O wins', value: score.oWins),
          IconButton(tooltip: 'Reset scores', onPressed: onReset, icon: const Icon(Icons.delete_outline)),
        ],
      ),
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(children: [Text('$value', style: Theme.of(context).textTheme.titleLarge), Text(label)]),
  );
}

class _BoardCell extends StatelessWidget {
  const _BoardCell({required this.player, required this.enabled, required this.onTap});

  final Player? player;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mark = player == Player.x ? 'X' : player == Player.o ? 'O' : '';
    final color = player == Player.x ? theme.colorScheme.primary : theme.colorScheme.secondary;
    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(border: Border.all(color: theme.colorScheme.outline), borderRadius: BorderRadius.circular(20)),
          child: Center(child: Text(mark, style: theme.textTheme.displayMedium?.copyWith(color: color, fontWeight: FontWeight.w800))),
        ),
      ),
    );
  }
}
