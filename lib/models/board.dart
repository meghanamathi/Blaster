class Board {
  static const int rows = 8;
  static const int cols = 8;

  List<List<int>> grid = List.generate(rows, (_) => List.filled(cols, 0));
  List<List<bool>> highlightGrid = List.generate(
    rows,
    (_) => List.filled(cols, false),
  );
  bool canPlace(List<List<int>> shape, int row, int col) {
    for (int i = 0; i < shape.length; i++) {
      for (int j = 0; j < shape[i].length; j++) {
        if (shape[i][j] == 1) {
          int newRow = row + i;
          int newCol = col + j;

          if (newRow >= rows || newCol >= cols) {
            return false;
          }

          if (grid[newRow][newCol] == 1) {
            return false;
          }
        }
      }
    }

    return true;
  }

  void placeBlock(List<List<int>> shape, int row, int col) {
    for (int i = 0; i < shape.length; i++) {
      for (int j = 0; j < shape[i].length; j++) {
        if (shape[i][j] == 1) {
          grid[row + i][col + j] = 1;
        }
      }
    }
  }
}
