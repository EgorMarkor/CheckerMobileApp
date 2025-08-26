import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../app/theme.dart';

/// Верхняя «шапка», аналог header.html:
/// - слева: кнопка с телеграм-каналом (@legitcheck)
/// - справа: плашка баланса (клик -> /payment) и аватар (клик -> /account)
class AppHeader extends StatelessWidget {
  final num balance;          // баланс пользователя
  final String? avatarUrl;    // url аватарки пользователя (может быть null)
  final String channelName;   // подпись канала, по умолчанию @legitcheck
  final VoidCallback? onTapChannel; // коллбек клика по каналу (можно открыть t.me)

  const AppHeader({
    super.key,
    required this.balance,
    this.avatarUrl,
    this.channelName = '@legitcheck',
    this.onTapChannel,
  });

  String _formatRub(num value) {
    final f = NumberFormat.currency(locale: 'ru_RU', symbol: '₽', decimalDigits: 0);
    return f.format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Левая капсула с каналом
          _ChannelCapsule(
            title: channelName,
            subtitle: 'Наш Telegram-канал',
            onTap: onTapChannel ??
                () {
                  // TODO: при желании подключи url_launcher и открой Uri.parse('https://t.me/legitcheck')
                },
          ),

          // Баланс + Аватар
          Row(
            children: [
              // Плашка баланса
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => context.go('/payment'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: blackGradient,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatRub(balance),
                        style: const TextStyle(
                          fontSize: 18, // ~1.2rem
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        'assets/icons/balance.svg',
                        width: 28,
                        height: 28,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Аватар
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => context.go('/account'),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 48,
                    height: 48,
                    color: const Color(0xFF171C24),
                    child: avatarUrl == null || avatarUrl!.isEmpty
                        ? const Icon(Icons.person, color: Colors.white70)
                        : Image.network(
                            avatarUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.person, color: Colors.white70),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChannelCapsule extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ChannelCapsule({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          gradient: blackGradient,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Иконка Telegram
            SvgPicture.asset(
              'assets/icons/telegram.svg',
              width: 36,
              height: 36,
            ),
            const SizedBox(width: 10),
            // Текст (@legitcheck + подпись)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title, // "@legitcheck"
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16, // ~1rem
                    height: 1.0,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle, // "Наш Telegram-канал"
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12, // ~0.8rem
                    height: 1.0,
                    color: Color(0xFF464F5D),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
