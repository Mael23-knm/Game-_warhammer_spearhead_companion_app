import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

abstract class TraitBase {
  final String _occurrence;
  final String _title;
  final Map<String, String> _descriptions;
  final String _effect;
  final String _declare;
  final String _usedBy;

  TraitBase(
    this._occurrence,
    this._title,
    this._descriptions,
    this._effect,
    this._declare,
    this._usedBy,
  );

  String getOccurrence() => _occurrence;
  String getTitle() => _title;
  String getEffect() => _effect;
  String getDeclare() => _declare;
  String getUsedBy() => _usedBy;
  Map<String, String> getDescriptions() => _descriptions;
  String getDescription(String languageCode) {
    return _descriptions[languageCode] ?? "no description available";
  }

  Map<String, dynamic> toJson();

  Card getPage(BuildContext context);
}
