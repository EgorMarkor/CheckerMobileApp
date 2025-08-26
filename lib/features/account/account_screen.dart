import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/gradient_card.dart';

/// Экран «Кабинет» — порт из cab.html:
/// - шапка (канал / баланс / аватар)
/// - аватар + имя + дата
/// - большая карточка баланса
/// - фильтры заказов (Все / В обработке / Требует действия / Завершено)
/// - сетка карточек вердиктов
/// - ссылки: Пользовательское соглашение / Политика конфиденциальности

enum _Filter { all, processing, todo, finished }

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _verdicts = _mockVerdicts;
  _Filter _active = _Filter.all;

  @override
  Widget build(BuildContext context) {
    // Обычно берём из провайдера пользователя
    const balance = 0;
    const avatarUrl = '';
    const userName = 'User';

    final dateStr = DateFormat('dd.MM.yyyy').format(DateTime.now());

    final filtered = _verdicts.where((v) {
      switch (_active) {
        case _Filter.all:
          return true;
        case _Filter.processing:
          return v.status == _VerdictStatus.processing;
        case _Filter.todo:
          return v.status == _VerdictStatus.todo;
        case _Filter.finished:
          return v.status == _VerdictStatus.finished;
      }
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Шапка
            SliverToBoxAdapter(
              child: AppHeader(balance: balance, avatarUrl: avatarUrl),
            ),

            // Аватар, имя, дата
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Center(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          width: 120,
                          height: 120,
                          color: const Color(0xFF171C24),
                          child: avatarUrl.isEmpty
                              ? const Icon(Icons.person, size: 56, color: Colors.white70)
                              : Image.network(
                                  avatarUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.person, size: 56, color: Colors.white70),
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        userName,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: blackGradient,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/calendar.svg',
                              width: 18,
                              height: 18,
                              colorFilter:
                                  const ColorFilter.mode(Color(0xFF464F5D), BlendMode.srcIn),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              // Префикс можно заменить на «На платформе с ...»
                              '',
                              style: TextStyle(
                                color: Color(0xFF464F5D),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              dateStr,
                              style: const TextStyle(
                                color: Color(0xFF464F5D),
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Подзаголовок «Ваш баланс»
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                child: Text(
                  'Ваш баланс',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(.75),
                  ),
                ),
              ),
            ),

            // Большая карточка баланса (картинка + текст)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/images/ui/balance_p.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (_, __, ___) => Container(
                          height: 140,
                          decoration: BoxDecoration(gradient: blackGradient),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 28,
                      top: 28,
                      child: Text(
                        '$balance ₽',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Заголовок «Заказы» и фильтры
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 12, 8),
                child: Row(
                  children: [
                    Text(
                      'Заказы',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(.75),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView(
                  padding: const EdgeInsets.only(left: 16, right: 8),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _FilterChip(
                      label: 'Все',
                      active: _active == _Filter.all,
                      onTap: () => setState(() => _active = _Filter.all),
                    ),
                    _FilterChip(
                      label: 'В обработке',
                      active: _active == _Filter.processing,
                      onTap: () => setState(() => _active = _Filter.processing),
                    ),
                    _FilterChip(
                      label: 'Требует действия',
                      active: _active == _Filter.todo,
                      onTap: () => setState(() => _active = _Filter.todo),
                    ),
                    _FilterChip(
                      label: 'Завершено',
                      active: _active == _Filter.finished,
                      onTap: () => setState(() => _active = _Filter.finished),
                    ),
                  ],
                ),
              ),
            ),

            // Сетка карточек вердиктов
            if (filtered.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('У этого пользователя ещё нет вердиктов.'),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final v = filtered[index];
                      return _VerdictTile(v: v, onTap: () {
                        context.go('/verdict/${v.code}');
                      });
                    },
                    childCount: filtered.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: .78,
                  ),
                ),
              ),

            // Ссылки на документы
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  children: [
                    GradientCard(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      onTap: () => context.go('/license'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/file.svg',
                                width: 18,
                                height: 18,
                                colorFilter: const ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Пользовательское соглашение',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          SvgPicture.asset('assets/icons/arrow.svg', width: 32, height: 32),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    GradientCard(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      onTap: () => context.go('/privacy'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/file.svg',
                                width: 18,
                                height: 18,
                                colorFilter: const ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Политика конфиденциальности',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          SvgPicture.asset('assets/icons/arrow.svg', width: 32, height: 32),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: active ? const Color(0x3313CD90) : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: active
                  ? const Color(0xFF13CD90)
                  : Colors.white.withOpacity(0.12),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: active ? const Color(0xFF13CD90) : Colors.white.withOpacity(.85),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

class _VerdictTile extends StatelessWidget {
  final _Verdict v;
  final VoidCallback onTap;

  const _VerdictTile({required this.v, required this.onTap});

  Color get _statusColor {
    switch (v.status) {
      case _VerdictStatus.processing:
        return const Color(0xFF35E6AD);
      case _VerdictStatus.todo:
        return const Color(0xFFFFB020);
      case _VerdictStatus.finished:
        return v.result == 'LEGIT' ? const Color(0xFF35E6AD) : const Color(0xFFFF5151);
    }
  }

  String get _statusLabel {
    switch (v.status) {
      case _VerdictStatus.processing:
        return 'В обработке';
      case _VerdictStatus.todo:
        return 'Требует действия';
      case _VerdictStatus.finished:
        return v.result; // LEGIT/FAKE
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Превью
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  v.imageAsset,
                  width: double.infinity,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    decoration: BoxDecoration(gradient: blackGradient),
                  ),
                ),
              ),
              // Бейдж статуса
              Positioned(
                left: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xD9151A21), // rgba(21,26,33,0.85)
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _statusLabel,
                    style: TextStyle(
                      color: _statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Дата
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: blackGradient,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/icons/calendar.svg',
                  width: 16,
                  height: 16,
                  colorFilter:
                      const ColorFilter.mode(Color(0xFF464F5D), BlendMode.srcIn),
                ),
                const SizedBox(width: 6),
                Text(
                  DateFormat('dd.MM.yyyy').format(v.createdAt),
                  style: const TextStyle(
                    color: Color(0xFF464F5D),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          // Код
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: blackGradient,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              v.code,
              style: const TextStyle(
                color: Color(0xFF464F5D),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== MOCK DATA (замени на реальные модели/провайдеры) =====

enum _VerdictStatus { processing, todo, finished }

class _Verdict {
  final String code;
  final _VerdictStatus status;
  final String result; // LEGIT / FAKE (для finished)
  final DateTime createdAt;
  final String imageAsset;

  _Verdict({
    required this.code,
    required this.status,
    required this.result,
    required this.createdAt,
    required this.imageAsset,
  });
}

final _mockVerdicts = <_Verdict>[
  _Verdict(
    code: 'A1B2C',
    status: _VerdictStatus.finished,
    result: 'LEGIT',
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    imageAsset: 'assets/images/ui/balenciaga_track.png',
  ),
  _Verdict(
    code: 'D3E4F',
    status: _VerdictStatus.finished,
    result: 'FAKE',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    imageAsset: 'assets/images/ui/balenciaga_track.png',
  ),
  _Verdict(
    code: 'G5H6I',
    status: _VerdictStatus.processing,
    result: '—',
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    imageAsset: 'assets/images/ui/balenciaga_track.png',
  ),
  _Verdict(
    code: 'J7K8L',
    status: _VerdictStatus.todo,
    result: '—',
    createdAt: DateTime.now().subtract(const Duration(days: 4)),
    imageAsset: 'assets/images/ui/balenciaga_track.png',
  ),
];
