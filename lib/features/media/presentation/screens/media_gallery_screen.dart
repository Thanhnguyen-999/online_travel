import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_async_value_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../destinations/presentation/providers/destination_providers.dart';
import '../widgets/media_grid.dart';

class MediaGalleryScreen extends ConsumerWidget {
  const MediaGalleryScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destinationAsync = ref.watch(destinationProvider(destinationId));

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabMedia)),
      body: AppAsyncValueView(
        value: destinationAsync,
        onRetry: () => ref.invalidate(destinationProvider(destinationId)),
        builder: (destination) => destination.media.isEmpty
            ? const EmptyState(
                icon: Icons.photo_library_outlined,
                message: AppStrings.mediaEmpty,
              )
            : MediaGrid(
                destinationId: destinationId,
                media: destination.media,
              ),
      ),
    );
  }
}
