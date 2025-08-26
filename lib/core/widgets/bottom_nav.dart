import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

/// Нижняя навигация: Главная / GO / Вердикты
/// Вёрстка вдохновлена sidebar.html (градиентная «капсула», центральная зелёная кнопка).
class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    Color labelColor(bool active) => active ? Colors.white : const Color(0xFFB0B6C0);

    bool isHome = location == '/' || location.startsWith('/home');
    bool isVerdicts = location.startsWith('/verdict');

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(29, 36, 48, 0.85),
                Color.fromRGBO(14, 17, 21, 0.85),
              ],
            ),
            border: Border.all(
              color: const Color(0xFFB3D6FF).withOpacity(0.10),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Левая: Главная
              _NavItem(
                iconAsset: 'assets/icons/home.svg',
                label: 'Главная',
                active: isHome,
                onTap: () => context.go('/'),
                labelColor: labelColor(isHome),
              ),

              // Центр: GO
              Transform.translate(
                offset: const Offset(0, -6),
                child: _GoButton(
                  onTap: () => context.go('/check'),
                ),
              ),

              // Правая: Вердикты
              _NavItem(
                iconAsset: 'assets/icons/verdicts.svg',
                label: 'Вердикты',
                active: isVerdicts,
                onTap: () => context.go('/verdicts'),
                labelColor: labelColor(isVerdicts),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String iconAsset;
  final String label;
  final bool active;
  final VoidCallback onTap;
  final Color labelColor;

  const _NavItem({
    required this.iconAsset,
    required this.label,
    required this.active,
    required this.onTap,
    required this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconAsset,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                active ? Colors.white : const Color(0xFFB0B6C0),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: labelColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoButton extends StatelessWidget {
  final VoidCallback onTap;
  const _GoButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0CC88B), // #0CC88B
              Color(0xFF1D785B), // #1D785B
            ],
          ),
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0CC88B).withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Text(
          'GO',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: 0.5,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
