import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../utils/localization.dart';
import '../../../routing/routes.dart';

class CreatePage extends StatelessWidget {
  const CreatePage(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(title: Text(title));
  }
}
