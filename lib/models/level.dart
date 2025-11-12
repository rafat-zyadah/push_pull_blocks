// level.dart
import 'cell.dart';

class Level {
  final int height;
  final int width;
  final List<List<Cell>> grid;

  Level({
    required this.height,
    required this.width,
    required this.grid,
  });

  Cell getCell(int x, int y) => grid[y][x];
}
