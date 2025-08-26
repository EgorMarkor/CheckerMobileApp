import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/gradient_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/progress_bar.dart';

/// Мастер «Проверки» — порт check.html
class CheckScreen extends StatefulWidget {
  const CheckScreen({
    super.key,
    this.initialBrand,
  });

  final String? initialBrand;

  @override
  State<CheckScreen> createState() => _CheckScreenState();
}

class _CheckScreenState extends State<CheckScreen> {
  // ======== Демоданные пользователя ========
  int balance = 0; // подставьте реальный баланс пользователя

  // ======== Состояния мастера ========
  int step = 1;
  String? selectedBrand;
  _Tier tier = _Tier.basic;
  ItemType? type;

  // Фотки по слотам для каждого типа
  final Map<ItemType, List<_PhotoSlot>> _slots = {
    ItemType.sneakers: [
      _PhotoSlot('Внешняя сторона', 'Сфотографируйте кроссовок с внешней стороны',
          'assets/images/check/external_boots.png'),
      _PhotoSlot('Внутренняя сторона', 'Сфотографируйте кроссовок с внутренней стороны',
          'assets/images/check/internal_boots.png'),
      _PhotoSlot('Носок', 'Сфотографируйте кроссовок со стороны носка',
          'assets/images/check/sock_boots.png'),
      _PhotoSlot('Вид сзади', 'Сфотографируйте кроссовок сзади',
          'assets/images/check/behind_boots.png'),
      _PhotoSlot('Подошва', 'Сфотографируйте подошву кроссовка',
          'assets/images/check/sole_boots.png'),
      _PhotoSlot('Внутренняя бирка', 'Сфотографируйте внутреннюю бирку кроссовка',
          'assets/images/check/internal_tag_boots.png'),
      _PhotoSlot('Бирка на коробке', 'Сфотографируйте бирку на коробке от кроссовок',
          'assets/images/check/outside_tag_boots.png'),
    ],
    ItemType.bag: [
      _PhotoSlot('Общий вид', 'Сфотографируйте общий вид сумки',
          'assets/images/check/full_bag.png'),
      _PhotoSlot('Молния/застёжка', 'Сфотографируйте молнию или застёжку сумки',
          'assets/images/check/lighting_bags.png'),
      _PhotoSlot('Логотип/принт', 'Сфотографируйте логотип/принт сумки',
          'assets/images/check/logo_bag.png'),
    ],
    ItemType.pants: [
      _PhotoSlot('Общий вид', 'Сфотографируйте общий вид штанов',
          'assets/images/check/full_pants.png'),
      _PhotoSlot('Логотип/принт', 'Сфотографируйте логотип/принт штанов',
          'assets/images/check/logo_pants.png'),
    ],
    ItemType.hoodie: [
      _PhotoSlot('Общий вид', 'Сфотографируйте общий вид худи',
          'assets/images/check/full_hoodie.png'),
      _PhotoSlot('Логотип/принт', 'Сфотографируйте логотип/принт худи',
          'assets/images/check/logo_hoodie.png'),
      _PhotoSlot('Шейные бирки', 'Сфотографируйте шейные бирки худи',
          'assets/images/check/neck_tags_hoodie.png'),
      _PhotoSlot('Нижние бирки', 'Сфотографируйте нижние бирки худи',
          'assets/images/check/side_tags_hoodie.png'),
    ],
    ItemType.belt: [
      _PhotoSlot('Общий вид', 'Сфотографируйте общий вид ремня',
          'assets/images/check/full_belt.png'),
      _PhotoSlot('Логотип/принт', 'Сфотографируйте логотип/принт ремня',
          'assets/images/check/logo_belt.png'),
    ],
  };

  // Доп. фото + комментарий
  final List<XFile> _additional = [];
  final TextEditingController _commentCtrl = TextEditingController();

  // Выбор тарифа/опций
  final Map<String, int> _tariffPrices = {
    '24h': 450,
    '15min-expensive': 650,
    '15min-basic': 600,
  };
  String? _selectedTariff;
  bool _needReason = false; // обоснование вердикта
  final int _reasonCost = 150;

  // Превью для шапки на шагах 3–4
  XFile? _firstPicked;

