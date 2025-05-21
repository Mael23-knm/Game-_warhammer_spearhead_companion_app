import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class Faction {
  final int factionId;
  final String factionName;

  // key to the faction description in l10n files
  final String factionDescriptionKey;
  final List<RegimentAbility> regimentabilities;
  final List<Battletrait> battletraits;
  final List<Unit> units;

  Faction(
    this.factionId,
    this.factionName,
    this.factionDescriptionKey,
    this.units,
    this.battletraits,
    this.regimentabilities,
  );
}
