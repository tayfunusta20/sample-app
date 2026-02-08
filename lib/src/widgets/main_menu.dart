import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config.dart';
import '../game_state.dart';
import '../pong_game.dart';

class MainMenu extends StatelessWidget {
  final PongGame game;
  const MainMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF1A1A2E),
            Color(0xFF16213E),
            Color(0xFF0F3460),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'PONG',
              style: GoogleFonts.orbitron(
                fontSize: 72,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 12,
                shadows: [
                  const Shadow(color: player1Color, blurRadius: 30),
                  const Shadow(color: player2Color, blurRadius: 60),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'FLUTTER EDITION',
              style: GoogleFonts.orbitron(
                fontSize: 16,
                color: Colors.white54,
                letterSpacing: 8,
              ),
            ),
            const SizedBox(height: 80),
            ElevatedButton(
              onPressed: () {
                game.playState = PlayState.modeSelect;
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: player1Color.withValues(alpha: 0.2),
                foregroundColor: player1Color,
                padding:
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: const BorderSide(color: player1Color, width: 2),
                ),
              ),
              child: Text(
                'PLAY',
                style: GoogleFonts.orbitron(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
