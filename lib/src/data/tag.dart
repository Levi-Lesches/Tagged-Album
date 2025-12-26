import "package:uuid/uuid.dart";

extension type TagID(String id) {
  TagID.unique() : id = const Uuid().v4();
}

class Tag {
  final TagID id;
  final String name;

  Tag(this.name) : id = TagID.unique();
}
