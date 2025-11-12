enum DirectionType { none, push, pull }

class Block {
  final DirectionType up;
  final DirectionType down;
  final DirectionType left;
  final DirectionType right;

  Block({
    this.up = DirectionType.none,
    this.down = DirectionType.none,
    this.left = DirectionType.none,
    this.right = DirectionType.none,
  });

  bool canPushUp() => up == DirectionType.push;
  bool canPullUp() => up == DirectionType.pull;
  bool canPushDown() => down == DirectionType.push;
  bool canPullDown() => down == DirectionType.pull;
  bool canPushLeft() => left == DirectionType.push;
  bool canPullLeft() => left == DirectionType.pull;
  bool canPushRight() => right == DirectionType.push;
  bool canPullRight() => right == DirectionType.pull;
}
