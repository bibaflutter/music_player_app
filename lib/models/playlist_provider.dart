import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:music_player_app/models/song.dart';

class PlaylistProvider extends ChangeNotifier {

  // PLAYLIST OF SONGS

  final List<Song> _playlist = [

    // song 1
    Song(
      songName: 'Loser',
      artistName: 'TameImpala',
      albimArtImagePath: 'assets/images/loser.png',
      audioPath: 'audio/Tame_Impala_-_Loser_(mp3.pm).mp3',
    ),

    // song 2
    Song(
      songName: 'Dracula',
      artistName: 'Tame Impala',
      albimArtImagePath: 'assets/images/dracula.png',
      audioPath: 'audio/tame_impala-dracula.mp3',
    ),

    // song 3
    Song(
      songName: 'Where is my mind?',
      artistName: 'Pixies',
      albimArtImagePath: 'assets/images/where_is_my_mind.png',
      audioPath: 'audio/fight_club_45. Where Is My Mind (The Pixies).mp3',
    ),
  ];

  // current song playing index
  int? _currentSongIndex;

  // AUDIO PLAYER

  final AudioPlayer _audioPlayer = AudioPlayer();

  // durations
  Duration _currentDuration = Duration.zero;
  Duration _totalDuration = Duration.zero;

  // initially not playing
  bool _isPlaying = false;

  // constructor
  PlaylistProvider() {
    listenToDuration();
  }

  // play the song
  Future<void> play() async {
    if (_currentSongIndex == null) return;

    final String path = _playlist[_currentSongIndex!].audioPath;

    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(path));

    _isPlaying = true;
    notifyListeners();
  }

  // pause current song
  Future<void> pause() async {
    await _audioPlayer.pause();

    _isPlaying = false;
    notifyListeners();
  }

  // resume playing
  Future<void> resume() async {
    await _audioPlayer.resume();

    _isPlaying = true;
    notifyListeners();
  }

  // pause or resume
  void pauseOrResume() {
    if (_isPlaying) {
      pause();
    } else {
      resume();
    }
  }

  // seek to a specific position in the current song
  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  // play next song
  void playNextSong() {
    if (_currentSongIndex == null) return;

    if (_currentSongIndex! < _playlist.length - 1) {
      currentSongIndex = _currentSongIndex! + 1;
    } else {
      // loop back to the first song
      currentSongIndex = 0;
    }
  }

  // play previous song
  void playPreviousSong() {
    if (_currentSongIndex == null) return;

    // if more than 2 seconds have passed, restart current song
    if (_currentDuration.inSeconds > 2) {
      seek(Duration.zero);
    }

    // if within first 2 seconds, play previous song
    else {
      if (_currentSongIndex! > 0) {
        currentSongIndex = _currentSongIndex! - 1;
      } else {
        // if it's the first song, go to the last song
        currentSongIndex = _playlist.length - 1;
      }
    }
  }

  // listen to duration
  void listenToDuration() {

    // listen for total duration
    _audioPlayer.onDurationChanged.listen((newDuration) {
      _totalDuration = newDuration;
      notifyListeners();
    });

    // listen for current duration
    _audioPlayer.onPositionChanged.listen((newPosition) {
      _currentDuration = newPosition;
      notifyListeners();
    });

    // listen for song completion
    _audioPlayer.onPlayerComplete.listen((event) {
      playNextSong();
    });
  }

  // GETTERS

  List<Song> get playlist => _playlist;

  int? get currentSongIndex => _currentSongIndex;

  bool get isPlaying => _isPlaying;

  Duration get currentDuration => _currentDuration;

  Duration get totalDuration => _totalDuration;

  // SETTERS

  set currentSongIndex(int? newIndex) {

    if (newIndex == null || newIndex < 0 || newIndex >= _playlist.length) {
      return;
    }

    // update current song index
    _currentSongIndex = newIndex;

    // reset duration
    _currentDuration = Duration.zero;
    _totalDuration = Duration.zero;

    // play the song at the new index
    play();

    // update UI
    notifyListeners();
  }

  // dispose audio player
  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}