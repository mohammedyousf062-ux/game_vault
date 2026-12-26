import 'package:flutter_test/flutter_test.dart';
import 'package:game_vault/models/game.dart';

void main() {
  test('Game.fromJson reads the API fields', () {
    final game = Game.fromJson({
      'id': 1,
      'title': 'Test',
      'genre': ' Shooter',
      'short_description': 'Short text',
    });
    expect(game.genre, 'Shooter');
    expect(game.description, 'Short text');
  });
}
