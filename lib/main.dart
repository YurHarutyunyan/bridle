import 'package:flutter/material.dart';
import 'game.dart';
import 'tile.dart';




void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          
          title:Align(
            alignment: Alignment.center,
            child: Text('Birdle'),
            )
        ),
        body: Center(
          child:GamePage()
          // child:Row(children: [
          //   Tile('A', HitType.hit),
          //   Tile("A",HitType.miss),
          //   Tile('A',HitType.partial),
          // ])
    
          ),
      ),
    );
  }
}

class GamePage extends StatelessWidget {
  GamePage({super.key});
  // This manages game logic, and is out of scope for this lesson.
  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          for (var guess in _game.guesses)
            Row(
                spacing: 5.0,
                children: [
                    for(var guess in _game.guesses)
                        Row(
                          spacing: 5.0,
                          children: [
                            for(var letter in guess)
                              Tile(letter.char,letter.type)
                          ],
                        )
                ]
            ),
        ],
      ),
    );
  }
}