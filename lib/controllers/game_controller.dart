import 'package:flutter/foundation.dart';
import '../models/level.dart';
import '../models/block.dart';
import '../models/cell.dart';

class GameController extends ChangeNotifier {
  final Level level;

  GameController(this.level);

  bool get isLevelComplete {
    for (var row in level.grid) {
      for (var cell in row) {
        if (cell.isTarget && (cell.block == null)) return false;
      }
    }
    return true;
  }

  /// تفعيل كتلة عند الإحداثيات المحددة
  void activateBlock(int x, int y) {
    final block = level.grid[y][x].block;
    if (block == null) return;

    bool changed = false;

    if (block.down == DirectionType.push) changed |= _push(x, y, 0, 1);
    if (block.up == DirectionType.pull) changed |= _pull(x, y, 0, -1);
    if (block.up == DirectionType.push) changed |= _push(x, y, 0, -1);
    if (block.down == DirectionType.pull) changed |= _pull(x, y, 0, 1);
    if (block.left == DirectionType.push) changed |= _push(x, y, -1, 0);
    if (block.right == DirectionType.push) changed |= _push(x, y, 1, 0);
    if (block.left == DirectionType.pull) changed |= _pull(x, y, -1, 0);
    if (block.right == DirectionType.pull) changed |= _pull(x, y, 1, 0);

    if (changed) notifyListeners();
  }

  bool _push(int x, int y, int dx, int dy) {
    bool moved = false;
    int nx = x + dx;
    int ny = y + dy;
    List<Cell> line = [];

    while (_isInside(nx, ny)) {
      line.add(level.grid[ny][nx]);
      nx += dx;
      ny += dy;
    }

    for (int i = line.length - 1; i > 0; i--) {
      if (line[i].block == null && line[i - 1].block != null) {
        line[i].block = line[i - 1].block;
        line[i - 1].block = null;
        moved = true;
      }
    }

    return moved;
  }

  bool _pull(int x, int y, int dx, int dy) {
    bool moved = false;
    int nx = x + dx;
    int ny = y + dy;
    List<Cell> line = [];

    while (_isInside(nx, ny)) {
      line.add(level.grid[ny][nx]);
      nx += dx;
      ny += dy;
    }

    for (int i = 0; i < line.length - 1; i++) {
      if (line[i].block == null && line[i + 1].block != null) {
        line[i].block = line[i + 1].block;
        line[i + 1].block = null;
        moved = true;
      }
    }

    return moved;
  }

  bool _isInside(int x, int y) =>
      y >= 0 && y < level.height && x >= 0 && x < level.width;
}
