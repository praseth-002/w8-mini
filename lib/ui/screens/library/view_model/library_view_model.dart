import 'package:flutter/material.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  // List<Song>? _songs;
  AsyncValue<List<Song>> songsState = const AsyncValue.loading();

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    playerState.addListener(notifyListeners);

    // init
    _init();
  }

  // List<Song> get songs => _songs == null ? [] : _songs!;

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  void _init() async {
    // // 1 - Fetch songs
    // _songs = await songRepository.fetchSongs();
    songsState = const AsyncValue.loading();
    notifyListeners();

    try {
      final songs = await songRepository.fetchSongs();
      songsState = AsyncValue.data(songs);
    } catch (e) {
      songsState = AsyncValue.error(e);
    }

    // 2 - notify listeners
    notifyListeners();

  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  void start(Song song) => playerState.start(song);
  void stop(Song song) => playerState.stop();
}

class AsyncValue<T> {
  final T? data;
  final Object? error;
  final bool isLoading;

  const AsyncValue._({
    this.data,
    this.error,
    this.isLoading = false,
  });

  const AsyncValue.loading() : this._(isLoading: true);

  const AsyncValue.data(T data) : this._(data: data);

  const AsyncValue.error(Object error) : this._(error: error);
}

