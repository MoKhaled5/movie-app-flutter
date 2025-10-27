import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../media/media_service.dart';
import '../media/media_card.dart';
import '../media/media_model.dart';
import '../library/library_service.dart';
import '../../widgets/search_bar.dart' as custom;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final MediaService _mediaService = MediaService();
  List<MediaItem> _searchResults = [];
  bool _isLoading = false;

  void _searchMedia(String query) async {
    if (query.isEmpty) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final results = await _mediaService.searchMedia(query);
      setState(() => _searchResults = results);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Search failed: $e')),
        );
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchResults = []);
  }

  @override
  Widget build(BuildContext context) {
    final libraryService = Provider.of<LibraryService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            PhosphorIcon(
              PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.bold),
              color: const Color(0xFF00E5FF),
              size: 26,
            ),
            const SizedBox(width: 12),
            const Text(
              'Search',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            custom.CustomSearchBar(
              controller: _searchController,
              onClear: _clearSearch,
              onChanged: (query) => _searchMedia(query),
            ),
            const SizedBox(height: 16),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _searchResults.isEmpty
                    ? Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              PhosphorIcon(
                                PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.regular),
                                size: 80,
                                color: const Color(0xFF6B7088),
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Search for movies and TV shows',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Type in the search box above',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.7,
                          ),
                          itemCount: _searchResults.length,
                          itemBuilder: (context, index) {
                            final media = _searchResults[index];
                            return MediaCard(
                              media: media,
                              onAddToWatchlist: () =>
                                  libraryService.addToWatchlist(media),
                            );
                          },
                        ),
                      ),
          ],
        ),
      ),
    );
  }
}