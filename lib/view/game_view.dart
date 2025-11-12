import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/game_controller.dart';
import '../models/cell.dart';
import '../models/level.dart';
import '../models/block.dart';

class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF4BBA3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEF8F78),
        title: const Text('Push & Pull Blocks'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _Grid(level: game.level, controller: game),
            const SizedBox(height: 20),
            Text(
              game.isLevelComplete
                  ? 'Level Complete!'
                  : 'press any block to activate it',
              style: const TextStyle(fontSize: 18,),
            ),
          ],
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final Level level;
  final GameController controller;
  const _Grid({required this.level, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5B19A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int y = 0; y < level.height; y++)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int x = 0; x < level.width; x++)
                  _CellView(
                    cell: level.grid[y][x],
                    onTap: () => controller.activateBlock(x, y),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _CellView extends StatelessWidget {
  final Cell cell;
  final VoidCallback onTap;
  const _CellView({required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const double size = 64;
    return GestureDetector(
      onTap: cell.block != null ? onTap : null,
      child: Container(
        margin: const EdgeInsets.all(4),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: cell.block != null
              ? (cell.block!.up == DirectionType.pull ||
                        cell.block!.down == DirectionType.pull ||
                        cell.block!.left == DirectionType.pull ||
                        cell.block!.right == DirectionType.pull
                    ? Colors.red[400]
                    : Colors.blue[400])
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: cell.isTarget ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            // إذا لا يوجد بلوك، اعرض دائرة فارغة وسط الخلية
            if (cell.block == null)
              Center(
                child: Container(
                  width: 28, // يمكنك تغيير الحجم حسب رغبتك
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey[400]!, // لون الدائرة الفارغة
                      width: 2,
                    ),
                  ),
                ),
              ),
            if (cell.block != null) _BlockDirections(block: cell.block!),
          ],
        ),
      ),
    );
  }
}

class _BlockDirections extends StatelessWidget {
  final Block block;
  const _BlockDirections({required this.block});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (block.up != DirectionType.none)
          Align(
            alignment: Alignment.topCenter,
            child: _Arrow(direction: AxisDirection.up, type: block.up),
          ),
        if (block.down != DirectionType.none)
          Align(
            alignment: Alignment.bottomCenter,
            child: _Arrow(direction: AxisDirection.down, type: block.down),
          ),
        if (block.left != DirectionType.none)
          Align(
            alignment: Alignment.centerLeft,
            child: _Arrow(direction: AxisDirection.left, type: block.left),
          ),
        if (block.right != DirectionType.none)
          Align(
            alignment: Alignment.centerRight,
            child: _Arrow(direction: AxisDirection.right, type: block.right),
          ),
        Center(
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _Arrow extends StatelessWidget {
  final AxisDirection direction;
  final DirectionType type;
  const _Arrow({required this.direction, required this.type});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color = type == DirectionType.push
        ? Colors.greenAccent
        : Colors.blueAccent;

    switch (direction) {
      case AxisDirection.up:
        icon = type == DirectionType.push
            ? Icons
                  .arrow_upward // push
            : Icons.arrow_downward; // pull
        break;
      case AxisDirection.down:
        icon = type == DirectionType.push
            ? Icons
                  .arrow_downward // push
            : Icons.arrow_upward; // pull
        break;
      case AxisDirection.left:
        icon = type == DirectionType.push
            ? Icons
                  .arrow_back // push
            : Icons.arrow_forward; // pull
        break;
      case AxisDirection.right:
        icon = type == DirectionType.push
            ? Icons
                  .arrow_forward // push
            : Icons.arrow_back; // pull
        break;
    }

    return Icon(
      icon,
      size: 20, 
      color: color,
      shadows: [Shadow(color: Colors.black26, blurRadius: 2)],
    );
  }
}
