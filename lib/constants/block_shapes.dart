import '../models/block_shape.dart';

class BlockShapes {
  static List<BlockShape> allShapes = [
    // Single Block
    BlockShape([
      [1],
    ]),

    // Two Horizontal
    BlockShape([
      [1, 1],
    ]),

    // Two Vertical
    BlockShape([
      [1],
      [1],
    ]),

    // Square
    BlockShape([
      [1, 1],
      [1, 1],
    ]),

    // Three Horizontal
    BlockShape([
      [1, 1, 1],
    ]),

    // Three Vertical
    BlockShape([
      [1],
      [1],
      [1],
    ]),

    // L Shape
    BlockShape([
      [1, 0],
      [1, 0],
      [1, 1],
    ]),

    // Reverse L
    BlockShape([
      [0, 1],
      [0, 1],
      [1, 1],
    ]),

    // T Shape
    BlockShape([
      [1, 1, 1],
      [0, 1, 0],
    ]),
  ];
}
