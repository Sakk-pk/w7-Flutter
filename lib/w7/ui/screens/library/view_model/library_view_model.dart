import 'package:flutter/material.dart';
import 'package:w7/w7/data/repositories/songs/song_repository.dart';
import 'package:w7/w7/model/songs/song.dart';
import 'package:w7/w7/ui/states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> songs = [];

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    songs = songRepository.fetchSongs();

    playerState.addListener(() {
      notifyListeners();
    });
  }

  void play(Song song) {
    playerState.start(song);
  }

  void stop() {
    playerState.stop();
  }

  bool isPlaying(Song song) {
    return playerState.currentSong == song;
  }
}
