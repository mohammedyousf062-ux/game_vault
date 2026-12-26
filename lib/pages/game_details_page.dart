import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/games_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/error_retry.dart';
import '../widgets/game_cover.dart';

/// One game, loaded from the API by its id.
class GameDetailsPage extends StatefulWidget {
  final int gameId;

  const GameDetailsPage({super.key, required this.gameId});

  @override
  State<GameDetailsPage> createState() => _GameDetailsPageState();
}

class _GameDetailsPageState extends State<GameDetailsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  void _load() {
    if (mounted) context.read<GamesProvider>().loadDetails(widget.gameId);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GamesProvider>();
    final game = provider.details;
    final scheme = Theme.of(context).colorScheme;

    Widget body;
    if (provider.detailsError) {
      body = ErrorRetry(onRetry: _load);
    } else if (game == null || game.id != widget.gameId) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radius),
              child: GameCover(url: game.thumbnail, height: 220),
            ),
            const SizedBox(height: 20),
            Text(
              game.title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Chip(label: Text(game.genre)),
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
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            CustomButton(
              text: 'add_to_cart'.tr(),
              icon: Icons.shopping_cart,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${game.title} ${'added_to_cart'.tr()}'),
                  ),
                );
              },
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(game?.title ?? '')),
      body: body,
    );
  }
}