  // picker
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // Прочитать brand из query-параметра, если есть
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final uri = GoRouterState.of(context).uri;
      final b = uri.queryParameters['brand'];
      if (b != null && b.isNotEmpty) {
        setState(() {
          selectedBrand = b;
          step = 2;
        });
      }
    });
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  // ======== БИЛД ========
  @override
  Widget build(BuildContext context) {
    final progress = switch (step) { 1 => .20, 2 => .40, 3 => .60, 4 => .80, _ => .0 };

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: AppHeader(balance: balance, avatarUrl: '')),

            // Заголовок + прогресс
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_titleForStep(step),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    StepProgressBar(value: progress),
                  ],
                ),
              ),
            ),

            // Контент шагов
            if (step == 1) _buildStep1(),
            if (step == 2) _buildStep2(),
            if (step == 3) _buildStep3(),
            if (step == 4) _buildStep4(),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }

  // ======== STEP 1: выбор бренда ========
  Widget _buildStep1() {
    final basicBrands = const [
      ('assets/images/brands/jordan.png', 'jordan'),
      ('assets/images/brands/champion.png', 'champion'),
      ('assets/images/brands/palmangels.png', 'palmangels'),
      ('assets/images/brands/yeezy.png', 'yeezy'),
      ('assets/images/brands/nike.png', 'nike'),
      ('assets/images/brands/stoneisland.png', 'stoneisland'),
      ('assets/images/brands/nb.png', 'nb'),
      ('assets/images/brands/eye.png', 'eye'),
      ('assets/images/brands/puma.png', 'puma'),
      ('assets/images/brands/supreme.png', 'supreme'),
    ];
    final luxuryBrands = const [
      ('assets/images/brands/louisvuitton.png', 'louisvuitton'),
      ('assets/images/brands/vetements.png', 'vetements'),
      ('assets/images/brands/dg.png', 'dg'),
      ('assets/images/brands/balenciaga.png', 'balenciaga'),
      ('assets/images/brands/miumiu.png', 'miumiu'),
      ('assets/images/brands/dior.png', 'dior'),
      ('assets/images/brands/cartier.png', 'cartier'),
      ('assets/images/brands/bottega.png', 'bottega'),
      ('assets/images/brands/gucci.png', 'gucci'),
      ('assets/images/brands/moncler.png', 'moncler'),
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          children: [
            // Переключатель Basic/Lux
            Container(
              height: 60,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF0C0F14),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    alignment: tier == _Tier.basic ? Alignment.centerLeft : Alignment.centerRight,
                    child: Container(
                      width: MediaQuery.of(context).size.width - 16 * 2 - 6 * 2,
                      height: 48,
                      padding: const EdgeInsets.all(6),
                      alignment: Alignment.center,
                      child: FractionallySizedBox(
                        widthFactor: 0.5,
                        heightFactor: 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF171C23),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => tier = _Tier.basic),
                          child: Center(
                            child: Text(
                              'Базовые',
                              style: TextStyle(
                                color: tier == _Tier.basic
                                    ? Colors.white
                                    : const Color(0xFFB0B6C0),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => tier = _Tier.luxury),
                          child: Center(
                            child: Text(
                              'Люкс',
                              style: TextStyle(
                                color: tier == _Tier.luxury
                                    ? Colors.white
                                    : const Color(0xFFB0B6C0),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Сетка брендов
            _BrandGrid(
              items: (tier == _Tier.basic ? basicBrands : luxuryBrands),
              onTap: (brand) => setState(() {
                selectedBrand = brand;
                step = 2;
              }),
            ),
          ],
        ),
      ),
    );
  }

  // ======== STEP 2: выбор типа ========
  Widget _buildStep2() {
    final types = const [
      ('assets/images/check/sneakers_pl.png', ItemType.sneakers),
      ('assets/images/check/bag.png', ItemType.bag),
      ('assets/images/check/pants.png', ItemType.pants),
      ('assets/images/check/hoodie.png', ItemType.hoodie),
      ('assets/images/check/belt.png', ItemType.belt),
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final t in types)
                  GestureDetector(
                    onTap: () => setState(() {
                      type = t.$2;
                      step = 3;
                    }),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        t.$1,
                        width: (MediaQuery.of(context).size.width - 16 * 2 - 12 * 2) / 3,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: (MediaQuery.of(context).size.width - 16 * 2 - 12 * 2) / 3,
                          height: 100,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(gradient: blackGradient),
                          child: Text(
                            t.$2.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ======== STEP 3: загрузка фото + коммент ========
  Widget _buildStep3() {
    final currentSlots = type != null ? _slots[type] ?? [] : <_PhotoSlot>[];

    return SliverList(
      delegate: SliverChildListDelegate.fixed([
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              // Слоты фото (каждый — карточка)
              for (final s in currentSlots)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SlotCard(
                    slot: s,
                    onPick: () async {
                      final x = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
                      if (x != null) {
                        setState(() {
                          s.file = x;
                          _firstPicked ??= x;
                        });
                      }
                    },
                  ),
                ),
            ],
          ),
        ),

        // Дополнительные фото
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: GradientCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Дополнительные фотографии',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                const Text(
                  'Загрузите дополнительные фото, которые могут помочь при проверке',
                  style: TextStyle(color: Color(0xFFB0B6C0)),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final f in _additional)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(f.path),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    _AddMoreTile(
                      onTap: () async {
                        final imgs = await _picker.pickMultiImage(imageQuality: 85);
                        if (imgs.isNotEmpty) {
                          setState(() {
                            _additional.addAll(imgs);
                            _firstPicked ??= imgs.first;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Комментарий
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Комментарий',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextField(
                controller: _commentCtrl,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Введите текст...',
                  hintStyle: const TextStyle(color: Color(0xFF8A9099)),
                  filled: true,
                  fillColor: const Color(0xFF0C0F14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ],
          ),
        ),

        // Кнопка «Продолжить» -> step 4
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: PrimaryButton(
            label: 'Продолжить',
            onPressed: () => setState(() => step = 4),
          ),
        ),
      ]),
    );
  }

  // ======== STEP 4: выбор тарифа / итог ========
  Widget _buildStep4() {
    final preview = _firstPicked;

    final sumBase = _selectedTariff != null ? _tariffPrices[_selectedTariff] ?? 0 : 0;
    final sumReason = _needReason ? _reasonCost : 0;
    final total = sumBase + sumReason;

    final needTopUp = total > balance;
    final topUp = (total - balance).clamp(0, 1 << 31);

    return SliverList(
      delegate: SliverChildListDelegate.fixed([
        // Итоговая карточка
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: GradientCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Левый столбец
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Muted('Категория'),
                      Text(
                        type?.name ?? '–',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _Muted('Бренд'),
                      Text(
                        selectedBrand ?? '–',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _Muted('Модель'),
                      const Text(
                        '–',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Превью
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: preview != null
                      ? Image.file(
                          File(preview.path),
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 120,
                          height: 120,
                          color: const Color(0xFF11151A),
                          child: const Icon(Icons.photo, color: Colors.white30),
                        ),
                ),
              ],
            ),
          ),
        ),

        // Переключатель "Обоснование вердикта"
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF0C0F14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Обоснование вердикта',
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      SizedBox(height: 4),
                      Text('+150 ₽', style: TextStyle(color: Color(0xFF13CD90))),
                    ],
                  ),
                ),
                Switch(
                  value: _needReason,
                  onChanged: (v) => setState(() => _needReason = v),
                  activeColor: const Color(0xFF0FC288),
                ),
              ],
            ),
          ),
        ),

        // Карточки тарифов
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: _TariffGrid(
            selected: _selectedTariff,
            onSelected: (id) => setState(() => _selectedTariff = id),
          ),
        ),

        // Итого
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Column(
            children: [
              _SummaryRow(label: 'Сумма заказа', value: '$sumBase ₽'),
              const SizedBox(height: 8),
              _SummaryRow(label: 'Обоснование вердикта', value: '$sumReason ₽'),
              const SizedBox(height: 8),
              const Divider(color: Color(0x22FFFFFF)),
              const SizedBox(height: 8),
              _SummaryRow(
                label: 'Сумма заказа',
                value: '$total ₽',
                big: true,
              ),
            ],
          ),
        ),

        // Кнопки
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              if (needTopUp)
                PrimaryButton(
                  label: 'Пополнить на $topUp ₽',
                  onPressed: () => context.go('/payment'),
                )
              else
                PrimaryButton(
                  label: 'Продолжить',
                  onPressed: total > 0
                      ? () {
                          // Имитация создания вердикта
                          _submitOrder();
                        }
                      : null,
                ),
            ],
          ),
        ),
      ]),
    );
  }

  // ======== HELPERS ========
  String _titleForStep(int s) => switch (s) {
        1 => 'Выберите бренд',
        2 => 'Выберите тип вещи',
        3 => 'Загрузите фото и комментарий',
        4 => 'Оформление заказа',
        _ => '',
      };

  void _submitOrder() {
    // Здесь отправьте FormData/мультипарт на ваш API
    // Мы просто покажем Snackbar и уйдём на /verdicts
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Заявка отправлена')),
    );
    context.go('/verdicts');
  }
}

