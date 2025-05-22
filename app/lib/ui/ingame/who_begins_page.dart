import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../core/ui/titlebar.dart';

class WhoBeginsPage extends StatelessWidget {
  const WhoBeginsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(context.loc.who_begins_title),
      body: Text("Who begins Page"),
    );
  }
}
