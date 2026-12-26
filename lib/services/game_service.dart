import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/game.dart';

/// All the GET requests are here.
class GameService {
  static const String _base = 'https://www.freetogame.com/api';

  Future<List<Game>> getGames() async {
    final data = await _get('$_base/games') as List;
    return data.map((item) => Game.fromJson(item)).toList();
  }

  Future<Game> getGame(int id) async {
    final data = await _get('$_base/game?id=$id');
    return Game.fromJson(data);
  }

  Future<dynamic> _get(String link) async {
    final response = await http
        .get(Uri.parse(link))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return jsonDecode(utf8.decode(response.bodyBytes));
  }
}
