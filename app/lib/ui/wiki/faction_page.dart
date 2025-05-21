import 'package:flutter/material.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';

class FactionPage extends StatelessWidget {
  const FactionPage(this.factionId, {super.key});
  final int factionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar("Faction A", true, "assets/test/testfaction.jpg"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Faction description as simple text
          Text(
            "In the years before the Age of Sigmar began, the Stormcast Eternals honed their martial skills...",
          ),
          
        ],
      ),
    );
  }
}
