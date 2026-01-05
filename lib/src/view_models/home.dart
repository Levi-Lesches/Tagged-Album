import "dart:io";

import "package:album/data.dart";
import "package:album/models.dart";
import "package:album/pages.dart";
import "package:album/services.dart";
import "package:album/widgets.dart";

import "package:archive/archive.dart";
import "package:archive/archive_io.dart";
import "package:flutter/foundation.dart";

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
    router.pushNamed(Routes.album, extra: album);

  Future<void> deleteAlbum(Album album) async {

    await models.albums.deleteAlbum(album);
  }

  final TextEditor editor = TextEditor(models.albums.createAlbum);

  double? exportProgress;

  Future<void> exportAll() async {
    await services.files.requestPermissions();
    final outputFile = await services.files.pickSaveDir("export.zip");
    if (outputFile == null) return;

    final archive = Archive();
    final files = await services.files.dir.list().toList();
    archive.addDartFile(services.files.dbFile);
    for (final (index, file) in files.indexed) {
      if (file is! File) continue;
      exportProgress = index / files.length;
      notifyListeners();
      archive.addDartFile(file);
      await Future<void>.delayed(Duration.zero);
    }

    final encoder = ZipEncoder();
    final output = OutputFileStream(outputFile.path);
    encoder.encodeStream(archive, output, autoClose: true);
    await output.close();
    exportProgress = null;
    notifyListeners();
  }

  Future<void> exportDb() async {
    await services.files.requestPermissions();
    final outputFile = await services.files.pickSaveDir("export.sql");
    if (outputFile == null) return;
    await fakeProgress(() => services.files.dbFile.copy(outputFile.path));
  }

  Future<void> importAll() async {
    await services.files.requestPermissions();
    final file = await services.files.pickFile("zip");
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
    await models.albums.init();
  }

  Future<void> fakeProgress(AsyncCallback func) async {
    exportProgress = 0.5;
    notifyListeners();
    await func();
    for (final _ in range(5)) {
      exportProgress = exportProgress! + 0.1;
      notifyListeners();
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    exportProgress = null;
    notifyListeners();
  }

  Future<void> importDb() async {
    await services.files.requestPermissions();
    final file = await services.files.pickFile("sql");
    if (file == null) return;
    await fakeProgress(() => file.copy(services.files.dbFile.path));
    await models.albums.init();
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
