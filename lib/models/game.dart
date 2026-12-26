/// One game coming from the FreeToGame API.
import 'package:easy_localization/easy_localization.dart';
class Game {
  // Demo prices made by the app, NOT from the API.
  // Every third id is free; the others cost 4.99 to 24.99.
  double get price => id % 3 == 0 ? 0 : (id % 5) * 5 + 4.99;

  String get priceText =>
      price == 0 ? 'free'.tr() : '\$${price.toStringAsFixed(2)}';
  final int id;
  final String title;
  final String thumbnail; // picture link
  final String genre;
  final String description;

  const Game({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.genre,
    required this.description,
  });

  /// Turns the JSON map from the API into a Game object.
  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'] as int,
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      genre: (json['genre'] ?? '').toString().trim(),
      // The list sends "short_description", the details send "description".
      description: json['description'] ?? json['short_description'] ?? '',
    );
  }
}
