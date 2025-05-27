import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingamefaction.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingameunit.dart';

class Player {
  final String _userName;
  IngameFaction? _chosenFaction;

  Player(this._userName, this._chosenFaction);

  setChosenFaction(Faction faction) {
    _chosenFaction = IngameFaction.fromFaction(faction);
  }

  IngameFaction? getChosenFaction() {
    return _chosenFaction;
  }
  
  String getUsername() => _userName;

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      json['username'] as String,
      IngameFaction.fromJson(json['chosenfaction']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': getUsername(),
      'chosenfaction': getChosenFaction()?.toJson(),
    };
  }
}
