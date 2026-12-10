import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:small_games/features/rock_paper_scissors/logic/rock_paper_scissors_game.dart';

void main() {
  group('RockPaperScissorsGame', () {
    test('records exactly one result and score after a round', () {
      final game = RockPaperScissorsGame();
      game.play(RpsMove.rock, Random(2));

      expect(game.playerMove, RpsMove.rock);
      expect(game.computerMove, isNotNull);
      expect(game.result, isNotNull);
      expect(game.score.playerWins + game.score.computerWins + game.score.draws, 1);
    });

    test('clear round keeps the session scores', () {
      final game = RockPaperScissorsGame();
      game.play(RpsMove.paper, Random(3));
      final score = game.score;

      game.clearRound();

      expect(game.playerMove, isNull);
      expect(game.computerMove, isNull);
      expect(game.result, isNull);
      expect(game.score.playerWins, score.playerWins);
      expect(game.score.computerWins, score.computerWins);
      expect(game.score.draws, score.draws);
    });

    test('reset scores clears every score', () {
      final game = RockPaperScissorsGame();
      game.play(RpsMove.scissors, Random(4));

      game.resetScores();

      expect(game.score.playerWins, 0);
      expect(game.score.computerWins, 0);
      expect(game.score.draws, 0);
    });
  });
}
