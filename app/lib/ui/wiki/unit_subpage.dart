import 'package:flutter/material.dart';
import '../../utils/localization.dart';

class UnitSubpage extends StatelessWidget {
  const UnitSubpage(this.unitId, {super.key});
  final int unitId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Unit")), body: Text(""));
  }
}
