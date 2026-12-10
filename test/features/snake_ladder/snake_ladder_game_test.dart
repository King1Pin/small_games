import 'package:flutter_test/flutter_test.dart';
import 'package:small_games/features/snake_ladder/logic/snake_ladder_game.dart';

void main() {
  group('SnakeLadderGame', () {
    test('climbs a ladder when a player lands on its bottom', () {
      final game = SnakeLadderGame();

      final turn = game.roll(4);

      expect(turn!.endPosition, 14);
      expect(turn.usedLadder, isTrue);
      expect(game.playerOnePosition, 14);
      expect(game.currentPlayer, SnakeLadderPlayer.playerTwo);
    });

    test('slides down a snake when a player lands on its head', () {
      final game = SnakeLadderGame();
      game.roll(6); // Player 1: 0 -> 6
      game.roll(1); // Player 2: 0 -> 1
      game.roll(6); // Player 1: 6 -> 12
      game.roll(1); // Player 2: 1 -> 2

      final turn = game.roll(5); // Player 1: 12 -> 17 -> 7

      expect(turn!.endPosition, 7);
      expect(turn.usedSnake, isTrue);
      expect(game.playerOnePosition, 7);
    });

    test('does not move beyond cell 100 and passes the turn', () {
      final game = SnakeLadderGame();
      _movePlayerOneTo(game, 98);

      final turn = game.roll(4);

      expect(turn!.overshotGoal, isTrue);
      expect(turn.endPosition, 98);
      expect(game.playerOnePosition, 98);
      expect(game.currentPlayer, SnakeLadderPlayer.playerTwo);
    });

    test('wins only on an exact roll to 100 and records the score', () {
      final game = SnakeLadderGame();
      _movePlayerOneTo(game, 98);

      final turn = game.roll(2);

      expect(turn!.reachedGoal, isTrue);
      expect(game.status, SnakeLadderStatus.playerOneWon);
      expect(game.score.playerOneWins, 1);
      expect(game.roll(1), isNull);
    });

    test('rejects invalid dice values', () {
      final game = SnakeLadderGame();
      expect(game.roll(0), isNull);
      expect(game.roll(7), isNull);
    });
  });
}

void _movePlayerOneTo(SnakeLadderGame game, int target) {
  if (target != 98) {
    throw ArgumentError.value(target, 'target', 'Only 98 is supported by this test helper.');
  }
  const playerOneRolls = [6, 6, 4, 6, 5, 6, 5, 6, 5, 6, 6, 6, 1, 6, 6, 6, 1, 6];
  for (final roll in playerOneRolls) {
    game.roll(roll);
    if (game.playerOnePosition < 98) game.roll(1);
  }
}
