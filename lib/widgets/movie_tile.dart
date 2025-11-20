import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MovieTile extends StatelessWidget {
  final Map<String, dynamic> movie;
  final VoidCallback onTap;
  const MovieTile({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final poster = movie['Poster'] as String?;
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 2 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: poster != null && poster != 'N/A'
                  ? CachedNetworkImage(
                      imageUrl: poster,
                      fit: BoxFit.cover,
                      memCacheWidth: 300,
                      placeholder: (_, __) => Container(color: const Color(0xFF222222)),
                      errorWidget: (_, __, ___) => const Icon(Icons.movie, color: Colors.white54),
                    )
                  : Container(
                      color: const Color(0xFF222222),
                      child: const Icon(Icons.movie, color: Colors.white54),
                    ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            movie['Title'] ?? '-',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            movie['Year']?.toString() ?? '',
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
