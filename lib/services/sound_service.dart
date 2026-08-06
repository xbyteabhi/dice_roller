import 'package:audioplayers/audioplayers.dart';

class SoundService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playDiceRoll() async {

    await _player.play(AssetSource("sounds/dice_roll.mp3"));

  }
}
