import 'package:flutter/material.dart';

/// The game picture from the internet.
class GameCover extends StatelessWidget {
  final String url;
  final double? height;

  const GameCover({super.key, required this.url, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => SizedBox(
        height: height,
        child: const Center(child: Icon(Icons.broken_image, size: 48)),
      ),
    );
  }
}
