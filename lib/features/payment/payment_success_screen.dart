import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_gradients.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';

/// Экран «Оплата прошла» (успех)
/// Ожидает extra: {'amount': int} из роутера (может отсутствовать).
class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const balance = 0;
    const avatarUrl = '';

    final rub = NumberFormat.currency(locale: 'ru_RU', symbol: '₽', decimalDigits: 0);
    final extra = GoRouterState.of(context).extra;
    int? amount;
    if (extra is Map && extra['amount'] is int) {
      amount = extra['amount'] as int;
    }

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: AppHeader(balance: balance, avatarUrl: avatarUrl),
            ),

            // Картинка «успех»
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/ui/success_pl.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 140,
                      decoration: BoxDecoration(gradient: blackGradient),
                    ),
                  ),
                ),
              ),
            ),

            // Текст
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8),
                    Text(
                      'Оплата прошла',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'В скором времени мы добавим\nещё больше методов пополнения баланса',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF464F5D),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Блок суммы (readonly)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: blackGradient,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Сумма пополнения',
                        style: TextStyle(
                          color: Color(0xFF464F5D),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        rub.format(amount ?? 8160),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Кнопка «Вернуться к услугам»
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.go('/'),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: AppGradients.successGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Вернуться к услугам',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
