import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/providers/core_providers.dart';
import '../core/storage/local_storage.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../features/auth/presentation/providers/auth_controller.dart';
import 'router/route_paths.dart';

/// Splash TravelSafe — nền biển + logo. Chờ khôi phục phiên đăng nhập rồi
/// điều hướng: lần đầu → onboarding, các lần sau → trang chủ.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _navigated = false;
  bool _minElapsed = false;

  @override
  void initState() {
    super.initState();
    // Giữ splash hiển thị tối thiểu ~1.6s cho trọn thương hiệu.
    Future.delayed(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      setState(() => _minElapsed = true);
      _maybeNavigate();
    });
  }

  void _maybeNavigate() {
    if (_navigated || !mounted || !_minElapsed) return;
    if (ref.read(authControllerProvider).isLoading) return;
    _navigated = true;

    final seenOnboarding =
        ref.read(localStorageProvider).getBool(StorageKeys.onboardingSeen);
    context.go(seenOnboarding ? RoutePaths.home : RoutePaths.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (_, _) => _maybeNavigate());

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/splash/bg.jpg', fit: BoxFit.cover),
          // Lớp phủ xanh để chữ nổi rõ trên ảnh.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primaryDark.withValues(alpha: 0.55),
                  AppColors.primary.withValues(alpha: 0.35),
                ],
              ),
            ),
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'TravelSafe',
                  style: AppTypography.josefin(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 6),
                Image.asset(
                  'assets/images/splash/logo.png',
                  width: 40,
                  height: 40,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
