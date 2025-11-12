// cell.dart
import 'block.dart';

class Cell {
  Block? block;
  bool isTarget;

  Cell({this.block, this.isTarget = false});

  bool get isEmpty => block == null;
}
