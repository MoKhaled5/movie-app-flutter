import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../auth/auth_service.dart';
import '../media/media_service.dart';
import '../media/media_card.dart';
import '../media/media_model.dart';
import '../library/library_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MediaService _mediaService = MediaService();
  List<MediaItem> _trendingMovies = [];
  List<MediaItem> _popularMovies = [];
  List<MediaItem> _trendingTVShows = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    setState(() => _isLoading = true);

    try {
      final trending = await _mediaService.getTrendingMovies();
      final popular = await _mediaService.getPopularMovies();
      final tvShows = await _mediaService.getTrendingTVShows();

      setState(() {
        _trendingMovies = trending;
        _popularMovies = popular;
        _trendingTVShows = tvShows;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load content: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final libraryService = Provider.of<LibraryService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            PhosphorIcon(
              PhosphorIcons.filmSlate(PhosphorIconsStyle.duotone),
              color: const Color(0xFF00E5FF),
              size: 28,
            ),
            const SizedBox(width: 12),
            const Text(
              'CineList',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: PhosphorIcon(
              PhosphorIcons.signOut(PhosphorIconsStyle.regular),
              size: 22,
            ),
            tooltip: 'Logout',
            onPressed: () {
              final authService = Provider.of<AuthService>(context, listen: false);
              authService.signOut();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadContent,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSection(
                      'Trending Movies',
                      _trendingMovies,
                      libraryService,
                    ),
                    _buildSection(
                      'Popular Movies',
                      _popularMovies,
                      libraryService,
                    ),
                    _buildSection(
                      'Trending TV Shows',
                      _trendingTVShows,
                      libraryService,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSection(
    String title,
    List<MediaItem> items,
    LibraryService libraryService,
  ) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00E5FF), Color(0xFF7C4DFF)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final media = items[index];
              return SizedBox(
                width: 160,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: MediaCard(
                    media: media,
                    onAddToWatchlist: () => libraryService.addToWatchlist(media),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
