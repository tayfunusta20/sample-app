import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../config.dart';

class ScoreDisplay extends TextComponent {
  final bool isLeft;

  ScoreDisplay({required this.isLeft})
      : super(
          text: '0',
          anchor: Anchor.center,
          position: Vector2(
            isLeft ? gameWidth * 0.25 : gameWidth * 0.75,
            gameHeight * 0.08,
          ),
          textRenderer: TextPaint(
            style: const TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.bold,
              color: scoreColor,
              fontFamily: 'monospace',
            ),
          ),
        );

  void updateScore(int score) {
    text = score.toString();
  }
}
