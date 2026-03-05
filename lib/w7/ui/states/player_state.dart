import 'package:flutter/widgets.dart';
import '../../model/songs/song.dart';

class PlayerState extends ChangeNotifier {
  Song? _currentSong;

  Song? get currentSong => _currentSong;

  bool get isPlaying => _currentSong != null;

  void start(Song song) {
    _currentSong = song;
    notifyListeners();
  }

  void stop() {
    _currentSong = null;
    notifyListeners();
  }
}
