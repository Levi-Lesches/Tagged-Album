import "dart:io";

import "package:album/data.dart";
import "package:album/services.dart";
import "package:mime/mime.dart";
import "package:path_provider/path_provider.dart";
import "package:uuid/uuid.dart";

import "service.dart";


class FilesService extends Service {
  late final Directory dir;

  @override
  Future<void> init() async {
    final root = await getApplicationDocumentsDirectory();
    dir = Directory(root / "Albums-App-Media");
    await dir.create();
  }

  Future<Filename> copyFile(File file) async {
    final filename = "${const Uuid().v4()}.${file.extension}";
    await file.copy(dir / filename);
    return Filename(filename);
  }

  Future<void> deleteFile(Filename filename) =>
    File(dir / filename.filename).delete();

  bool isVideo(MediaFile media) => lookupMimeType(dir / media.filename)
    ?.startsWith("video") ?? false;

  File find(MediaFile media) => File(dir / media.filename);
}
