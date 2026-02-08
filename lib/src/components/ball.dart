import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config.dart';
import '../pong_game.dart';
import 'paddle.dart';

class Ball extends CircleComponent
    with CollisionCallbacks, HasGameReference<PongGame> {
  Vector2 velocity = Vector2.zero();
  final Random _random = Random();

  Ball()
      : super(
          radius: ballRadius,
          anchor: Anchor.center,
          paint: Paint()..color = ballColor,
        );

  @override
  Future<void> onLoad() async {
    super.onLoad();
    add(CircleHitbox());
    reset(serveToLeft: _random.nextBool());
  }

  void reset({required bool serveToLeft}) {
    position = Vector2(gameWidth / 2, gameHeight / 2);

    final angle = (_random.nextDouble() * pi / 3) - (pi / 6);
    final direction = serveToLeft ? -1.0 : 1.0;

    velocity = Vector2(
      cos(angle) * direction,
      sin(angle),
    ).normalized() * initialBallSpeed;
  }

  void applyCurrentSpeed(double speed) {
    if (velocity.length > 0) {
      velocity = velocity.normalized() * speed;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    position += velocity * dt;

    if (position.x < -ballRadius * 2) {
      game.scoreGoal(scoredOnLeft: true);
    } else if (position.x > gameWidth + ballRadius * 2) {
      game.scoreGoal(scoredOnLeft: false);
    }
  }

  @override
  void onCollisionStart(
      Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Paddle) {
      _bounceOffPaddle(other);
    } else {
      velocity.y = -velocity.y;
    }
  }

  void _bounceOffPaddle(Paddle paddle) {
    velocity.x = -velocity.x;

    final hitOffset =
        (position.y - paddle.position.y) / (paddleHeight / 2);
    velocity.y = hitOffset * velocity.length * 0.6;

    final newSpeed =
        (game.currentBallSpeed + ballSpeedBounceBoost).clamp(0.0, maxBallSpeed);
    game.currentBallSpeed = newSpeed;
    velocity = velocity.normalized() * newSpeed;

    if (paddle.isLeftPaddle) {
      position.x = paddle.position.x + paddleWidth / 2 + ballRadius + 1;
    } else {
      position.x = paddle.position.x - paddleWidth / 2 - ballRadius - 1;
    }
  }
}
