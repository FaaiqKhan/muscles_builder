import 'package:flame/components.dart';
import 'package:flame/sprite.dart';
import 'package:muscles_builder/components/player_component.dart';
import 'package:muscles_builder/constants/globals.dart';

class PlayerAnimations {
  static const double _idleStepTime = 0.1;
  static const double _walkStepTime = 0.12;
  static const double _runStepTime = 0.05;

  /// Joystick magnitude (0-1) at or above which the player switches from
  /// its walk animation to its run animation.
  static const double _runSpeedThreshold = 0.6;

  final Map<Direction, SpriteAnimation> _idle;
  final Map<Direction, SpriteAnimation> _walk;
  final Map<Direction, SpriteAnimation> _run;

  Direction currentPlayerDirection = Direction.down;

  bool isPlayerInIdleState = true;

  PlayerAnimations({
    required Map<Direction, SpriteSheet> idleSheets,
    required Map<Direction, SpriteSheet> walkSheets,
    required Map<Direction, SpriteSheet> runSheets,
  })  : _idle = idleSheets.map(
          (direction, sheet) => MapEntry(direction, _raster(sheet, _idleStepTime)),
        ),
        _walk = walkSheets.map(
          (direction, sheet) => MapEntry(direction, _raster(sheet, _walkStepTime)),
        ),
        _run = runSheets.map(
          (direction, sheet) => MapEntry(direction, _raster(sheet, _runStepTime)),
        );

  /// Reads every populated frame of [sheet] in raster order (top-left to
  /// bottom-right) into a looping animation.
  static SpriteAnimation _raster(SpriteSheet sheet, double stepTime) {
    final frames = List<Sprite>.generate(
      Globals.playerSpriteSheetFrameCount,
      sheet.getSpriteById,
    );
    return SpriteAnimation.spriteList(frames, stepTime: stepTime);
  }

  SpriteAnimation updateDirection(
    JoystickDirection joystickDirection, {
    required double speed,
  }) {
    if (joystickDirection == JoystickDirection.idle) {
      isPlayerInIdleState = true;
      return idleAnimation(currentPlayerDirection);
    }

    isPlayerInIdleState = false;
    currentPlayerDirection = _toDirection(joystickDirection);

    final animationsForSpeed = speed >= _runSpeedThreshold ? _run : _walk;
    return animationsForSpeed[currentPlayerDirection]!;
  }

  SpriteAnimation idleAnimation(Direction direction) => _idle[direction]!;

  Direction _toDirection(JoystickDirection joystickDirection) {
    switch (joystickDirection) {
      case JoystickDirection.up:
        return Direction.up;
      case JoystickDirection.upLeft:
        return Direction.upLeft;
      case JoystickDirection.upRight:
        return Direction.upRight;
      case JoystickDirection.right:
        return Direction.right;
      case JoystickDirection.down:
        return Direction.down;
      case JoystickDirection.downRight:
        return Direction.downRight;
      case JoystickDirection.downLeft:
        return Direction.downLeft;
      case JoystickDirection.left:
        return Direction.left;
      case JoystickDirection.idle:
        return currentPlayerDirection;
    }
  }
}
