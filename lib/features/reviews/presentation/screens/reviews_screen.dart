import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../widgets/destination_reviews_view.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key, required this.destinationId});

  final String destinationId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reviewsTitle)),
      body: DestinationReviewsView(destinationId: destinationId),
    );
  }
}
