import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'config.dart';
import 'game_state.dart';
import 'components/paddle.dart';
import 'components/ball.dart';
import 'components/play_area.dart';
import 'components/score_display.dart';

class PongGame extends FlameGame with HasCollisionDetection {
  GameMode gameMode = GameMode.singlePlayer;
  int scoreLeft = 0;
  int scoreRight = 0;
  String winner = '';
  double currentBallSpeed = initialBallSpeed;

  late Paddle leftPaddle;
  late Paddle rightPaddle;
  late Ball ball;
  late ScoreDisplay leftScoreDisplay;
  late ScoreDisplay rightScoreDisplay;

  PlayState _playState = PlayState.mainMenu;
  PlayState get playState => _playState;
  set playState(PlayState value) {
    overlays.remove(_playState.name);
    _playState = value;
    if (value != PlayState.playing) {
      overlays.add(value.name);
      pauseEngine();
    } else {
      resumeEngine();
    }
  }

  @override
  Future<void> onLoad() async {
    camera = CameraComponent.withFixedResolution(
      width: gameWidth,
      height: gameHeight,
    );
    camera.viewfinder.anchor = Anchor.topLeft;

    playState = PlayState.mainMenu;
  }

  void startGame(GameMode mode) {
    gameMode = mode;
    scoreLeft = 0;
    scoreRight = 0;
    currentBallSpeed = initialBallSpeed;

    world.removeAll(world.children);

    world.add(PlayArea());

    leftPaddle = Paddle(
      isLeftPaddle: true,
      color: player1Color,
      isAI: false,
    );
    rightPaddle = Paddle(
      isLeftPaddle: false,
      color: player2Color,
      isAI: mode == GameMode.singlePlayer,
    );
    world.addAll([leftPaddle, rightPaddle]);

    ball = Ball();
    world.add(ball);

    leftScoreDisplay = ScoreDisplay(isLeft: true);
    rightScoreDisplay = ScoreDisplay(isLeft: false);
    world.addAll([leftScoreDisplay, rightScoreDisplay]);

    world.add(TimerComponent(
      period: 1.0,
      repeat: true,
      onTick: _increaseBallSpeed,
    ));

    playState = PlayState.playing;
  }

  void _increaseBallSpeed() {
    if (currentBallSpeed < maxBallSpeed) {
      currentBallSpeed =
          (currentBallSpeed + ballSpeedIncrement).clamp(0, maxBallSpeed);
      ball.applyCurrentSpeed(currentBallSpeed);
    }
  }

  void scoreGoal({required bool scoredOnLeft}) {
    if (scoredOnLeft) {
      scoreRight++;
    } else {
      scoreLeft++;
    }

    leftScoreDisplay.updateScore(scoreLeft);
    rightScoreDisplay.updateScore(scoreRight);

    if (scoreLeft >= winningScore) {
      winner = gameMode == GameMode.twoPlayer ? 'Player 1' : 'You';
      playState = PlayState.gameOver;
      return;
    }
    if (scoreRight >= winningScore) {
      winner = gameMode == GameMode.twoPlayer ? 'Player 2' : 'AI';
      playState = PlayState.gameOver;
      return;
    }

    currentBallSpeed = initialBallSpeed;
    ball.reset(serveToLeft: scoredOnLeft);
  }

  @override
  Color backgroundColor() => bgColor;
}
