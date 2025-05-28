import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class IngameFactionPage extends StatelessWidget {
  IngameFactionPage(this.gameStateRepository,{super.key});
  GameStateRepository gameStateRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("IngameFactionPage")),
      body: Text("IngameFactionPage"),
    );
  }
}
