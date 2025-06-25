import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';

import '../../ui/core/ui/titlebar.dart';

class UnitPage extends StatelessWidget {
  const UnitPage(this.unitObj, {super.key});
  final Unit unitObj;
  final int zIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(unitObj.getTitle(), false, ""),
      body: SingleChildScrollView(
        //padding: const EdgeInsets.all(16.0),
        child: unitObj.getPage(context, zIndex: zIndex),
      ),
    );
  }
}
