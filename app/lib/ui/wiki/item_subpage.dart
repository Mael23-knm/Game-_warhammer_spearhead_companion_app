import 'package:flutter/material.dart';
import '../../utils/localization.dart';

class ItemSubpage extends StatelessWidget {
  const ItemSubpage(this.itemId, {super.key});
  final int itemId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Item")), body: Text(""));
  }
}
