import 'package:flame/components.dart';
import 'package:material_ui/material_ui.dart';
import 'package:muscles_builder/components/rounded_rectangle_component.dart';
import 'package:muscles_builder/theme/muscles_builder_theme.dart';

class VaccineTimerBarComponent extends PositionComponent {
  final double totalTime;

  double elapsed = 0;

  late RoundedRectangleComponent backgroundBar;
  late RoundedRectangleComponent foregroundBar;

  VaccineTimerBarComponent({
    required this.totalTime,
    required Vector2 size,
    required this.target,
    required this.gameTheme,
  }) : super(
          size: size,
          position: _positionAbove(target, size),
        );

  /// The component the bar floats above (the vaccinated player).
  final PositionComponent target;

  static Vector2 _positionAbove(PositionComponent target, Vector2 size) {
    return Vector2(
      target.position.x - size.x / 2,
      target.position.y - target.size.y / 2 - size.y - 12,
    );
  }

  MusclesBuilderTheme gameTheme;

  @override
  Future<void> onLoad() async {
    super.onLoad();

    // Background (gray)
    backgroundBar = RoundedRectangleComponent(
      size: size,
      borderRadius: 4,
      paint: Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..style = PaintingStyle.fill,
    );

    // Foreground (green) – represents remaining time
    foregroundBar = RoundedRectangleComponent(
      size: Vector2(size.x, size.y),
      borderRadius: 4,
      paint: Paint()
        ..color = const Color(0xFF12D18E)
        ..style = PaintingStyle.fill,
    );

    add(backgroundBar);
    add(foregroundBar);
  }

  @override
  void update(double dt) {
    super.update(dt);
    position = _positionAbove(target, size);
    if (elapsed < totalTime) {
      elapsed += dt;
      double progress = (totalTime - elapsed) / totalTime;
      foregroundBar.size.x = size.x * progress;
    } else {
      foregroundBar.size.x = 0; // finished
      removeFromParent();
    }
  }
}