// ======== ВСПОМОГАТЕЛЬНЫЕ ВИДЖЕТЫ ========

class _BrandGrid extends StatelessWidget {
  final List<(String, String)> items; // (asset, brandKey)
  final ValueChanged<String> onTap;
  const _BrandGrid({required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final itemW = (width - 16 * 2 - 12 * 2) / 3;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final (asset, brand) in items)
          GestureDetector(
            onTap: () => onTap(brand),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                asset,
                width: itemW,
                height: itemW,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: itemW,
                  height: itemW,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(gradient: blackGradient),
                  child: Text(
                    brand.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SlotCard extends StatelessWidget {
  final _PhotoSlot slot;
  final VoidCallback onPick;

  const _SlotCard({required this.slot, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return GradientCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Иконка-схема
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: slot.file == null
                ? Image.asset(
                    slot.hintAsset,
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 96,
                      height: 96,
                      color: const Color(0xFF11151A),
                    ),
                  )
                : Image.file(
                    File(slot.file!.path),
                    width: 96,
                    height: 96,
                    fit: BoxFit.cover,
                  ),
          ),
          const SizedBox(width: 12),

          // Тексты + кнопка
          Expanded(
            child: SizedBox(
              height: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(slot.title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(
                    slot.subtitle,
                    style: const TextStyle(color: Color(0xFFB0B6C0)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onPick,
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0x1A13CD90), // #13CD900F ~ 10%
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset('assets/icons/camera.svg', width: 26, height: 26),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddMoreTile extends StatelessWidget {
  final VoidCallback onTap;
  const _AddMoreTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFF0C0F14),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: const Icon(Icons.add, color: Colors.white70),
      ),
    );
  }
}

class _TariffGrid extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelected;

  const _TariffGrid({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: const [
        _TariffCard(
          id: '24h',
          title: '24 часа',
          price: '450 ₽',
          iconAsset: 'assets/images/check/lupa.png',
        ),
        _TariffCard(
          id: '15min-expensive',
          title: '15 минут',
          price: '650 ₽',
          iconAsset: 'assets/images/check/clock.png',
        ),
        _TariffCard(
          id: '15min-basic',
          title: '15 минут',
          price: '600 ₽',
          iconAsset: 'assets/images/check/almaz.png',
        ),
      ],
    ).withSelection(selected, onSelected);
  }
}

extension on Widget {
  /// Хелпер для выбора карточек тарифа: инъекция selected/onSelected в дочерние _TariffCard.
  Widget withSelection(String? selected, ValueChanged<String> onSelected) {
    return Builder(
      builder: (context) {
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: (this as Wrap).children.map((child) {
            if (child is _TariffCard) {
              return _TariffCard(
                id: child.id,
                title: child.title,
                price: child.price,
                iconAsset: child.iconAsset,
                selected: selected == child.id,
                onTap: () => onSelected(child.id),
              );
            }
            return child;
          }).toList(),
        );
      },
    );
  }
}

class _TariffCard extends StatelessWidget {
  final String id;
  final String title;
  final String price;
  final String iconAsset;
  final bool selected;
  final VoidCallback? onTap;

  const _TariffCard({
    required this.id,
    required this.title,
    required this.price,
    required this.iconAsset,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (MediaQuery.of(context).size.width - 16 * 2 - 12 * 2) / 3,
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
                  begin: Alignment(-0.7, -0.7),
                  end: Alignment(0.9, 0.9),
                  colors: [Color(0xFF0CC88B), Color(0xFF1D785B)],
                )
              : const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF171C24), Color(0xFF11151A)],
                ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? Colors.transparent : Colors.white.withOpacity(0.12),
          ),
        ),
        child: Column(
          children: [
            // индикатор selected — галочка
            Align(
              alignment: Alignment.topRight,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF13CD90) : Colors.transparent,
                  border: Border.all(color: const Color(0xFF777F8A)),
                  shape: BoxShape.circle,
                ),
                child: selected
                    ? const Icon(Icons.check, size: 14, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white70 : const Color(0xFFB0B6C0),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              price,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Image.asset(
                iconAsset,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool big;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.big = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style:
              TextStyle(color: const Color(0xFFB0B6C0), fontSize: big ? 16 : 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: big ? 18 : 14,
            fontWeight: big ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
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

// ======== МОДЕЛИ/ЕНУМЫ ========

enum _Tier { basic, luxury }

enum ItemType { sneakers, bag, pants, hoodie, belt }

class _PhotoSlot {
  final String title;
  final String subtitle;
  final String hintAsset;
  XFile? file;

  _PhotoSlot(this.title, this.subtitle, this.hintAsset);
}
