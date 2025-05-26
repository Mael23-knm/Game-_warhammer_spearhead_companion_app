import 'package:flutter/material.dart';

class DividerWidget extends StatelessWidget {
  final double height;
  final double indent;
  //final double endIndent;
  final Color color;
  //final double thickness;
  final BorderRadius radius;

  const DividerWidget({
    super.key,
    this.height = 2,
    this.indent = 20,
    this.color = Colors.black,
    this.radius = const BorderRadius.all(Radius.circular(2)),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 3, 0, 3),
      width: double.infinity,
      alignment: Alignment.center,
      padding: EdgeInsets.only(left: indent, right: indent),
      child: Container(
        height: height,
        decoration: BoxDecoration(borderRadius: radius, color: color),
      ),
    );
  }
}
