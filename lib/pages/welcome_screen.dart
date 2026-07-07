import 'package:flutter/material.dart';
import 'package:xo_game/pages/symbol_selection_item.dart';

class WelcomeScreen extends StatelessWidget {
  static const String routeName = '/welcome';
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff00D2FF), Color(0xff3A7BD5)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height * 0.70,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/xo.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Text(
                'Tic-Tac-Toc',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: .w700,
                  color: Colors.white,
                ),
              ),
            ),
            Text(
              'Pick who goes first?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: .w500,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SymbolSelectionItem(symbol: 'x'),
                  SizedBox(width: 16),
                  SymbolSelectionItem(symbol: 'o'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
