import 'package:flutter/material.dart';
import 'package:xo_game/pages/game_board_screen.dart';
import 'package:xo_game/pages/welcome_screen.dart';

void main() {
  runApp(XOGame());
}

class XOGame extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        GameBoardScreen.routeName: (_) => GameBoardScreen(),
        WelcomeScreen.routeName: (_) => WelcomeScreen(),
      },
      initialRoute: WelcomeScreen.routeName,
    );
  }
}
