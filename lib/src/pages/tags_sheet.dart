import "package:album/services.dart";
import "package:album/view_models.dart";
import "package:album/widgets.dart";
import "package:flutter/material.dart";

class TagsSheetViewModel extends ViewModel {
  final MediaFile media;
  TagsSheetViewModel(this.media);

  Set<Tag> allTags = {};
  Set<Tag> tags = {};

  @override
  Future<void> init() async {
    allTags = await services.database.getTags(media.albumID);
    tags = await services.database.getTagsForMedia(media);
    notifyListeners();
  }

  Future<void> toggleTag(Tag tag, {required bool isSelected}) async {
    if (isSelected && !tags.contains(tag)) {
      tags.add(tag);
      await services.database.addTagToMedia(tag, media);
    } else if (!isSelected && tags.contains(tag)) {
      await services.database.removeTagFromMedia(tag, media);
      tags.remove(tag);
    }
    notifyListeners();
  }
}

class TagsBottomSheet extends ReactiveWidget<TagsSheetViewModel> {
  final MediaFile media;
  const TagsBottomSheet(this.media);

  @override
  TagsSheetViewModel createModel() => TagsSheetViewModel(media);

  @override
  Widget build(BuildContext context, TagsSheetViewModel model) => ConstrainedBox(
    constraints: const BoxConstraints(maxHeight: 250),
    child: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text("Modify Tags", style: context.textTheme.headlineMedium),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          runSpacing: 8,
          spacing: 8,
          children: [
            for (final tag in model.allTags)
              FilterChip(
                label: Text(tag.name),
                onSelected: (value) => model.toggleTag(tag, isSelected: value),
                selected: model.tags.contains(tag),
              ),
          ],
        ),
      ],
    ),
  );
}
