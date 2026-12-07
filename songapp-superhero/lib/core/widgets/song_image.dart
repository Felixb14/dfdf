import 'package:flutter/material.dart';

/// Imagen remota de una cancion con un placeholder si falla la carga.
class SongImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;

  const new({super.key, required this.url, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: const Icon(Icons.music_note),
      ),
    );
  }
}
