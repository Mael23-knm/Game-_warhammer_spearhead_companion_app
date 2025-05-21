import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../core/ui/titlebar.dart';

class JoinPage extends StatelessWidget {
  const JoinPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(context.loc.join_title),
      body: Text("Join Game Page"),
    );
  }
}
