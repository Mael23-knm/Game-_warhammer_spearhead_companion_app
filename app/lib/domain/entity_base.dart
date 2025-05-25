import 'package:flutter/material.dart';

abstract class EntityBase {
  final String _key;
  final String _title;
  final String _description;
  final List<String> _keywords;

  EntityBase(this._key, this._title, this._description, this._keywords);

  String getKey() => _key;
  String getTitle() => _title;
  String getDescription() => _description;

  List<String> getKeywords() => _keywords;

  Map<String, dynamic> toJson();

  factory EntityBase.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError("EntityBase.fromJson is not implemented");
  }

  Card getPage(BuildContext context) {
    throw UnimplementedError("getPage is not implemented");
  }
}
