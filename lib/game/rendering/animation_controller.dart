import 'dart:math' as math;

class AnimationController {
  const AnimationController();

  double pulse(
    double elapsed, {
    double speed = 1,
    double min = 0.7,
    double max = 1,
  }) {
    final value = math.sin(elapsed * speed);
    return ((value + 1) / 2) * (max - min) + min;
  }
}
