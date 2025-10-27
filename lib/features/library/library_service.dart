import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../media/media_model.dart';

class LibraryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? _userId = FirebaseAuth.instance.currentUser?.uid;

  Stream<List<MediaItem>> getWatchlist() {
    if (_userId == null) return Stream.value([]);
    
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('watchlist')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MediaItem.fromJson(doc.data()))
            .toList());
  }

  Stream<List<MediaItem>> getWatched() {
    if (_userId == null) return Stream.value([]);
    
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('watched')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => MediaItem.fromJson(doc.data()))
            .toList());
  }

  Future<void> addToWatchlist(MediaItem media) async {
    if (_userId == null) return;
    
    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('watchlist')
        .doc(media.id.toString())
        .set(media.toJson());
  }

  Future<void> moveToWatched(MediaItem media) async {
    if (_userId == null) return;
    
    final batch = _firestore.batch();
    
    // Remove from watchlist
    final watchlistRef = _firestore
        .collection('users')
        .doc(_userId)
        .collection('watchlist')
        .doc(media.id.toString());
    batch.delete(watchlistRef);
    
    // Add to watched
    final watchedRef = _firestore
        .collection('users')
        .doc(_userId)
        .collection('watched')
        .doc(media.id.toString());
    batch.set(watchedRef, {
      ...media.toJson(),
      'watchedAt': FieldValue.serverTimestamp(),
    });
    
    await batch.commit();
  }

  Future<void> removeFromLibrary(MediaItem media) async {
    if (_userId == null) return;
    
    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('watchlist')
        .doc(media.id.toString())
        .delete();
    
    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('watched')
        .doc(media.id.toString())
        .delete();
  }
}

// Add toJson method to MediaItem class
extension MediaItemSerialization on MediaItem {
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
      'releaseDate': releaseDate?.toIso8601String(),
      'voteAverage': voteAverage,
      'genreIds': genreIds,
      'type': type,
      'isInWatchlist': isInWatchlist,
      'isWatched': isWatched,
    };
  }
}