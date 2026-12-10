import 'package:flutter/material.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({required this.gameName, super.key});

  final String gameName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(gameName)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.construction_rounded, size: 64, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 20),
              Text('$gameName is coming soon', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              const Text('We are building this game next. Please check back soon.'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back to games'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
