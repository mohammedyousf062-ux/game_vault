import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../models/game.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/game_cover.dart';

/// Bonus page: picture, name, price and description of one game.
class GameDetailsPage extends StatelessWidget {
  final Game game; // passed through the constructor

  const GameDetailsPage({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(game.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radius),
              child: GameCover(game: game, height: 220, iconSize: 90),
            ),
            const SizedBox(height: 20),
            Text(
              game.title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(label: Text(game.genreName)),
                const SizedBox(width: 12),
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 4),
                Text('${game.rating}', style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              game.priceText,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'about_game'.tr(),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              game.description,
              style: TextStyle(fontSize: 15, height: 1.5, color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 28),
            CustomButton(
              text: 'add_to_cart'.tr(),
              icon: Icons.shopping_cart,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${game.title} ${'added_to_cart'.tr()}')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
