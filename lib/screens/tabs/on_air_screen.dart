import 'package:flutter/material.dart';
import '../../config.dart';
import '../../services/omdb_service.dart';
import '../../widgets/movie_tile.dart';
import '../movie_detail_screen.dart';

class OnAirScreen extends StatefulWidget {
  const OnAirScreen({super.key});

  @override
  State<OnAirScreen> createState() => _OnAirScreenState();
}

class _OnAirScreenState extends State<OnAirScreen> {
  List<Map<String, dynamic>> _results = [];
  bool _loading = true;

  Future<void> _load() async {
    final service = OmdbService(AppConfig.omdbApiKey);
    final list = await service.search('series');
    setState(() { _results = list; _loading = false; });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('Sedang Tayang'), backgroundColor: Colors.black),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2 / 3.2,
              ),
              itemCount: _results.length,
              itemBuilder: (context, i) {
                final m = _results[i];
                return MovieTile(
                  movie: m,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailScreen(imdbId: m['imdbID']))),
                );
              },
            ),
    );
  }
}
