import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_item.freezed.dart';
part 'media_item.g.dart';

enum MediaType {
  photo('Ảnh'),
  video('Video'),
  live('Trực tiếp');

  const MediaType(this.labelVi);

  final String labelVi;
}

@freezed
abstract class MediaItem with _$MediaItem {
  const MediaItem._();

  const factory MediaItem({
    required String id,
    required MediaType type,
    required String url,
    String? thumbnailUrl,
    String? caption,
  }) = _MediaItem;

  factory MediaItem.fromJson(Map<String, dynamic> json) =>
      _$MediaItemFromJson(json);

  /// Quyết định player: YouTube (video/live) hay file MP4 trực tiếp.
  bool get isYoutube =>
      url.contains('youtube.com') || url.contains('youtu.be');
}
