import 'dart:math';

import '../models/board.dart';
import '../models/block_shape.dart';
import '../constants/block_shapes.dart';

class GameController {
  final Board board = Board();

  int score = 0;

  final Random random = Random();

  late List<BlockShape> currentBlocks;

  GameController() {
    generateBlocks();
  }

  void generateBlocks() {
    currentBlocks = List.generate(
      3,
      (_) =>
          BlockShapes.allShapes[random.nextInt(BlockShapes.allShapes.length)],
    );
  }

  void replaceBlock(int index) {
    currentBlocks[index] =
        BlockShapes.allShapes[random.nextInt(BlockShapes.allShapes.length)];
  }

  bool canPlaceBlock(BlockShape block, int row, int col) {
    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] == 1) {
          int newRow = row + i;
          int newCol = col + j;

          if (newRow >= Board.rows || newCol >= Board.cols) {
            return false;
          }

          if (board.grid[newRow][newCol] == 1) {
            return false;
          }
        }
      }
    }

    return true;
  }

  bool placeBlock(BlockShape block, int row, int col) {
    if (!canPlaceBlock(block, row, col)) {
      return false;
    }

    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] == 1) {
          board.grid[row + i][col + j] = 1;
        }
      }
    }
    clearCompletedLines();
    return true;
  }

  void clearCompletedLines() {
    List<int> completedRows = [];
    List<int> completedCols = [];

    // Check rows
    for (int row = 0; row < Board.rows; row++) {
      bool full = true;

      for (int col = 0; col < Board.cols; col++) {
        if (board.grid[row][col] == 0) {
          full = false;
          break;
        }
      }

      if (full) {
        completedRows.add(row);
      }
    }

    // Check columns
    for (int col = 0; col < Board.cols; col++) {
      bool full = true;

      for (int row = 0; row < Board.rows; row++) {
        if (board.grid[row][col] == 0) {
          full = false;
          break;
        }
      }

      if (full) {
        completedCols.add(col);
      }
    }

    // Clear rows
    for (int row in completedRows) {
      for (int col = 0; col < Board.cols; col++) {
        board.grid[row][col] = 0;
      }
    }

    // Clear columns
    for (int col in completedCols) {
      for (int row = 0; row < Board.rows; row++) {
        board.grid[row][col] = 0;
      }
    }

    // Update score
    score += (completedRows.length + completedCols.length) * 100;
  }

  void clearHighlights() {
    for (int r = 0; r < Board.rows; r++) {
      for (int c = 0; c < Board.cols; c++) {
        board.highlightGrid[r][c] = false;
      }
    }
  }

  void showPreview(BlockShape block, int row, int col) {
    clearHighlights();

    if (!canPlaceBlock(block, row, col)) {
      return;
    }

    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] == 1) {
          board.highlightGrid[row + i][col + j] = true;
        }
      }
    }
  }

  bool canPlaceAnywhere(BlockShape block) {
    for (int row = 0; row < Board.rows; row++) {
      for (int col = 0; col < Board.cols; col++) {
        if (canPlaceBlock(block, row, col)) {
          return true;
        }
      }
    }
    return false;
  }

  bool isGameOver() {
    for (final block in currentBlocks) {
      if (canPlaceAnywhere(block)) {
        return false;
      }
    }
    return true;
  }
}
