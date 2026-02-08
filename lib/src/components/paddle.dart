import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config.dart';
import '../pong_game.dart';

class Paddle extends RectangleComponent
    with CollisionCallbacks, HasGameReference<PongGame> {
  final bool isLeftPaddle;
  final bool isAI;

  Paddle({
    required this.isLeftPaddle,
    required Color color,
    required this.isAI,
  }) : super(
          size: Vector2(paddleWidth, paddleHeight),
          anchor: Anchor.center,
          paint: Paint()..color = color,
        );

  @override
  Future<void> onLoad() async {
    final xPos = isLeftPaddle ? paddleMargin : gameWidth - paddleMargin;
    position = Vector2(xPos, gameHeight / 2);
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    final rrect = RRect.fromRectAndRadius(
      size.toRect(),
      const Radius.circular(paddleCornerRadius),
    );
    canvas.drawRRect(rrect, paint);
  }

  void moveUp(double dt) {
    final topLimit = wallThickness + size.y / 2;
    position.y -= paddleSpeed * dt;
    if (position.y < topLimit) position.y = topLimit;
  }

  void moveDown(double dt) {
    final bottomLimit = gameHeight - wallThickness - size.y / 2;
    position.y += paddleSpeed * dt;
    if (position.y > bottomLimit) position.y = bottomLimit;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isAI) return;
    _runAI(dt);
  }

  void _runAI(double dt) {
    final ballY = game.ball.position.y;
    final paddleY = position.y;

    const deadZone = 15.0;
    const aiSpeedFactor = 0.85;

    if (ballY < paddleY - deadZone) {
      position.y -= paddleSpeed * aiSpeedFactor * dt;
    } else if (ballY > paddleY + deadZone) {
      position.y += paddleSpeed * aiSpeedFactor * dt;
    }

    final topLimit = wallThickness + size.y / 2;
    final bottomLimit = gameHeight - wallThickness - size.y / 2;
    position.y = position.y.clamp(topLimit, bottomLimit);
  }
}
