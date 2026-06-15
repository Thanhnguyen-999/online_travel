import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/app_async_value_view.dart';
import '../../../destinations/domain/models/media_item.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';

/// Xem ảnh toàn màn hình: vuốt chuyển ảnh, chụm để zoom.
class PhotoViewerScreen extends ConsumerStatefulWidget {
  const PhotoViewerScreen({
    super.key,
    required this.destinationId,
    required this.initialIndex,
  });

  final String destinationId;
  final int initialIndex;

  @override
  ConsumerState<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends ConsumerState<PhotoViewerScreen> {
  late final PageController _pageController;
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destinationAsync =
        ref.watch(destinationProvider(widget.destinationId));

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: destinationAsync.value == null
            ? null
            : Text(
                '${_current + 1}/${destinationAsync.value!.photos.length}',
              ),
      ),
      body: AppAsyncValueView(
        value: destinationAsync,
        builder: (destination) {
          final List<MediaItem> photos = destination.photos;
          if (photos.isEmpty) return const SizedBox.shrink();
          return PageView.builder(
            controller: _pageController,
            itemCount: photos.length,
            onPageChanged: (index) => setState(() => _current = index),
            itemBuilder: (_, index) => InteractiveViewer(
              maxScale: 4,
              child: Center(
                child: CachedNetworkImage(
                  imageUrl: photos[index].url,
                  fit: BoxFit.contain,
                  placeholder: (_, _) => const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                  errorWidget: (_, _, _) => const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white54,
                    size: 64,
                  ),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: destinationAsync.value == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  destinationAsync
                          .value!.photos[_current].caption ??
                      '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),
    );
  }
}
