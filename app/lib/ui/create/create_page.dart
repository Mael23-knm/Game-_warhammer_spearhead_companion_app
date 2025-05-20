import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class CreatePage extends StatelessWidget {
  CreatePage({super.key});
  
  late GameState gameState; // set and call constructor on startgame

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.loc.join_title)),
      body: Text("Create Page Game"),
    );
  }
}
