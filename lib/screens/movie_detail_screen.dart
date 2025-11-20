import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../services/omdb_service.dart';
import '../config.dart';

class MovieDetailScreen extends StatefulWidget {
  final String imdbId;
  const MovieDetailScreen({super.key, required this.imdbId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  Map<String, dynamic>? _data;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final service = OmdbService(AppConfig.omdbApiKey);
    final d = await service.getById(widget.imdbId);
    setState(() { _data = d; _loading = false; });
  }

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesProvider>();
    final isFav = favs.isFavorite(widget.imdbId);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(_data?['Title'] ?? 'Detail'),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: _data == null ? null : () { favs.toggle(_data!); },
          )
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _data == null
              ? const Center(child: Text('Tidak ditemukan', style: TextStyle(color: Colors.white)))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_data!['Poster'] != null && _data!['Poster'] != 'N/A')
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(imageUrl: _data!['Poster'], width: 120, height: 180, fit: BoxFit.cover),
                            ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_data!['Title'] ?? '-', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 6),
                                Text('${_data!['Year']} • ${_data!['Runtime']}', style: const TextStyle(color: Colors.white70)),
                                const SizedBox(height: 6),
                                Text(_data!['Genre'] ?? '', style: const TextStyle(color: Colors.white70)),
                              ],
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text('Sinopsis', style: TextStyle(color: Colors.red.shade400, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(_data!['Plot'] ?? '-', style: const TextStyle(color: Colors.white)),
                      const SizedBox(height: 16),
                      Text('Pemeran', style: TextStyle(color: Colors.red.shade400, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(_data!['Actors'] ?? '-', style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
    );
  }
}
