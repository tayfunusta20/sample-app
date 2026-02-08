import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

import '../config.dart';
import '../game_state.dart';
import '../pong_game.dart';

class PlayArea extends RectangleComponent
    with DragCallbacks, HasGameReference<PongGame> {
  final Map<int, _InputZone> _activeInputs = {};

  PlayArea()
      : super(
          position: Vector2.zero(),
          size: Vector2(gameWidth, gameHeight),
          paint: Paint()..color = const Color(0x00000000),
        );

  @override
  Future<void> onLoad() async {
    // Top wall
    add(_Wall(
      position: Vector2.zero(),
      size: Vector2(gameWidth, wallThickness),
    ));

    // Bottom wall
    add(_Wall(
      position: Vector2(0, gameHeight - wallThickness),
      size: Vector2(gameWidth, wallThickness),
    ));

    // Center dashed line
    add(_CenterLine());
  }

  @override
  void onDragStart(DragStartEvent event) {
    super.onDragStart(event);
    final pos = event.localPosition;
    final isLeft = pos.x < gameWidth / 2;
    final isTop = pos.y < gameHeight / 2;

    _InputZone zone;
    if (isLeft && isTop) {
      zone = _InputZone.leftUp;
    } else if (isLeft) {
      zone = _InputZone.leftDown;
    } else if (isTop) {
      zone = _InputZone.rightUp;
    } else {
      zone = _InputZone.rightDown;
    }

    _activeInputs[event.pointerId] = zone;
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    _activeInputs.remove(event.pointerId);
  }

  @override
  void onDragCancel(DragCancelEvent event) {
    super.onDragCancel(event);
    _activeInputs.remove(event.pointerId);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (game.playState != PlayState.playing) return;

    for (final zone in _activeInputs.values) {
      switch (zone) {
        case _InputZone.leftUp:
          game.leftPaddle.moveUp(dt);
        case _InputZone.leftDown:
          game.leftPaddle.moveDown(dt);
        case _InputZone.rightUp:
          if (game.gameMode == GameMode.twoPlayer) {
            game.rightPaddle.moveUp(dt);
          }
        case _InputZone.rightDown:
          if (game.gameMode == GameMode.twoPlayer) {
            game.rightPaddle.moveDown(dt);
          }
      }
    }
  }
}

enum _InputZone { leftUp, leftDown, rightUp, rightDown }

class _Wall extends RectangleComponent with CollisionCallbacks {
  _Wall({required super.position, required super.size})
      : super(
          paint: Paint()..color = wallColor,
          children: [RectangleHitbox()],
        );
}

class _CenterLine extends PositionComponent {
  _CenterLine()
      : super(
          position: Vector2(gameWidth / 2, 0),
          size: Vector2(2, gameHeight),
        );

  @override
  void render(Canvas canvas) {
    final linePaint = Paint()
      ..color = courtLineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashHeight = 20.0;
    const gapHeight = 15.0;
    double y = 0;
    while (y < gameHeight) {
      canvas.drawLine(
        Offset(0, y),
        Offset(0, y + dashHeight),
        linePaint,
      );
      y += dashHeight + gapHeight;
    }
  }
}
