import "dart:io";

import "package:album/data.dart";
import "package:album/services.dart";
import "package:file_picker/file_picker.dart";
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

  Future<void> deleteFile(MediaFile file) =>
    File(dir / file.filename).delete();

  bool isVideo(MediaFile media) => lookupMimeType(dir / media.filename)
    ?.startsWith("video") ?? false;

  File find(MediaFile media) => File(dir / media.filename);

  Future<File?> pickSaveFile() async {
    final result = await FilePicker.platform.getDirectoryPath(
      // allowedExtensions: ["zip"],
      // fileName: "export.zip",
      dialogTitle: "Export to",
      // canCreateDirectories: true,
      // confirmButtonText: "Save",
      // suggestedName: "export.zip",
    );
    if (result == null) return null;
    final resultDir = Directory(result);
    return File(resultDir / "export.zip");
  }

  File get dbFile => File(dir / "db.sql");

  Future<File?> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: "Import albums",
      type: FileType.custom,
      allowedExtensions: ["zip"],
    );
    final xFile = result?.files.firstOrNull;
    if (xFile == null) return null;
    return File(xFile.path!);
  }
}
