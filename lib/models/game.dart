import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class Game {
  final int id;
  final String title;
  final double price; // 0 means free
  final String genre; // action / rpg / strategy / casual
  final double rating;
  final IconData icon;
  final Color color1;
  final Color color2;

  const Game({
    required this.id,
    required this.title,
    required this.price,
    required this.genre,
    required this.rating,
    required this.icon,
    required this.color1,
    required this.color2,
  });

  String get description => 'game_${id}_desc'.tr();
  String get genreName => 'genre_$genre'.tr();
  String get priceText => price == 0 ? 'free'.tr() : '\$${price.toStringAsFixed(2)}';
}
