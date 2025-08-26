import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../app/theme.dart';

/// Главный экран (порт index.html)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _promo = const [
    'assets/images/ui/express.png',
    'assets/images/ui/express.png',
    'assets/images/ui/express.png',
  ];

  final _pageCtrl = PageController();
  int _page = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoplay();
  }

  void _startAutoplay() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      _page = (_page + 1) % _promo.length;
      _pageCtrl.animateToPage(
        _page,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const balance = 0;
    const avatarUrl = '';

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Верхняя панель
            const AppHeader(balance: balance, avatarUrl: avatarUrl),

            // Промо-карусель
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 16 / 8,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        controller: _pageCtrl,
                        itemCount: _promo.length,
                        onPageChanged: (i) => setState(() => _page = i),
                        itemBuilder: (_, i) => Image.asset(
                          _promo[i],
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Точки
                      Positioned(
                        bottom: 8,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_promo.length, (i) {
                            final active = i == _page;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: active ? 16 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: active ? Colors.white : Colors.white24,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Две большие кнопки
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _BigImageButton(
                      asset: 'assets/images/ui/start_prov.png',
                      onTap: () => context.go('/check'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: _BigImageButton(
                      asset: 'assets/images/ui/find_brend.png',
                    ),
                  ),
                ],
              ),
            ),

            // Секции брендов — горизонтальные списки
            const SizedBox(height: 16),
            _SectionTitle('Кроссовки'),
            _BrandStrip(items: const [
              ('assets/images/brands/yeezy.png', 'yeezy'),
              ('assets/images/brands/nike.png', 'nike'),
              ('assets/images/brands/nb.png', 'newbalance'),
              ('assets/images/brands/stoneisland.png', 'stoneisland'),
            ]),
            _SectionTitle('Одежда'),
            _BrandStrip(items: const [
              ('assets/images/brands/stoneisland.png', 'stoneisland'),
              ('assets/images/brands/eye.png', 'eye'),
              ('assets/images/brands/supreme.png', 'supreme'),
              ('assets/images/brands/palmangels.png', 'palmangels'),
            ]),
            _SectionTitle('Премиальная обувь'),
            _BrandStrip(items: const [
              ('assets/images/brands/nb.png', 'nb'),
              ('assets/images/brands/balenciaga.png', 'balenciaga'),
              ('assets/images/brands/dior.png', 'dior'),
              ('assets/images/brands/louisvuitton.png', 'louisvuitton'),
            ]),

            // Две кнопки
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Expanded(
                    child: _BigImageButton(asset: 'assets/images/ui/our_garanties.png'),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _BigImageButton(asset: 'assets/images/ui/how_me_work.png'),
                  ),
                ],
              ),
            ),

            // Популярные бренды
            const SizedBox(height: 16),
            _SectionTitle('Популярные бренды', hot: true),
            _BrandStrip(items: const [
              ('assets/images/brands/nike.png', 'nike'),
              ('assets/images/brands/yeezy.png', 'yeezy'),
              ('assets/images/brands/nb.png', 'nb'),
              ('assets/images/brands/eye.png', 'eye'),
            ]),

            // Две кнопки
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _BigImageButton(
                      asset: 'assets/images/ui/how_check.png',
                      onTap: () => context.go('/articles'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: _BigImageButton(asset: 'assets/images/ui/full_finance.png'),
                  ),
                ],
              ),
            ),

            // Самые популярные позиции (топ-5 карточек демо)
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '🔥 Самые популярные позиции',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ...List.generate(5, (i) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
                child: _PopularCard(rank: i + 1),
              );
            }),

            const SizedBox(height: 96), // под навбар
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}

class _BigImageButton extends StatefulWidget {
  final String asset;
  final VoidCallback? onTap;
  const _BigImageButton({required this.asset, this.onTap});

  @override
  State<_BigImageButton> createState() => _BigImageButtonState();
}

class _BigImageButtonState extends State<_BigImageButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            widget.asset,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  final bool hot;
  const _SectionTitle(this.text, {this.hot = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Text(
        text,
        style: TextStyle(
          color: hot ? Colors.white : const Color(0xFFB0B6C0),
          fontSize: hot ? 16 : 13,
          fontWeight: hot ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}

class _BrandStrip extends StatelessWidget {
  final List<(String, String)> items; // (asset, brand)
  const _BrandStrip({required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150, // квадратные плитки ~ 9rem
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) {
          final (asset, brand) = items[i];
          return GestureDetector(
            onTap: () => context.go('/check?brand=$brand'),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                asset,
                width: 144,
                height: 144,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 144,
                  height: 144,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(gradient: blackGradient),
                  child: Text(
                    brand.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: items.length,
      ),
    );
  }
}

class _PopularCard extends StatelessWidget {
  final int rank;
  const _PopularCard({required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF171C24), Color(0xFF11151A)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Картинка + бейдж #rank
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/ui/balenciaga_track.png',
                  width: 160,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '#$rank',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          // Тексты + статистика
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),
                const Text(
                  'Balenciaga Track\n"White Orange"',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.check_circle, size: 18, color: Colors.white70),
                          SizedBox(width: 6),
                          Text('231'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _Badge(text: '43%', fg: Color(0xFF13CD90), bg: Color(0x4213CD90)),
                    const SizedBox(width: 8),
                    _Badge(text: '57%', fg: Color(0xFFFF3D41), bg: Color(0x42FF3D41)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color fg;
  final Color bg;
  const _Badge({required this.text, required this.fg, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
