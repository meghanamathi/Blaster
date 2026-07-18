import 'package:flutter/material.dart';

import '../models/board.dart';
import '../models/draggable_block.dart';
import 'cell_widget.dart';

class BoardWidget extends StatelessWidget {
  final Board board;
  final Function(int row, int col, DraggableBlock block) onBlockDropped;
  final Function(int row, int col, DraggableBlock block)? onHover;
  final VoidCallback? onLeave;

  const BoardWidget({
    super.key,
    required this.board,
    required this.onBlockDropped,
    this.onHover,
    this.onLeave,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: Board.rows * Board.cols,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: Board.cols,
        ),
        itemBuilder: (context, index) {
          final row = index ~/ Board.cols;
          final col = index % Board.cols;

          return DragTarget<DraggableBlock>(
            onWillAcceptWithDetails: (details) {
              if (onHover != null) {
                onHover!(row, col, details.data);
              }
              return true;
            },
            onLeave: (_) {
              if (onLeave != null) {
                onLeave!();
              }
            },
            onAcceptWithDetails: (details) {
              onBlockDropped(row, col, details.data);

              if (onLeave != null) {
                onLeave!();
              }
            },
            builder: (context, candidateData, rejectedData) {
              return CellWidget(
                isFilled: board.grid[row][col] == 1,
                isHighlighted: board.highlightGrid[row][col],
              );
            },
          );
        },
      ),
    );
  }
}
