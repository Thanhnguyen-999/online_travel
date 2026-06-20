import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/booking_draft.dart';
import '../widgets/auth_field_lite.dart';

/// Thanh toán — chọn phương thức + thẻ + nhập thông tin thẻ (state cục bộ).
class MakePaymentScreen extends StatefulWidget {
  const MakePaymentScreen({super.key, required this.draft});

  final BookingDraft draft;

  @override
  State<MakePaymentScreen> createState() => _MakePaymentScreenState();
}

class _MakePaymentScreenState extends State<MakePaymentScreen> {
  int _method = 0; // 0 = Online Payment, 1 = Direct Transfer
  int _card = 0;

  static const _cards = [
    (label: 'VISA', color: Color(0xFF1A1F71), icon: null),
    (label: 'PayPal', color: Color(0xFF111111), icon: Icons.paypal),
    (label: 'master', color: Color(0xFF111111), icon: null),
    (label: ' Pay', color: Color(0xFF111111), icon: Icons.apple),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Make Payment',
          style: AppTypography.lato(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        children: [
          _sectionTitle('Select Payment Method'),
          const SizedBox(height: AppSpacing.md),
          _methodRow(0, 'Online Payment'),
          const SizedBox(height: AppSpacing.md),
          _methodRow(1, 'Direct Transfer'),
          const SizedBox(height: AppSpacing.xl),
          _sectionTitle('Select Card'),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 64,
            child: Row(
              children: [
                for (var i = 0; i < _cards.length; i++) ...[
                  _cardChip(i),
                  if (i < _cards.length - 1) const SizedBox(width: AppSpacing.md),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const AuthFieldLite(hint: 'Alabi Sherif Abisola'),
          const SizedBox(height: AppSpacing.md),
          const AuthFieldLite(
            hint: '4430 3456 2104 8979',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSpacing.md),
          const Row(
            children: [
              Expanded(child: AuthFieldLite(hint: '03/28')),
              SizedBox(width: AppSpacing.md),
              Expanded(child: AuthFieldLite(hint: '***', obscure: true)),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: () => context.push(
              RoutePaths.reviewReservation,
              extra: widget.draft,
            ),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(
        t,
        style: AppTypography.lato(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      );

  Widget _methodRow(int index, String label) {
    final selected = _method == index;
    return GestureDetector(
      onTap: () => setState(() => _method = index),
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Icon(
            selected
                ? Icons.check_circle_rounded
                : Icons.circle_outlined,
            color: selected ? AppColors.primary : AppColors.divider,
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            label,
            style: AppTypography.lato(
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardChip(int i) {
    final c = _cards[i];
    final selected = _card == i;
    return GestureDetector(
      onTap: () => setState(() => _card = i),
      child: Container(
        width: 72,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: c.color,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
            width: 2.5,
          ),
        ),
        child: c.icon != null
            ? Icon(c.icon, color: Colors.white, size: 26)
            : Text(
                c.label,
                style: AppTypography.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
