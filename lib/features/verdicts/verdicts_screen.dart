import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../app/theme.dart';
import 'package:flutter/services.dart';

/// Экран ввода кода вердикта (порт verdicts.html).
class VerdictsScreen extends StatefulWidget {
  const VerdictsScreen({super.key});

  @override
  State<VerdictsScreen> createState() => _VerdictsScreenState();
}

class _VerdictsScreenState extends State<VerdictsScreen> {
  final _controllers = List.generate(5, (_) => TextEditingController());
  final _nodes = List.generate(5, (_) => FocusNode());
  bool _allFilled = false;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(_handleChange);
    }
    // автофокус на первом
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_nodes.isNotEmpty) _nodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _handleChange() {
    final filled = _controllers.every((c) => c.text.trim().isNotEmpty);
    if (filled != _allFilled) {
      setState(() => _allFilled = filled);
    }
  }

  void _onKeyChanged(int index, String value) {
    if (value.isNotEmpty) {
      // оставляем только 1 символ
      if (value.length > 1) {
        _controllers[index].text = value.substring(value.length - 1);
        _controllers[index].selection = TextSelection.collapsed(offset: 1);
      }
      // фокус вперёд
      if (index < _nodes.length - 1) {
        _nodes[index + 1].requestFocus();
      } else {
        _nodes[index].unfocus();
      }
    }
    _handleChange();
  }

  void _onBackspace(int index, RawKeyEvent e) {
    if (e is! RawKeyDownEvent) return;
    if (e.logicalKey.keyLabel.toLowerCase() == 'backspace') {
      if (_controllers[index].text.isEmpty && index > 0) {
        _nodes[index - 1].requestFocus();
        _controllers[index - 1].text = '';
      }
    }
  }

  String get _code =>
      _controllers.map((c) => c.text.trim()).join().toUpperCase();

  @override
  Widget build(BuildContext context) {
    const balance = 0;
    const avatarUrl = '';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Шапка
            SliverToBoxAdapter(
              child: AppHeader(balance: balance, avatarUrl: avatarUrl),
            ),

            // Картинка-заглушка сверху (как phone.png)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 16 / 6,
                    child: Image.asset(
                      'assets/images/ui/phone.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFF11151A),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Заголовки и инпуты
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Вердикты',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Введите код вердикта, чтобы проверить оригинальность изделия',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF464F5D),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(child: _CodeInputs(
                      controllers: _controllers,
                      nodes: _nodes,
                      onChanged: _onKeyChanged,
                      onBackspace: _onBackspace,
                    )),
                    const SizedBox(height: 16),

                    // Кнопка Проверить
                    Center(
                      child: GestureDetector(
                        onTap: _allFilled
                            ? () => context.go('/verdict/$_code')
                            : null,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 48,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            gradient: _allFilled
                                ? const LinearGradient(
                                    begin: Alignment(-0.7, -0.7),
                                    end: Alignment(0.9, 0.9),
                                    colors: [
                                      Color(0xFF0CC88B),
                                      Color(0xFF1D785B),
                                    ],
                                  )
                                : const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF171C24),
                                      Color(0xFF11151A),
                                    ],
                                  ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            'Проверить',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: _allFilled
                                  ? Colors.white
                                  : const Color(0xFF464F5D),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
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

class _CodeInputs extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> nodes;
  final void Function(int index, String value) onChanged;
  final void Function(int index, RawKeyEvent e) onBackspace;

  const _CodeInputs({
    required this.controllers,
    required this.nodes,
    required this.onChanged,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: List.generate(5, (i) {
        return SizedBox(
          width: 64,
          height: 56,
          child: RawKeyboardListener(
            focusNode: FocusNode(),
            onKey: (e) => onBackspace(i, e),
            child: TextField(
              controller: controllers[i],
              focusNode: nodes[i],
              onChanged: (v) => onChanged(i, v),
              textAlign: TextAlign.center,
              maxLength: 1,
              keyboardType: TextInputType.text,
              textInputAction:
                  i < 4 ? TextInputAction.next : TextInputAction.done,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              decoration: InputDecoration(
                counterText: '',
                hintText: '*',
                hintStyle: const TextStyle(color: Colors.white24),
                filled: true,
                fillColor: const Color(0xFF171C24),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
