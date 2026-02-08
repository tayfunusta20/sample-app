import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/pong_game.dart';
import 'src/game_state.dart';
import 'src/widgets/main_menu.dart';
import 'src/widgets/mode_select.dart';
import 'src/widgets/game_over_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const PongApp());
}

class PongApp extends StatelessWidget {
  const PongApp({super.key});

  @override
  Widget build(BuildContext context) {
    final game = PongGame();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        body: GameWidget<PongGame>(
          game: game,
          overlayBuilderMap: {
            PlayState.mainMenu.name: (context, game) =>
                MainMenu(game: game),
            PlayState.modeSelect.name: (context, game) =>
                ModeSelect(game: game),
            PlayState.gameOver.name: (context, game) =>
                GameOverScreen(game: game),
          },
        ),
      ),
    );
  }
}
