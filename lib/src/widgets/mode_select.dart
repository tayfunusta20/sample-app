import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../config.dart';
import '../game_state.dart';
import '../pong_game.dart';

class ModeSelect extends StatelessWidget {
  final PongGame game;
  const ModeSelect({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xE01A1A2E),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'SELECT MODE',
              style: GoogleFonts.orbitron(
                fontSize: 28,
                color: Colors.white,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 48),
            _ModeButton(
              icon: Icons.person,
              label: 'SINGLE PLAYER',
              subtitle: 'Play against AI',
              color: player1Color,
              onPressed: () => game.startGame(GameMode.singlePlayer),
            ),
            const SizedBox(height: 24),
            _ModeButton(
              icon: Icons.people,
              label: 'TWO PLAYERS',
              subtitle: 'Same device',
              color: player2Color,
              onPressed: () => game.startGame(GameMode.twoPlayer),
            ),
            const SizedBox(height: 48),
            TextButton(
              onPressed: () {
                game.playState = PlayState.mainMenu;
              },
              child: Text(
                'BACK',
                style: GoogleFonts.orbitron(
                  fontSize: 16,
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

class _ModeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onPressed;

  const _ModeButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withValues(alpha: 0.15),
          foregroundColor: color,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: color.withValues(alpha: 0.5), width: 1.5),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 32),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.orbitron(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.orbitron(
                    fontSize: 11,
                    color: Colors.white38,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
