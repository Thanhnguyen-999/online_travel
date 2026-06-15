import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../destinations/domain/models/media_item.dart';

/// Phát video/trực tiếp: YouTube (kể cả livestream) hoặc file MP4.
class VideoPlayerScreen extends StatelessWidget {
  const VideoPlayerScreen({super.key, required this.media});

  final MediaItem? media;

  @override
  Widget build(BuildContext context) {
    final item = media;
    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text(AppStrings.errorGeneric)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (item.type == MediaType.live) ...[
              Container(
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
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            Flexible(
              child: Text(
                item.caption ?? AppStrings.mediaVideo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: item.isYoutube
            ? _YoutubeView(url: item.url)
            : _Mp4View(url: item.url),
      ),
    );
  }
}

class _YoutubeView extends StatefulWidget {
  const _YoutubeView({required this.url});

  final String url;

  @override
  State<_YoutubeView> createState() => _YoutubeViewState();
}

class _YoutubeViewState extends State<_YoutubeView> {
  YoutubePlayerController? _controller;

  static String? _videoId(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    if (uri.host.contains('youtu.be')) return uri.pathSegments.firstOrNull;
    if (uri.queryParameters['v'] != null) return uri.queryParameters['v'];
    final segments = uri.pathSegments;
    if (segments.length >= 2 &&
        (segments.first == 'embed' || segments.first == 'live')) {
      return segments[1];
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    final id = _videoId(widget.url);
    if (id != null) {
      _controller = YoutubePlayerController.fromVideoId(
        videoId: id,
        autoPlay: true,
        params: const YoutubePlayerParams(showFullscreenButton: true),
      );
    }
  }

  @override
  void dispose() {
    _controller?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      return const Text(
        AppStrings.errorGeneric,
        style: TextStyle(color: Colors.white70),
      );
    }
    return YoutubePlayer(controller: controller, aspectRatio: 16 / 9);
  }
}

class _Mp4View extends StatefulWidget {
  const _Mp4View({required this.url});

  final String url;

  @override
  State<_Mp4View> createState() => _Mp4ViewState();
}

class _Mp4ViewState extends State<_Mp4View> {
  late final VideoPlayerController _videoController;
  ChewieController? _chewieController;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _videoController =
        VideoPlayerController.networkUrl(Uri.parse(widget.url));
    _videoController.initialize().then((_) {
      if (!mounted) return;
      setState(() {
        _chewieController = ChewieController(
          videoPlayerController: _videoController,
          autoPlay: true,
          aspectRatio: _videoController.value.aspectRatio,
        );
      });
    }).catchError((Object error) {
      if (mounted) setState(() => _error = error);
    });
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return const Text(
        AppStrings.errorGeneric,
        style: TextStyle(color: Colors.white70),
      );
    }
    final chewie = _chewieController;
    if (chewie == null) {
      return const CircularProgressIndicator(color: Colors.white);
    }
    return Chewie(controller: chewie);
  }
}
