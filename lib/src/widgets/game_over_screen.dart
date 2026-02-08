import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config.dart';
import '../game_state.dart';
import '../pong_game.dart';

class GameOverScreen extends StatelessWidget {
  final PongGame game;
  const GameOverScreen({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final winnerColor = (game.winner == 'Player 1' || game.winner == 'You')
        ? player1Color
        : player2Color;

    return Container(
      color: const Color(0xE01A1A2E),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              size: 80,
              color: ballColor,
            ),
            const SizedBox(height: 24),
            Text(
              '${game.winner} wins!',
              style: GoogleFonts.orbitron(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: winnerColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${game.scoreLeft} - ${game.scoreRight}',
              style: GoogleFonts.orbitron(
                fontSize: 48,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => game.startGame(game.gameMode),
              style: ElevatedButton.styleFrom(
                backgroundColor: winnerColor.withValues(alpha: 0.2),
                foregroundColor: winnerColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: BorderSide(color: winnerColor, width: 2),
                ),
              ),
              child: Text(
                'REMATCH',
                style: GoogleFonts.orbitron(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                game.playState = PlayState.mainMenu;
              },
              child: Text(
                'MAIN MENU',
                style: GoogleFonts.orbitron(
                  fontSize: 14,
                  color: Colors.white38,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
