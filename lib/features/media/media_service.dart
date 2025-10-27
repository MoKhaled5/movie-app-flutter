import 'dart:convert';
import 'package:http/http.dart' as http;
import 'media_model.dart';
import '../../utils/constants.dart';

class MediaService {
  Future<List<MediaItem>> searchMedia(String query) async {
    if (query.isEmpty) return [];

    final response = await http.get(
      Uri.parse(
        '${AppConstants.tmdbBaseUrl}/search/multi?api_key=${AppConstants.tmdbApiKey}&query=$query&page=1',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      
      return results
          .where((item) => item['media_type'] == 'movie' || item['media_type'] == 'tv')
          .map((item) => MediaItem.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load media');
    }
  }

  Future<MediaItem> getMediaDetails(int id, String type) async {
    final response = await http.get(
      Uri.parse(
        '${AppConstants.tmdbBaseUrl}/$type/$id?api_key=${AppConstants.tmdbApiKey}',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MediaItem.fromJson(data);
    } else {
      throw Exception('Failed to load media details');
    }
  }

  Future<List<MediaItem>> getTrendingMovies() async {
    final response = await http.get(
      Uri.parse(
        '${AppConstants.tmdbBaseUrl}/trending/movie/week?api_key=${AppConstants.tmdbApiKey}',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((item) => MediaItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load trending movies');
    }
  }

  Future<List<MediaItem>> getPopularMovies() async {
    final response = await http.get(
      Uri.parse(
        '${AppConstants.tmdbBaseUrl}/movie/popular?api_key=${AppConstants.tmdbApiKey}&page=1',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((item) => MediaItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load popular movies');
    }
  }

  Future<List<MediaItem>> getTrendingTVShows() async {
    final response = await http.get(
      Uri.parse(
        '${AppConstants.tmdbBaseUrl}/trending/tv/week?api_key=${AppConstants.tmdbApiKey}',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((item) => MediaItem.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load trending TV shows');
    }
  }
}