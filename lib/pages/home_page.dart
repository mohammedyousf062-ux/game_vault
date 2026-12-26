import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../providers/games_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/error_retry.dart';
import '../widgets/game_card.dart';
import 'game_details_page.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _genres = ['all', 'shooter', 'mmorpg', 'strategy'];

  @override
  void initState() {
    super.initState();
    // Ask for the games right after the page is created.
    Future.microtask(() {
      if (mounted) context.read<GamesProvider>().loadGames();
    });
  }

  @override
  Widget build(BuildContext context) {
    Localizations.localeOf(context); // rebuild when the language changes
    final provider = context.watch<GamesProvider>();
    final games = provider.games;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('store'.tr()),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.padding,
                vertical: 12,
              ),
              itemCount: _genres.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final genre = _genres[index];
                return ChoiceChip(
                  label: Text('genre_$genre'.tr()),
                  selected: provider.selectedGenre == genre,
                  onSelected: (_) => provider.selectGenre(genre),
                );
              },
            ),
          ),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.hasError
                ? ErrorRetry(onRetry: provider.loadGames)
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.padding,
                      4,
                      AppTheme.padding,
                      AppTheme.padding,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: AppTheme.padding,
                          mainAxisSpacing: AppTheme.padding,
                          childAspectRatio: 0.78,
                        ),
                    itemCount: games.length,
                    itemBuilder: (context, index) {
                      final game = games[index];
                      return GameCard(
                        game: game,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => GameDetailsPage(gameId: game.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
