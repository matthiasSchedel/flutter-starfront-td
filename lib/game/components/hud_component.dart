import 'package:flame/components.dart';

class HudComponent extends Component {
  HudComponent({required this.lives, required this.gold, required this.wave});

  int lives;
  int gold;
  int wave;

  void updateValues({
    required int lives,
    required int gold,
    required int wave,
  }) {
    this.lives = lives;
    this.gold = gold;
    this.wave = wave;
  }
}
