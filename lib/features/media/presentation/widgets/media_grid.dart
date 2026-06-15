import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../destinations/domain/models/media_item.dart';

/// Lưới ảnh/video/live của một điểm đến — dùng chung cho tab và gallery.
class MediaGrid extends StatelessWidget {
  const MediaGrid({
    super.key,
    required this.destinationId,
    required this.media,
    this.shrinkWrap = false,
  });

  final String destinationId;
  final List<MediaItem> media;
  final bool shrinkWrap;

  void _open(BuildContext context, MediaItem item) {
    if (item.type == MediaType.photo) {
      final photos = media.where((m) => m.type == MediaType.photo).toList();
      final index = photos.indexOf(item);
      context.push(RoutePaths.photo(destinationId, index < 0 ? 0 : index));
    } else {
      context.push(RoutePaths.video(destinationId), extra: item);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      padding: const EdgeInsets.all(AppSpacing.lg),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 4 / 3,
      ),
      itemCount: media.length,
      itemBuilder: (context, index) => MediaThumbnail(
        item: media[index],
        onTap: () => _open(context, media[index]),
      ),
    );
  }
}

class MediaThumbnail extends StatelessWidget {
  const MediaThumbnail({super.key, required this.item, required this.onTap});

  final MediaItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppNetworkImage(
            url: item.thumbnailUrl ?? item.url,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          if (item.type != MediaType.photo)
            const Center(
              child: Icon(
                Icons.play_circle_fill_rounded,
                size: 44,
                color: Colors.white,
              ),
            ),
          if (item.type == MediaType.live)
            Positioned(
              top: AppSpacing.sm,
              left: AppSpacing.sm,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: AppColors.live,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: const Text(
                  AppStrings.mediaLive,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          if (item.caption != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(AppRadius.md),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.7),
                    ],
                  ),
                ),
                child: Text(
                  item.caption!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
