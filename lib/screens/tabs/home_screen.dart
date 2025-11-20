import 'dart:math';
import 'package:flutter/material.dart';
import '../../config.dart';
import '../../services/omdb_service.dart';
import '../../widgets/movie_tile.dart';
import '../movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _random = Random();
  final List<String> _keywords = [
    'avatar',
    'star',
    'love',
    'king',
    'war',
    'night',
    'black',
    'world',
    'city',
  ];

  List<Map<String, dynamic>> _results = [];
  bool _loading = true;

  Future<void> _loadRandom() async {
    setState(() {
      _loading = true;
    });
    final query = _keywords[_random.nextInt(_keywords.length)];
    final service = OmdbService(AppConfig.omdbApiKey);
    final list = await service.search(query, type: 'movie');
    if (!mounted) return;
    setState(() {
      _results = list;
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadRandom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('ABDULLAH-STREAM'),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            onPressed: _loadRandom,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Tidak ada rekomendasi', style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 8),
                      FilledButton(onPressed: _loadRandom, child: const Text('Muat ulang')),
                    ],
                  ),
                )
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => MovieDetailScreen(imdbId: m['imdbID'])),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
