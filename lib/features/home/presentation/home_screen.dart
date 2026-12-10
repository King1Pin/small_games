import 'package:flutter/material.dart';

import '../../../shared/widgets/game_card.dart';
import '../../rock_paper_scissors/presentation/rock_paper_scissors_screen.dart';
import '../../snake_ladder/presentation/snake_ladder_screen.dart';
import '../../tic_tac_toe/presentation/tic_tac_toe_screen.dart';
import 'coming_soon_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _games = [
    _GameDetails(
      title: 'Tic-Tac-Toe',
      description: 'Take turns and get three in a row.',
      icon: Icons.grid_3x3_rounded,
      color: Color(0xFF3157D5),
    ),
    _GameDetails(
      title: 'Rock Paper Scissors',
      description: 'Pick your move and challenge the computer.',
      icon: Icons.back_hand_outlined,
      color: Color(0xFFE05C3A),
    ),
    _GameDetails(
      title: 'Snake & Ladder',
      description: 'Roll the dice and race to the finish.',
      icon: Icons.casino_outlined,
      color: Color(0xFF218D6A),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Small Games'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Settings will be added in Phase 4.')),
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900
                ? 3
                : constraints.maxWidth >= 600
                ? 2
                : 1;

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Pick a game', style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 8),
                      Text(
                        'Simple games to enjoy anywhere — even offline.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 28),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _games.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: columns == 1 ? 1.9 : 0.9,
                        ),
                        itemBuilder: (context, index) {
                          final game = _games[index];
                          return GameCard(
                            title: game.title,
                            description: game.description,
                            icon: game.icon,
                            color: game.color,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => switch (index) {
                                  0 => const TicTacToeScreen(),
                                  1 => const RockPaperScissorsScreen(),
                                  2 => const SnakeLadderScreen(),
                                  _ => ComingSoonScreen(gameName: game.title),
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GameDetails {
  const _GameDetails({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
}
