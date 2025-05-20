import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class GameLobbyPage extends StatelessWidget {
  const GameLobbyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.loc.join_title)),
      body: Text("Game lobby page"),
    );
  }
}
