/// Defines and manages the different services used by the app.
library;

import "src/services/service.dart";
import "";

export "src/services/database.dart";
export "src/services/database_utils.dart";
export "src/services/files.dart";

/// A [Service] that manages all other services used by the app.
class Services extends Service {
	/// Prevents other instances of this class from being created.
	Services._();

  // Define your services here
  final database = AlbumDatabase("db.sql");
  final files = FilesService();

	/// The different services to initialize, in this order.
	List<Service> get services => [files];

	@override
	Future<void> init() async {
		for (final service in services) {
      await service.init();
    }
	}
}

/// The global services object.
final services = Services._();
