import 'package:flutter/material.dart';

import '../models/block_shape.dart';
import '../models/draggable_block.dart';

class BlockWidget extends StatelessWidget {
  final BlockShape block;
  final int index;

  const BlockWidget({super.key, required this.block, required this.index});

  @override
  Widget build(BuildContext context) {
    return Draggable<DraggableBlock>(
      data: DraggableBlock(index: index, block: block),

      feedback: Material(color: Colors.transparent, child: _buildBlock()),

      childWhenDragging: Opacity(opacity: 0.3, child: _buildBlock()),

      child: _buildBlock(),
    );
  }

  Widget _buildBlock() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: block.shape.map((row) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: row.map((cell) {
            return Container(
              width: 22,
              height: 22,
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: cell == 1 ? Colors.blue : Colors.transparent,
                borderRadius: BorderRadius.circular(5),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}
