import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:small_games/features/tic_tac_toe/logic/tic_tac_toe_game.dart';

void main() {
  group('TicTacToeGame', () {
    test('X wins after completing a row', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      _playMoves(game, [0, 3, 1, 4, 2]);
      expect(game.status, GameStatus.xWon);
    });

    test('O wins after completing a column', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      _playMoves(game, [0, 1, 2, 4, 3, 7]);
      expect(game.status, GameStatus.oWon);
    });

    test('detects a draw when the board fills without a winner', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      _playMoves(game, [0, 1, 2, 4, 3, 5, 7, 6, 8]);
      expect(game.status, GameStatus.draw);
    });

    test('rejects an occupied cell and moves after the game ends', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      expect(game.playAt(0), isTrue);
      expect(game.playAt(0), isFalse);
      _playMoves(game, [3, 1, 4, 2]);
      expect(game.status, GameStatus.xWon);
      expect(game.playAt(5), isFalse);
    });

    test('restart clears the board and returns the turn to X', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      _playMoves(game, [0, 4, 1]);
      game.restart();
      expect(game.board, everyElement(isNull));
      expect(game.currentPlayer, Player.x);
      expect(game.status, GameStatus.inProgress);
    });

    test('computer makes a valid O move after an X move', () {
      final game = TicTacToeGame(mode: GameMode.vsComputer);
      game.playAt(0);

      expect(game.isComputerTurn, isTrue);
      expect(game.playComputerMove(Random(1)), isTrue);
      expect(game.currentPlayer, Player.x);
      expect(game.board.whereType<Player>().where((mark) => mark == Player.o), hasLength(1));
    });

    test('hard computer blocks an immediate player win', () {
      final game = TicTacToeGame(
        mode: GameMode.vsComputer,
        difficulty: ComputerDifficulty.hard,
      );
      game.playAt(0);
      game.playComputerMove(Random(1));
      game.playAt(1);
      game.playComputerMove(Random(1));

      expect(game.board[2], Player.o);
    });

    test('difficulty is retained for a computer game', () {
      final game = TicTacToeGame(
        mode: GameMode.vsComputer,
        difficulty: ComputerDifficulty.easy,
      );

      expect(game.difficulty, ComputerDifficulty.easy);
    });

    test('records a completed game in the score', () {
      final game = TicTacToeGame(mode: GameMode.localTwoPlayer);
      _playMoves(game, [0, 3, 1, 4, 2]);

      expect(game.score.xWins, 1);
      expect(game.score.oWins, 0);
      expect(game.score.draws, 0);
    });
  });
}

void _playMoves(TicTacToeGame game, List<int> moves) {
  for (final move in moves) {
    expect(game.playAt(move), isTrue);
  }
}
