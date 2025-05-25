abstract class EntityBase {
  final int _id;
  final String _title;
  final String _description;
  final List<String> _keywords;

  EntityBase(this._id, this._title, this._description, this._keywords);

  int getId() => _id;
  String getTitle() => _title;
  String getDescription() => _description;

  List<String> getKeywords() => _keywords;

  Map<String, dynamic> toJson();

  factory EntityBase.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError("EntityBase.fromJson is not implemented");
  }
}
