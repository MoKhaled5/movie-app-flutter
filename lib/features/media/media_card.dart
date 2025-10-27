import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'media_model.dart';

class MediaCard extends StatelessWidget {
  final MediaItem media;
  final VoidCallback? onTap;
  final VoidCallback? onAddToWatchlist;
  final VoidCallback? onMarkAsWatched;

  const MediaCard({
    super.key,
    required this.media,
    this.onTap,
    this.onAddToWatchlist,
    this.onMarkAsWatched,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Poster Image
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: media.posterPath != null
                    ? Image.network(
                        media.posterUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Center(
                              child: PhosphorIcon(
                                PhosphorIcons.image(PhosphorIconsStyle.duotone),
                                size: 48,
                                color: Colors.grey,
                              ),
                            ),
                      )
                    : Center(
                        child: PhosphorIcon(
                          PhosphorIcons.filmSlate(PhosphorIconsStyle.duotone),
                          size: 48,
                          color: Colors.grey,
                        ),
                      ),
              ),
            ),
            // Content
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      media.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        letterSpacing: 0.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Text(
                        media.overview.isNotEmpty
                            ? media.overview
                            : 'No overview available',
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFFB0B8D4),
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PhosphorIcon(
                              PhosphorIcons.star(PhosphorIconsStyle.fill),
                              color: const Color(0xFFFFD700),
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              media.voteAverage.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (onAddToWatchlist != null)
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: onAddToWatchlist,
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: PhosphorIcon(
                                      PhosphorIcons.bookmarkSimple(
                                        media.isInWatchlist
                                            ? PhosphorIconsStyle.fill
                                            : PhosphorIconsStyle.regular,
                                      ),
                                      color: media.isInWatchlist
                                          ? const Color(0xFF00E5FF)
                                          : const Color(0xFF6B7088),
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            if (onMarkAsWatched != null)
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: onMarkAsWatched,
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: PhosphorIcon(
                                      PhosphorIcons.checkCircle(
                                        media.isWatched
                                            ? PhosphorIconsStyle.fill
                                            : PhosphorIconsStyle.regular,
                                      ),
                                      color: media.isWatched
                                          ? Colors.green
                                          : const Color(0xFF6B7088),
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}