import 'package:flutter/material.dart';

import '../../controllers/game_controller.dart';
import '../../widgets/board_widget.dart';
import '../../widgets/block_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameController game = GameController();

  void showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Game Over"),
          content: Text("Score : ${game.score}"),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  game.board.grid = List.generate(8, (_) => List.filled(8, 0));

                  game.score = 0;
                  game.generateBlocks();
                });
              },
              child: const Text("Play Again"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(title: const Text("BLASTER"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Score : ${game.score}",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: BoardWidget(
                board: game.board,

                onHover: (row, col, block) {
                  setState(() {
                    game.showPreview(block.block, row, col);
                  });
                },

                onLeave: () {
                  setState(() {
                    game.clearHighlights();
                  });
                },

                onBlockDropped: (row, col, draggableBlock) {
                  setState(() {
                    bool placed = game.placeBlock(
                      draggableBlock.block,
                      row,
                      col,
                    );

                    if (placed) {
                      game.replaceBlock(draggableBlock.index);

                      if (game.isGameOver()) {
                        Future.delayed(const Duration(milliseconds: 300), () {
                          showGameOverDialog();
                        });
                      }
                    }

                    game.clearHighlights();
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 120,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  BlockWidget(block: game.currentBlocks[0], index: 0),

                  BlockWidget(block: game.currentBlocks[1], index: 1),

                  BlockWidget(block: game.currentBlocks[2], index: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
