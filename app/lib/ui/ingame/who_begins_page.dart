import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class WhoBeginsPage extends StatelessWidget {
  const WhoBeginsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Who begins?")),
      body: Text("Who begins Page"),
    );
  }
}
