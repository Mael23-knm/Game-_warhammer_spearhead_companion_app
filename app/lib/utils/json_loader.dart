import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';

Future<List<Faction>> loadFactionsListFromJson(String jsonPath) async {
  var jsonString = await rootBundle.loadString(jsonPath);

  return compute(_parseJsonString, jsonString);
}

List<Faction> _parseJsonString(String jsonString) {
  Map<String, dynamic> data = jsonDecode(jsonString) as Map<String, dynamic>;

  List<dynamic> factionJsonStringList = data["factions"];

  List<Faction> factionList = [];

  factionList = factionJsonStringList.map((json) => Faction.fromJson(json)).toList();

  return factionList;
}
