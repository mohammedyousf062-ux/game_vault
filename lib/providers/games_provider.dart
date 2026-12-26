import 'package:flutter/foundation.dart';

import '../models/game.dart';
import '../services/game_service.dart';

class GamesProvider extends ChangeNotifier {
  final GameService _service = GameService();

  // Home page
  List<Game> _games = [];
  bool isLoading = false;
  bool hasError = false;
  String selectedGenre = 'all';

  // Details page
  Game? details;
  bool detailsError = false;
  int? _detailsId;

  List<Game> get games {
    if (selectedGenre == 'all') return _games;
    return _games.where((g) => g.genre.toLowerCase() == selectedGenre).toList();
  }

  void selectGenre(String genre) {
    selectedGenre = genre;
    notifyListeners();
  }

  Future<void> loadGames() async {
    isLoading = true;
    hasError = false;
    notifyListeners(); // show the spinner

    try {
      _games = await _service.getGames();
    } catch (e) {
      hasError = true;
    }

    isLoading = false;
    notifyListeners(); // show the games or the error
  }

  Future<void> loadDetails(int id) async {
    _detailsId = id;
    details = null;
    detailsError = false;
    notifyListeners();

    try {
      final game = await _service.getGame(id);
      if (_detailsId != id) return; // the user already opened another game
      details = game;
    } catch (e) {
      if (_detailsId != id) return;
      detailsError = true;
    }
    notifyListeners();
  }
}
