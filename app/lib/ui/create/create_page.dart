import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../../ui/core/ui/titlebar.dart';

class CreatePage extends StatelessWidget {
  CreatePage({super.key});

  late GameState gameState; // set and call constructor on startgame

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //Titlebar(context.loc.create_title, true, "logo/logo2.png"),
          Titlebar(context.loc.create_title),
          Text("Create Page Game"),
        ],
      ),
    );
  }
}
