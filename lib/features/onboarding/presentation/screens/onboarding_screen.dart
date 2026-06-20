import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Một ảnh trong collage, toạ độ theo canvas gốc Figma rộng 393px.
class _Photo {
  const _Photo(this.asset, this.left, this.top, this.width, this.height);
  final String asset;
  final double left;
  final double top;
  final double width;
  final double height;
}

/// Dữ liệu một trang onboarding.
class _OnbPage {
  const _OnbPage({
    required this.topLines,
    required this.bannerWord,
    this.bottomLines = const [],
    required this.subtitle,
    required this.photos,
  });

  final List<String> topLines; // dòng tiêu đề đen phía trên banner
  final String bannerWord; // từ được tô bằng dải ruy băng cam→vàng
  final List<String> bottomLines; // dòng đen phía dưới banner (trang 3)
  final String subtitle;
  final List<_Photo> photos;
}

const _pages = <_OnbPage>[
  _OnbPage(
    topLines: ['Discover', 'Amazing'],
    bannerWord: 'Destinations',
    subtitle: "We believe traveling around the world shouldn't be hard.",
    photos: [
      _Photo('assets/images/onboarding/onb1_a.jpg', 42, 1, 134, 202),
      _Photo('assets/images/onboarding/onb1_b.jpg', 194, 1, 161, 193),
      _Photo('assets/images/onboarding/onb1_c.jpg', 66, 158, 260, 159),
    ],
  ),
  _OnbPage(
    topLines: ['Book'],
    bannerWord: 'Reservations',
    subtitle:
        'We are here to help you book tours with locals on-the-go and experience a wonderful trip.',
    photos: [
      _Photo('assets/images/onboarding/onb2_a.jpg', 34, 0, 134, 202),
      _Photo('assets/images/onboarding/onb2_b.jpg', 186, 0, 161, 193),
      _Photo('assets/images/onboarding/onb2_c.jpg', 72, 167, 260, 159),
    ],
  ),
  _OnbPage(
    topLines: ['Find New'],
    bannerWord: 'Locations',
    bottomLines: ['To Visit'],
    subtitle:
        "Worried about new places to visit and explore? We've got you covered.",
    photos: [
      _Photo('assets/images/onboarding/onb3_a.jpg', 49, 0, 126, 190),
      _Photo('assets/images/onboarding/onb3_b.jpg', 192, 0, 152, 182),
      _Photo('assets/images/onboarding/onb3_c.jpg', 78, 162, 256, 156),
    ],
  ),
];

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _markSeen() => ref
      .read(localStorageProvider)
      .setBool(StorageKeys.onboardingSeen, true);

  Future<void> _go(String route) async {
    await _markSeen();
    if (!mounted) return;
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip — góc trên phải.
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.lg,
                  right: AppSpacing.xl,
                ),
                child: GestureDetector(
                  onTap: () => _go(RoutePaths.home),
                  child: Text(
                    'Skip',
                    style: AppTypography.lato(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => _OnbPageView(page: _pages[i]),
              ),
            ),
            // Chấm chỉ báo trang.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_pages.length, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(right: 6),
                      width: active ? 22 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: active ? AppColors.primary : AppColors.divider,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Hai nút hành động.
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, AppSpacing.lg),
              child: Column(
                children: [
                  FilledButton(
                    onPressed: () => _go(RoutePaths.login),
                    child: const Text('Sign In'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  OutlinedButton(
                    onPressed: () => _go(RoutePaths.register),
                    child: const Text('Create Account'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnbPageView extends StatelessWidget {
  const _OnbPageView({required this.page});

  final _OnbPage page;

  static const _canvasWidth = 393.0;
  static const _canvasHeight = 300.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = constraints.maxWidth / _canvasWidth;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Collage ảnh — dựng theo toạ độ Figma, co giãn theo bề ngang.
            SizedBox(
              width: constraints.maxWidth,
              height: _canvasHeight * scale,
              child: Stack(
                children: [
                  for (final p in page.photos)
                    Positioned(
                      left: p.left * scale,
                      top: p.top * scale,
                      width: p.width * scale,
                      height: p.height * scale,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30 * scale),
                        child: Image.asset(p.asset, fit: BoxFit.cover),
                      ),
                    ),
                ],
              ),
            ),
              const SizedBox(height: AppSpacing.lg),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: _Headline(page: page),
              ),
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  page.subtitle,
                  style: AppTypography.lato(
                    fontSize: 15,
                    height: 1.4,
                    color: AppColors.textPrimary.withValues(alpha: 0.65),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline({required this.page});

  final _OnbPage page;

  @override
  Widget build(BuildContext context) {
    final blackStyle = AppTypography.josefin(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      height: 1.05,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in page.topLines) Text(line, style: blackStyle),
        const SizedBox(height: 4),
        _HighlightBanner(text: page.bannerWord),
        for (final line in page.bottomLines)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(line, style: blackStyle),
          ),
      ],
    );
  }
}

/// Dải ruy băng nghiêng (parallelogram) gradient cam→vàng, chữ trắng.
class _HighlightBanner extends StatelessWidget {
  const _HighlightBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.skewX(-0.18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.bannerStart, AppColors.bannerEnd],
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.skewX(0.18),
          child: Text(
            text,
            style: AppTypography.josefin(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.05,
            ),
          ),
        ),
      ),
    );
  }
}
