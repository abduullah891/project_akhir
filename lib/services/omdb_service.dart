import 'dart:convert';
import 'package:http/http.dart' as http;

class OmdbService {
  final String apiKey;
  OmdbService(this.apiKey);
  static String? lastError;
  static String? lastUrl;
  static String? lastRawBody;

  static const String _baseUrl = 'https://www.omdbapi.com/';

  Future<List<Map<String, dynamic>>> search(String query, {int page = 1, String type = 'movie'}) async {
    try {
      lastError = null;
      final uri = Uri.parse('$_baseUrl?apikey=$apiKey&s=$query&type=$type&page=$page');
      lastUrl = uri.toString();
      lastRawBody = null;
      final res = await http.get(uri).timeout(const Duration(seconds: 10));
      lastRawBody = res.body;
      if (res.statusCode != 200) {
        lastError = 'HTTP ${res.statusCode}';
        return [];
      }
      final data = json.decode(res.body) as Map<String, dynamic>;
      if (data['Response'] == 'True' && data['Search'] is List) {
        final list = (data['Search'] as List).cast<Map<String, dynamic>>();
        return list;
      }
      lastError = data['Error']?.toString();
    } catch (e) {
      lastError = e.toString();
    }
    return [];
  }

  Future<Map<String, dynamic>?> getById(String imdbId) async {
    try {
      lastError = null;
      final uri = Uri.parse('$_baseUrl?apikey=$apiKey&i=$imdbId&plot=full');
      lastUrl = uri.toString();
      lastRawBody = null;
      final res = await http.get(uri).timeout(const Duration(seconds: 10));
      lastRawBody = res.body;
      if (res.statusCode != 200) {
        lastError = 'HTTP ${res.statusCode}';
        return null;
      }
      final data = json.decode(res.body) as Map<String, dynamic>;
      if (data['Response'] == 'True') return data;
      lastError = data['Error']?.toString();
    } catch (e) {
      lastError = e.toString();
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> discover({String type = 'movie', String keyword = 'popular'}) async {
    return search(keyword);
  }
}
