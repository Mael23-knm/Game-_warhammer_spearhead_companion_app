import 'package:flutter/material.dart';
import '../../utils/localization.dart';

class FactionPage extends StatelessWidget {
  const FactionPage(this.factionId, {super.key});
  final int factionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Faction")), body: Text(""));
  }
}
