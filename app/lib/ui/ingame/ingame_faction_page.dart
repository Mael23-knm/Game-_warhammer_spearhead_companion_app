import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class IngameFactionPage extends StatelessWidget {
  const IngameFactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("IngameFactionPage")),
      body: Text("IngameFactionPage"),
    );
  }
}
