import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final List<AudioPlayer> _players = [];
  final int _maxPlayers = 10;

  /// Play sound from asset
  Future<void> playAsset(String assetPath) async {
    final player = await _getAvailablePlayer();
    await player.play(AssetSource(assetPath));
  }

  /// Play sound from URL
  Future<void> playUrl(String url) async {
    final player = await _getAvailablePlayer();
    await player.play(UrlSource(url));
  }

  /// Play sound from local file
  Future<void> playFile(String filePath) async {
    final player = await _getAvailablePlayer();
    await player.play(DeviceFileSource(filePath));
  }

  /// Get an available audio player or create a new one
  Future<AudioPlayer> _getAvailablePlayer() async {
    // Try to find a player that's not currently playing
    for (var player in _players) {
      final state = await player.getCurrentPosition();
      if (state == null || state == Duration.zero) {
        return player;
      }
    }

    // Create a new player if we haven't reached the max
    if (_players.length < _maxPlayers) {
      final player = AudioPlayer();
      _players.add(player);
      return player;
    }

    // Reuse the first player if we've reached the max
    await _players.first.stop();
    return _players.first;
  }

  /// Stop all currently playing sounds
  Future<void> stopAll() async {
    for (var player in _players) {
      await player.stop();
    }
  }

  /// Pause all currently playing sounds
  Future<void> pauseAll() async {
    for (var player in _players) {
      await player.pause();
    }
  }

  /// Resume all paused sounds
  Future<void> resumeAll() async {
    for (var player in _players) {
      await player.resume();
    }
  }

  /// Set volume for all players (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    for (var player in _players) {
      await player.setVolume(volume);
    }
  }

  /// Dispose all audio players
  void dispose() {
    for (var player in _players) {
      player.dispose();
    }
    _players.clear();
  }
}