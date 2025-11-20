import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/movie_tile.dart';
import '../movie_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesProvider>().items;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('Favorite'), backgroundColor: Colors.black),
      body: favs.isEmpty
          ? const Center(child: Text('Belum ada favorit', style: TextStyle(color: Colors.white70)))
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2 / 3.2,
              ),
              itemCount: favs.length,
              itemBuilder: (context, i) {
                final m = favs[i];
                return MovieTile(
                  movie: m,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailScreen(imdbId: m['imdbID']))),
                );
              },
            ),
    );
  }
}
