import 'package:flutter/material.dart';

class NestedScrollPhysics extends ScrollPhysics {
  final ScrollController outerController;

  const NestedScrollPhysics({required this.outerController, ScrollPhysics? parent})
      : super(parent: parent);

  @override
  NestedScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return NestedScrollPhysics(
      outerController: outerController,
      parent: buildParent(ancestor),
    );
  }

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    if (offset < 0 && position.pixels == position.minScrollExtent) {
      // Scrolling up at the top of the inner list
      outerController.jumpTo(outerController.offset + offset);
      return 0.0;
    } else if (offset > 0 && position.pixels == position.maxScrollExtent) {
      // Scrolling down at the bottom of the inner list
      outerController.jumpTo(outerController.offset + offset);
      return 0.0;
    }
    return offset;
  }
}