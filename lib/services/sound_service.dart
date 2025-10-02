import 'package:audioplayers/audioplayers.dart';

class SoundService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playSuccess() async {
    await _player.play(AssetSource("success.mp3"));
  }

  Future<void> playFail() async {
    await _player.play(AssetSource("failure.mp3"));
  }
}
