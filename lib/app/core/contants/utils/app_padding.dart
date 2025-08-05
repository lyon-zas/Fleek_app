import 'package:flutter/material.dart';

EdgeInsets pad({
  double both = 0,
  double? horiz,
  double? vert,
}) =>
    EdgeInsets.symmetric(
      horizontal:horiz ?? both,
      vertical: vert ?? both,
    );

EdgeInsets padOnly({
  double? top,
  double? left,
  double? right,
  double? bottom,
}) {
  return EdgeInsets.only(
      top: top ?? 0,
      bottom: bottom ?? 0,
      left: left ?? 0,
      right:right ?? 0);
}
