import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/game_controller.dart';
import 'models/block.dart';
import 'models/cell.dart';
import 'models/level.dart';
import 'view/game_view.dart';

void main() {
  // تكوين المستوى كما في الصورة المرفقة
  final level = Level(
    height: 4,
    width: 4,
    grid: [
      [
        Cell(), // الصف 0
        Cell(isTarget: true),
        Cell(),
        Cell(isTarget: true),
      ],
      [
        Cell(),
        Cell(
          block: Block(down: DirectionType.pull, right: DirectionType.pull),
        ),
        Cell(),
        Cell(
          block: Block(left: DirectionType.push, down: DirectionType.pull),
        ),
      ],
      [
        Cell(isTarget: true),
        Cell(), // الأحمر
        Cell(),
        Cell(isTarget: true),
      ],
      [
        Cell(),
        Cell(block: Block(up: DirectionType.push)),
        Cell(),
        Cell(
          block: Block(up: DirectionType.push, left: DirectionType.push),
        ),
      ],
    ],
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => GameController(level),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GameView(),
      ),
    ),
  );
}
