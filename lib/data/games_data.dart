import 'package:flutter/material.dart';

import '../models/game.dart';

const List<Game> allGames = [
  Game(id: 1, title: 'Neon Drift', price: 19.99, genre: 'action', rating: 4.6,
      icon: Icons.directions_car, color1: Color(0xFFFF4E9B), color2: Color(0xFF6A3DE8)),
  Game(id: 2, title: "Dragon's Keep", price: 29.99, genre: 'rpg', rating: 4.8,
      icon: Icons.shield, color1: Color(0xFFFF8A3D), color2: Color(0xFFB3261E)),
  Game(id: 3, title: 'Star Colony', price: 24.99, genre: 'strategy', rating: 4.4,
      icon: Icons.public, color1: Color(0xFF2DD4BF), color2: Color(0xFF1D4ED8)),
  Game(id: 4, title: 'Pixel Quest', price: 0, genre: 'casual', rating: 4.2,
      icon: Icons.star, color1: Color(0xFFFFD54F), color2: Color(0xFFFF7043)),
  Game(id: 5, title: 'Shadow Heist', price: 34.99, genre: 'action', rating: 4.7,
      icon: Icons.lock, color1: Color(0xFF64748B), color2: Color(0xFF0F172A)),
  Game(id: 6, title: 'Ocean Rush', price: 9.99, genre: 'casual', rating: 4.1,
      icon: Icons.surfing, color1: Color(0xFF38BDF8), color2: Color(0xFF0369A1)),
  Game(id: 7, title: 'Iron Legion', price: 39.99, genre: 'strategy', rating: 4.5,
      icon: Icons.military_tech, color1: Color(0xFF84CC16), color2: Color(0xFF166534)),
  Game(id: 8, title: 'Mystic Farm', price: 14.99, genre: 'casual', rating: 4.9,
      icon: Icons.agriculture, color1: Color(0xFFA3E635), color2: Color(0xFFCA8A04)),
];
