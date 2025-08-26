import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_gradients.dart';
import '../../app/theme.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';

/// Экран оплаты (порт payment.html)
/// — поле «Сумма пополнения»
/// — большая синяя кнопка «Перейти в Ю-касса»
/// При нажатии имитируем сценарий и переходим на /payment/success?amount=...
/// (ошибку можно протестировать через долгое нажатие — перейдём на /payment/error).
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _amountCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _rub = NumberFormat.currency(locale: 'ru_RU', symbol: '₽', decimalDigits: 0);

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  int _parseAmount(String raw) {
    // принимаем цифры, игнорируем пробелы/разделители
    final onlyDigits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (onlyDigits.isEmpty) return 0;
    return int.tryParse(onlyDigits) ?? 0;
  }

  void _goSuccess() {
    final sum = _parseAmount(_amountCtrl.text);
    context.go('/payment/success', extra: {'amount': sum});
  }

  void _goError() {
    final sum = _parseAmount(_amountCtrl.text);
    context.go('/payment/error', extra: {'amount': sum});
  }

  @override
  Widget build(BuildContext context) {
    const balance = 0;
    const avatarUrl = '';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Шапка
            const SliverToBoxAdapter(
              child: AppHeader(balance: balance, avatarUrl: avatarUrl),
            ),

            // Монета ЮKassa
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/ui/moneta_yookassa.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 140,
                      decoration: BoxDecoration(gradient: blackGradient),
                    ),
                  ),
                ),
              ),
            ),

            // Заголовок + подпись
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8),
                    Text(
                      'Способы оплаты',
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

            // Поле «Сумма пополнения»
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Form(
                  key: _formKey,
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
                        TextFormField(
                          controller: _amountCtrl,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                          decoration: InputDecoration(
                            hintText: _rub.format(8160),
                            hintStyle: const TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: const Color(0x00000000),
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                          ),
                          validator: (v) {
                            final sum = _parseAmount(v ?? '');
                            if (sum <= 0) return 'Введите сумму больше нуля';
                            return null;
                          },
                          onFieldSubmitted: (_) {
                            if (_formKey.currentState!.validate()) {
                              _goSuccess();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Кнопка «Перейти в Ю-касса»
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: GestureDetector(
                  onLongPress: () {
                    // ДЛИННОЕ НАЖАТИЕ: имитируем ошибку оплаты.
                    if (_formKey.currentState!.validate()) _goError();
                  },
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      if (_formKey.currentState!.validate()) _goSuccess();
                    },
                    child: Ink(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: AppGradients.youBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.payment, color: Colors.white, size: 22),
                          const SizedBox(width: 8),
                          const Text(
                            'Перейти в Ю-касса',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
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
