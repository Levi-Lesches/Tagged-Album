import "package:album/models.dart";
import "package:album/services.dart";
import "package:collection/collection.dart";
import "package:drift/drift.dart";

class TagsModel extends DataModel {
  final Album album;
  TagsModel(this.album);

  Set<Tag> tags = {};
  List<Tag> get sorted => tags.toList().sorted(
    (a, b) => a.name.compareTo(b.name),
  );

  @override
  Future<void> init() async {
    tags = (await services.database.getTags(album.id)).toSet();
    notifyListeners();
  }

  Future<Tag> createTag(String name) async {
    final tag = await services.database.createTag(album, name.toLowerCase());
    tags.add(tag);
    notifyListeners();
    return tag;
  }

  Future<void> deleteTag(Tag tag) async {
    await services.database.tags.deleteOne(tag);
    tags.remove(tag);
    notifyListeners();
  }

  Future<void> updateTag(Tag tag) async {
    await services.database.tags.replaceOne(tag);
    notifyListeners();
  }

  Tag? find(String name) => tags.firstWhereOrNull((tag) => tag.name == name);
}
