import 'package:flutter_test/flutter_test.dart';
import 'package:small_games/app/small_games_app.dart';

void main() {
  testWidgets('home screen shows the available games', (tester) async {
    await tester.pumpWidget(const SmallGamesApp());

    expect(find.text('Small Games'), findsOneWidget);
    expect(find.text('Tic-Tac-Toe'), findsOneWidget);
    expect(find.text('Rock Paper Scissors'), findsOneWidget);
    expect(find.text('Snake & Ladder'), findsOneWidget);
  });

  testWidgets('Tic-Tac-Toe card opens the game', (tester) async {
    await tester.pumpWidget(const SmallGamesApp());

    await tester.tap(find.text('Tic-Tac-Toe'));
    await tester.pumpAndSettle();

    expect(find.text('Choose how to play'), findsOneWidget);
    await tester.tap(find.text('Two players'));
    await tester.pumpAndSettle();
    expect(find.text("X's turn"), findsOneWidget);
  });

  testWidgets('computer mode asks the player to select a difficulty', (tester) async {
    await tester.pumpWidget(const SmallGamesApp());

    await tester.tap(find.text('Tic-Tac-Toe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Play vs computer'));
    await tester.pumpAndSettle();

    expect(find.text('Choose difficulty'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);
  });

  testWidgets('Rock Paper Scissors card opens the game', (tester) async {
    await tester.pumpWidget(const SmallGamesApp());

    await tester.tap(find.text('Rock Paper Scissors'));
    await tester.pumpAndSettle();

    expect(find.text('Rock, paper, scissors'), findsOneWidget);
    expect(find.text('Rock'), findsOneWidget);
  });

  testWidgets('Snake & Ladder card opens the game', (tester) async {
    await tester.pumpWidget(const SmallGamesApp());

    await tester.tap(find.text('Snake & Ladder'));
    await tester.pumpAndSettle();

    expect(find.text("Player 1's turn"), findsOneWidget);
    expect(find.text('Roll dice'), findsOneWidget);
  });
}
