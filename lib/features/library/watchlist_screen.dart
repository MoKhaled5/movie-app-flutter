import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'library_service.dart';
import '../media/media_card.dart';
import '../media/media_model.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final libraryService = Provider.of<LibraryService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            PhosphorIcon(
              PhosphorIcons.bookmarkSimple(PhosphorIconsStyle.fill),
              color: const Color(0xFF00E5FF),
              size: 26,
            ),
            const SizedBox(width: 12),
            const Text(
              'Watchlist',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: StreamBuilder<List<MediaItem>>(
        stream: libraryService.getWatchlist(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          
          final watchlist = snapshot.data ?? [];
          
          if (watchlist.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PhosphorIcon(
                    PhosphorIcons.bookmarkSimple(PhosphorIconsStyle.regular),
                    size: 80,
                    color: const Color(0xFF6B7088),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your watchlist is empty',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add movies from the Search tab',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }
          
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.7,
            ),
            itemCount: watchlist.length,
            itemBuilder: (context, index) {
              final media = watchlist[index];
              return MediaCard(
                media: media,
                onMarkAsWatched: () => libraryService.moveToWatched(media),
              );
            },
          );
        },
      ),
    );
  }
}