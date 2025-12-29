import "package:album/services.dart";

import "album.dart";
import "view_model.dart";

class MediaViewModel extends ViewModel {
  final List<MediaFile> gallery;
  final AlbumModel albumModel;
  MediaViewModel({
    required this.gallery,
    required this.index,
    required this.albumModel,
  });

  int index;

  MediaFile get media => gallery[index];
  bool get isVideo => services.files.isVideo(media);
}
