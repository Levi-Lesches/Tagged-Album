import "";

export "src/models/model.dart";
export "src/models/tags.dart";
export "src/models/albums.dart";

/// A [DataModel] to manage all other data models.
class Models extends DataModel {
	/// Prevents other instances of this class from being created.
	Models._();

  // List your models here
  final albums = AlbumsModel();

	/// A list of all models to manage.
	List<DataModel> get models => [albums];

	@override
	Future<void> init() async {
		for (final model in models) {
      await model.init();
    }
	}

  @override
  Future<void> initFromOthers() async {
    for (final model in models) {
      await model.initFromOthers();
    }
  }
}

/// The global data model singleton.
final models = Models._();
