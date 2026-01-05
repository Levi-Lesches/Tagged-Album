import "dart:io";
import "dart:typed_data";

import "package:album/data.dart";
import "package:album/services.dart";
import "package:file_picker/file_picker.dart";
import "package:mime/mime.dart";
import "package:path_provider/path_provider.dart";
import "package:permission_handler/permission_handler.dart";
import "package:uuid/uuid.dart";
import "package:video_thumbnail/video_thumbnail.dart";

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

  bool isVideo(File file) => lookupMimeType(file.path)
    ?.startsWith("video") ?? false;

  File find(MediaFile media) => File(dir / media.filename);

  Future<File?> pickSaveDir(String filename) async {
    final result = await FilePicker.platform.getDirectoryPath(dialogTitle: "Export to");
    if (result == null) return null;
    final resultDir = Directory(result);
    return File(resultDir / filename);
  }

  File get dbFile => File(dir / "db.sql");

  Future<File?> pickFile(String extension) async {
    final result = await FilePicker.platform.pickFiles(
      dialogTitle: "Import albums",
      type: FileType.custom,
      allowedExtensions: [extension],
    );
    final xFile = result?.files.firstOrNull;
    if (xFile == null) return null;
    return File(xFile.path!);
  }

  Future<void> requestPermissions() async {
    await Permission.accessMediaLocation.request();
    await Permission.manageExternalStorage.request();
    await Permission.storage.request();
  }

  Future<Uint8List?> getThumbnailFor(File file) => VideoThumbnail.thumbnailData(
    video: file.path,
    imageFormat: ImageFormat.JPEG,
  );
}
