#!/usr/bin/env bash
set -euo pipefail

# --- Директории ---
echo "📁 Создаю каталоги..."
mkdir -p assets/images/brands \
         assets/images/promo \
         assets/images/ui \
         assets/images/check \
         assets/icons \
         assets/lottie

mkdir -p lib/app \
         lib/core/constants \
         lib/core/utils \
         lib/core/widgets \
         lib/data/models \
         lib/data/sources/remote \
         lib/data/sources/local \
         lib/data/repositories \
         lib/features/home/widgets \
         lib/features/account/widgets \
         lib/features/check/controllers \
         lib/features/check/widgets/photos_step \
         lib/features/verdicts/widgets \
         lib/features/payment \
         lib/features/legal \
         lib/i18n \
         lib

mkdir -p test/unit test/widget

# --- Файлы-конфиги и заглушки ---

cat > analysis_options.yaml <<'EOF'
include: package:flutter_lints/flutter.yaml
analyzer:
  exclude:
    - '**.g.dart'
    - '**.freezed.dart'
EOF

cat > build.yaml <<'EOF'
targets:
  $default:
    builders:
      freezed:
        generate_for:
          - lib/**.dart
      json_serializable:
        generate_for:
          - lib/**.dart
EOF

cat > README.md <<'EOF'
# LegitCheck App (Flutter)
Скелет проекта. Контент файлов будет добавлен позже.
EOF

# --- entrypoint и bootstrap
cat > lib/main.dart <<'EOF'
// TODO: заполнить после генерации файлов
import 'package:flutter/material.dart';
import 'bootstrap.dart';

void main() async {
  await bootstrap();
}
EOF

cat > lib/bootstrap.dart <<'EOF'
// TODO: заполнить после генерации файлов
import 'package:flutter/material.dart';
import 'app/app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}
EOF

# --- приложение, роутер, тема
cat > lib/app/app.dart <<'EOF'
// TODO: заполнить после генерации файлов
import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'LegitCheck',
      theme: buildTheme(),
      routerConfig: buildRouter(),
      debugShowCheckedModeBanner: false,
    );
  }
}
EOF

cat > lib/app/router.dart <<'EOF'
// TODO: заполнить после генерации файлов
import 'package:go_router/go_router.dart';
import '../features/home/home_screen.dart';

GoRouter buildRouter() => GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
  ],
);
EOF

cat > lib/app/theme.dart <<'EOF'
// TODO: заполнить после генерации файлов
import 'package:flutter/material.dart';

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF0C0F16),
    fontFamily: 'Sans',
  );
}
EOF

# --- константы/утилиты/виджеты-заглушки
cat > lib/core/constants/app_colors.dart <<'EOF'
// TODO: заполнить палитру
class AppColors {
  static const bg = 0xFF0C0F16;
}
EOF

cat > lib/core/constants/app_gradients.dart <<'EOF'
// TODO: градиенты из макета
EOF

cat > lib/core/constants/app_sizes.dart <<'EOF'
// TODO: размеры/радиусы
EOF

cat > lib/core/constants/endpoints.dart <<'EOF'
// TODO: BASE_URL и эндпоинты API
class Endpoints {
  static const base = 'https://api.example.com';
}
EOF

cat > lib/core/utils/currency.dart <<'EOF'
// TODO: формат ₽ через intl
EOF

cat > lib/core/utils/date.dart <<'EOF'
// TODO: формат дат d.MM.yyyy
EOF

cat > lib/core/utils/validators.dart <<'EOF'
// TODO: валидаторы форм
EOF

cat > lib/core/widgets/app_scaffold.dart <<'EOF'
// TODO: общий каркас + нижняя навигация
import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;
  const AppScaffold({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Scaffold(body: child);
}
EOF

cat > lib/core/widgets/app_header.dart <<'EOF'
// TODO: шапка с каналом, балансом, аватаром
EOF

cat > lib/core/widgets/bottom_nav.dart <<'EOF'
// TODO: нижняя панель навигации
EOF

cat > lib/core/widgets/gradient_card.dart <<'EOF'
// TODO: универсальная карточка с градиентом
EOF

cat > lib/core/widgets/brand_chip.dart <<'EOF'
// TODO: «плитка» бренда (иконка + onTap)
EOF

cat > lib/core/widgets/toggle_switch.dart <<'EOF'
// TODO: переключатель «Базовые / Люкс»
EOF

cat > lib/core/widgets/progress_bar.dart <<'EOF'
// TODO: аним. прогрессбар шагов
EOF

cat > lib/core/widgets/primary_button.dart <<'EOF'
// TODO: основной градиент-кнопка
EOF

# --- data layer
cat > lib/data/models/user.dart <<'EOF'
// TODO: Freezed модель User
EOF

cat > lib/data/models/verdict.dart <<'EOF'
// TODO: Freezed модель Verdict
EOF

cat > lib/data/models/verdict_status.dart <<'EOF'
// TODO: enum LEGIT/FAKE
EOF

cat > lib/data/models/photo.dart <<'EOF'
// TODO: модель Photo
EOF

cat > lib/data/models/api_response.dart <<'EOF'
// TODO: обёртка ответа
EOF

cat > lib/data/sources/remote/dio_client.dart <<'EOF'
// TODO: настройка Dio
EOF

cat > lib/data/sources/remote/api_service.dart <<'EOF'
// TODO: REST методы
EOF

cat > lib/data/sources/local/prefs_store.dart <<'EOF'
// TODO: SharedPreferences store
EOF

cat > lib/data/repositories/user_repo.dart <<'EOF'
// TODO: UserRepository (me, balance, etc.)
EOF

cat > lib/data/repositories/verdicts_repo.dart <<'EOF'
// TODO: VerdictsRepository (list/detail/create)
EOF

# --- features: HOME
cat > lib/features/home/home_screen.dart <<'EOF'
// TODO: экран Главная
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Home')),
    );
  }
}
EOF

cat > lib/features/home/widgets/promo_carousel.dart <<'EOF'
// TODO: карусель
EOF

cat > lib/features/home/widgets/big_action_buttons.dart <<'EOF'
// TODO: две большие кнопки
EOF

cat > lib/features/home/widgets/brands_scroller.dart <<'EOF'
// TODO: горизонтальные скроллы брендов
EOF

cat > lib/features/home/widgets/popular_positions.dart <<'EOF'
// TODO: топ-5 карточек
EOF

# --- features: ACCOUNT
cat > lib/features/account/account_screen.dart <<'EOF'
// TODO: экран Кабинет
EOF

cat > lib/features/account/widgets/user_header.dart <<'EOF'
// TODO: виджет шапки юзера
EOF

cat > lib/features/account/widgets/balance_card.dart <<'EOF'
// TODO: карточка баланса
EOF

cat > lib/features/account/widgets/verdict_grid.dart <<'EOF'
// TODO: сетка вердиктов пользователя
EOF

# --- features: CHECK (мастер)
cat > lib/features/check/check_screen.dart <<'EOF'
// TODO: контейнер мастера
EOF

cat > lib/features/check/controllers/check_controller.dart <<'EOF'
// TODO: Riverpod Notifier для состояния мастера
EOF

cat > lib/features/check/widgets/brand_step.dart <<'EOF'
// TODO: шаг 1
EOF

cat > lib/features/check/widgets/type_step.dart <<'EOF'
// TODO: шаг 2
EOF

cat > lib/features/check/widgets/photos_step/photos_step.dart <<'EOF'
// TODO: шаг 3 контейнер
EOF

cat > lib/features/check/widgets/photos_step/sneakers_fields.dart <<'EOF'
// TODO: карточки загрузок кроссовок
EOF

cat > lib/features/check/widgets/photos_step/bag_fields.dart <<'EOF'
// TODO
EOF

cat > lib/features/check/widgets/photos_step/pants_fields.dart <<'EOF'
// TODO
EOF

cat > lib/features/check/widgets/photos_step/hoodie_fields.dart <<'EOF'
// TODO
EOF

cat > lib/features/check/widgets/photos_step/belt_fields.dart <<'EOF'
// TODO
EOF

cat > lib/features/check/widgets/extra_photos_block.dart <<'EOF'
// TODO: доп. фото multiple
EOF

cat > lib/features/check/widgets/comment_block.dart <<'EOF'
// TODO: комментарий
EOF

cat > lib/features/check/widgets/verdict_options.dart <<'EOF'
// TODO: тарифы + тумблер «обоснование»
EOF

cat > lib/features/check/widgets/order_summary.dart <<'EOF'
// TODO: сумма заказа
EOF

# --- features: VERDICTS
cat > lib/features/verdicts/verdicts_screen.dart <<'EOF'
// TODO: ввод 5-значного кода
EOF

cat > lib/features/verdicts/verdict_detail_screen.dart <<'EOF'
// TODO: детальная карточка + галерея
EOF

cat > lib/features/verdicts/widgets/code_inputs.dart <<'EOF'
// TODO: 5 инпутов-код
EOF

cat > lib/features/verdicts/widgets/verdict_header_card.dart <<'EOF'
// TODO
EOF

# --- features: PAYMENT
cat > lib/features/payment/payment_screen.dart <<'EOF'
// TODO: ввод суммы + переход в ЮKassa
EOF

cat > lib/features/payment/payment_success_screen.dart <<'EOF'
// TODO: экран успеха
EOF

cat > lib/features/payment/payment_error_screen.dart <<'EOF'
// TODO: экран ошибки
EOF

# --- features: LEGAL
cat > lib/features/legal/license_screen.dart <<'EOF'
// TODO: пользовательское соглашение
EOF

cat > lib/features/legal/privacy_screen.dart <<'EOF'
// TODO: политика конфиденциальности
EOF

# --- i18n
cat > lib/i18n/l10n.dart <<'EOF'
// TODO: строки RU
EOF

# --- корневые провайдеры
cat > lib/providers.dart <<'EOF'
// TODO: Riverpod providers DI
EOF

# --- тесты
cat > test/unit/currency_test.dart <<'EOF'
// TODO
EOF

cat > test/unit/validators_test.dart <<'EOF'
// TODO
EOF

cat > test/widget/router_test.dart <<'EOF'
// TODO
EOF

cat > test/widget/screens_smoke_test.dart <<'EOF'
// TODO
EOF

# --- Плейсхолдеры ассетов
touch assets/images/brands/.gitkeep \
      assets/images/promo/.gitkeep \
      assets/images/ui/.gitkeep \
      assets/images/check/.gitkeep \
      assets/icons/.gitkeep \
      assets/lottie/.gitkeep

echo "✅ Готово! Проект создан в $(pwd)"
echo "ℹ️ Далее: скажите «ПРОДОЛЖИ», и я дам содержимое pubspec.yaml и базовых файлов."
