import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../providers/auth_controller.dart';
import '../widgets/auth_widgets.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key, this.redirectTo});

  final String? redirectTo;

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscure = true;
  bool _obscure2 = true;
  bool _accept = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_accept) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng đồng ý điều khoản để tiếp tục.')),
      );
      return;
    }
    try {
      final bonus = await ref.read(authControllerProvider.notifier).register(
            _nameController.text,
            _emailController.text,
            _passwordController.text,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.signupBonusMsg(bonus))),
      );
      // Có đích chuyển hướng (vào màn cần đăng nhập) → đi thẳng; nếu không,
      // dẫn qua luồng xác minh email + thiết lập hồ sơ.
      if (widget.redirectTo != null) {
        context.go(widget.redirectTo!);
      } else {
        context.push(RoutePaths.emailVerification);
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider).isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthLogoHeader(
                  onBack: context.canPop() ? () => context.pop() : null,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Create an account.',
                  style: AppTypography.josefin(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign up for a great and amazing travel experience.',
                  style: AppTypography.lato(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                AuthField(
                  label: 'Full Name',
                  controller: _nameController,
                  hint: 'Alabi Sherif Abisola',
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? AppStrings.nameRequired
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                AuthField(
                  label: 'Email',
                  controller: _emailController,
                  hint: 'abisolasherif23@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      v == null || !v.contains('@') || !v.contains('.')
                          ? AppStrings.emailInvalid
                          : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                AuthField(
                  label: 'Password',
                  controller: _passwordController,
                  hint: 'Enter password',
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscure,
                  onToggleObscure: () => setState(() => _obscure = !_obscure),
                  validator: (v) => v == null || v.length < 6
                      ? AppStrings.passwordTooShort
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                AuthField(
                  label: 'Confirm Password',
                  controller: _confirmController,
                  hint: 'Confirm password',
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscure2,
                  onToggleObscure: () => setState(() => _obscure2 = !_obscure2),
                  validator: (v) => v != _passwordController.text
                      ? 'Mật khẩu nhập lại không khớp.'
                      : null,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: Checkbox(
                        value: _accept,
                        shape: const CircleBorder(),
                        onChanged: (v) => setState(() => _accept = v ?? false),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: AppTypography.lato(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                          ),
                          children: [
                            const TextSpan(
                                text: 'I confirm i am 18 or older and accept the '),
                            TextSpan(
                              text: 'Terms of Services',
                              style: AppTypography.lato(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                            const TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policies.',
                              style: AppTypography.lato(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton(
                  onPressed: isLoading ? null : _submit,
                  child: isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Sign up'),
                ),
                const SizedBox(height: AppSpacing.xl),
                const SocialRow(caption: 'or register with'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
