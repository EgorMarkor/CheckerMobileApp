import 'package:flutter/material.dart';
import 'package:photo_view/photo_view_gallery.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/gradient_card.dart';
import 'package:photo_view/photo_view.dart';


/// Детальная страница вердикта (порт verdict.html)
/// Ожидает 5-символьный код вердикта через роут параметр.
class VerdictDetailScreen extends StatelessWidget {
  final String code;
  const VerdictDetailScreen({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    // MOCK: подставляем фиктивные данные. В реальном приложении — запрос по коду.
    final v = _mockByCode(code);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Шапка
            const SliverToBoxAdapter(
              child: AppHeader(balance: 0, avatarUrl: ''),
            ),

            // Заголовок «Отчёт найден»
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: _FoundBanner(),
              ),
            ),

            // Карточка с категорией/брендом/моделью + превью
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: GradientCard(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      // Текстовые поля
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _Muted('Категория'),
                            Text(
                              v.category,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const _Muted('Бренд'),
                            Text(
                              v.brand,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const _Muted('Модель'),
                            Text(
                              v.model,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Превью (первая фотка)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          v.photos.first,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 120,
                            height: 120,
                            color: const Color(0xFF11151A),
                            child: const Icon(Icons.photo, color: Colors.white30),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Подзаголовок «Фотографии в отчете»
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  'Фотографии в отчете',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // Сетка превью 3xN
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final img = v.photos[index];
                    return _Thumb(
                      asset: img,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => _GalleryScreen(
                              images: v.photos,
                              initialIndex: index,
                            ),
                          ),
                        );
                      },
                    );
                  },
                  childCount: v.photos.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }

  _VerdictDetail _mockByCode(String c) {
    // простая заглушка для демонстрации
    return _VerdictDetail(
      code: c,
      category: 'sneakers',
      brand: 'balenciaga',
      model: 'Track "White Orange"',
      photos: List.generate(9, (_) => 'assets/images/ui/balenciaga_track.png'),
    );
  }
}

class _FoundBanner extends StatelessWidget {
  const _FoundBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment(-0.7, -0.7),
          end: Alignment(0.9, 0.9),
          colors: [
            Color(0x1A0CC88B), // зелёный с прозрачностью
            Color(0x1A1D785B),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
        'Отчёт найден',
        style: TextStyle(
          color: Color(0xFF10B781),
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
    );
  }
}

class _Muted extends StatelessWidget {
  final String text;
  const _Muted(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFFB0B6C0),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  final String asset;
  final VoidCallback onTap;
  const _Thumb({required this.asset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: const Color(0xFF11151A),
            child: const Icon(Icons.photo, color: Colors.white30),
          ),
        ),
      ),
    );
  }
}

/// Полноэкранная галерея, аналог fancybox: свайп между фото, zoom.
/// Использует photo_view.
class _GalleryScreen extends StatefulWidget {
  final List<String> images;
  final int initialIndex;
  const _GalleryScreen({
    required this.images,
    this.initialIndex = 0,
  });

  @override
  State<_GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<_GalleryScreen> {
  late final PageController _pageController =
      PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('${_index + 1}/${widget.images.length}'),
      ),
      body: PhotoViewGallery.builder(
        itemCount: widget.images.length,
        pageController: _pageController,
        builder: (context, i) {
          return PhotoViewGalleryPageOptions(
            imageProvider: AssetImage(widget.images[i]),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 3,
          );
        },
        onPageChanged: (i) => setState(() => _index = i),
        backgroundDecoration: const BoxDecoration(color: Colors.black),
      ),
    );
  }
}

class _VerdictDetail {
  final String code;
  final String category;
  final String brand;
  final String model;
  final List<String> photos;

  _VerdictDetail({
    required this.code,
    required this.category,
    required this.brand,
    required this.model,
    required this.photos,
  });
}
