import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";
import "package:album/widgets.dart";
import "package:archive/archive.dart";
import "package:archive/archive_io.dart";
import "package:permission_handler/permission_handler.dart";

import "view_model.dart";

class HomeModel extends ViewModel {
  List<Album> get albums => models.albums.albums;

  HomeModel() {
    models.albums.addListener(notifyListeners);
    editor.addListener(notifyListeners);
  }

  @override
  void dispose() {
    models.albums.removeListener(notifyListeners);
    editor.dispose();
    super.dispose();
  }

  Future<void> openAlbum(Album album) async =>
    router.goNamed(Routes.album, extra: album);

  Future<void> deleteAlbum(Album album) async {

    await models.albums.deleteAlbum(album);
  }

  final TextEditor editor = TextEditor(models.albums.createAlbum);

  double? exportProgress;

  Future<void> export() async {
    final archive = Archive();
    await Permission.accessMediaLocation.request();
    await Permission.manageExternalStorage.request();
    await Permission.storage.request();
    final files = await services.files.dir.list().toList();
    final outputFile = await services.files.pickSaveFile();
    if (outputFile == null) return;
    for (final (index, file) in files.indexed) {
      if (file is! File) continue;
      exportProgress = index / files.length;
      notifyListeners();
      archive.addDartFile(file);
      await Future<void>.delayed(Duration.zero);
    }
    archive.addDartFile(services.files.dbFile);
    final encoder = ZipEncoder();
    final output = OutputFileStream(outputFile.path);
    encoder.encodeStream(archive, output, autoClose: true);
    await output.close();
    exportProgress = null;
    notifyListeners();
  }

  Future<void> import() async {
    final file = await services.files.pickFile();
    if (file == null) return;
    final stream = InputFileStream(file.path);
    final decoder = ZipDecoder();
    final archive = decoder.decodeStream(stream);
    for (final (index, archiveFile) in archive.indexed) {
      exportProgress = index / archive.length;
      notifyListeners();
      try {
        final stream = OutputFileStream(services.files.dir / archiveFile.name);
        archiveFile.writeContent(stream);
        await Future<void>.delayed(Duration.zero);
      } on PathAccessException {
        continue;
      }
    }
    exportProgress = null;
    notifyListeners();
  }
}

extension on Archive {
  void addDartFile(File file) {
    final stats = file.statSync();
    final stream = InputFileStream(file.path);
    final contents = FileContentStream(stream);
    final aFile = ArchiveFile.file(file.filename, stats.size, contents);
    addFile(aFile);
  }
}
