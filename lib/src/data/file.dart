import "dart:io";

import "package:uuid/uuid.dart";

extension type MediaID(String id) {
  MediaID.unique() : id = const Uuid().v4();
}

class MediaFile {
  final Uri uri;
  final MediaID id;
  MediaFile(this.uri) : id = MediaID.unique();

  File get file => File(uri.path);
}
