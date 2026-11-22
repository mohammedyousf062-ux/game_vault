import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../data/games_data.dart';
import '../theme/app_theme.dart';
import '../widgets/game_card.dart';
import 'game_details_page.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;

  const HomePage({super.key, required this.onThemeChanged});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _genres = ['all', 'action', 'rpg', 'strategy', 'casual'];
  String _selectedGenre = 'all';

  @override
  Widget build(BuildContext context) {
    // Keep only the games that match the selected genre.
    final games = _selectedGenre == 'all'
        ? allGames
        : allGames.where((g) => g.genre == _selectedGenre).toList();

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
                MaterialPageRoute(
                  builder: (_) => SettingsPage(onThemeChanged: widget.onThemeChanged),
                ),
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
                  selected: _selectedGenre == genre,
                  onSelected: (_) => setState(() => _selectedGenre = genre),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.padding, 4, AppTheme.padding, AppTheme.padding,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                      MaterialPageRoute(builder: (_) => GameDetailsPage(game: game)),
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
