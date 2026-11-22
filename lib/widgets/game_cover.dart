import 'package:flutter/material.dart';

import '../models/game.dart';

/// A colorful "picture" for a game: gradient background + big icon.
class GameCover extends StatelessWidget {
  final Game game;
  final double? height;
  final double iconSize;

  const GameCover({
    super.key,
    required this.game,
    this.height,
    this.iconSize = 56,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [game.color1, game.color2],
        ),
      ),
      child: Center(
        child: Icon(game.icon, size: iconSize, color: Colors.white),
      ),
    );
  }
}
