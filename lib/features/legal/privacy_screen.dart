import 'package:flutter/material.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/gradient_card.dart';
import '../../app/theme.dart';

/// Политика конфиденциальности (порт из confident/license страниц стиля)
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const balance = 0;
    const avatarUrl = '';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: AppHeader(balance: balance, avatarUrl: avatarUrl)),

            // Заголовок с иконкой
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: const [
                    Icon(Icons.description, size: 18, color: Colors.white70),
                    SizedBox(width: 8),
                    Text(
                      'Политика конфиденциальности',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Контент
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                child: GradientCard(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      _H2('1. Общие положения'),
                      _P(
                        'Настоящая Политика конфиденциальности определяет порядок обработки и защиты персональной информации пользователей приложения. '
                        'Мы соблюдаем требования применимого законодательства и обрабатываем данные строго в необходимых целях.',
                      ),

                      _H2('2. Какие данные мы собираем'),
                      _UL(items: [
                        'Идентификаторы аккаунта (ID Telegram / внутренний ID).',
                        'Имя и аватар, предоставленные платформой.',
                        'Технические данные устройства (модель, ОС, версия приложения, язык).',
                        'Платёжные события и баланс в приложении.',
                        'Загруженные пользователем изображения и комментарии для проверки.',
                      ]),

                      _H2('3. Цели обработки'),
                      _UL(items: [
                        'Предоставление сервиса проверки подлинности и формирование вердиктов.',
                        'Обеспечение работы приложения, аналитика и улучшение качества.',
                        'Информирование о статусе заказов и важных изменениях.',
                        'Выполнение требований законодательства (в т.ч. бухгалтерский учёт).',
                      ]),

                      _H2('4. Хранение и защита'),
                      _P(
                        'Данные хранятся на защищённых серверах. Мы применяем организационные и технические меры для предотвращения '
                        'несанкционированного доступа, изменения, раскрытия или уничтожения информации.',
                      ),

                      _H2('5. Передача третьим лицам'),
                      _P(
                        'Мы не передаём персональные данные третьим лицам, за исключением случаев, предусмотренных законом, '
                        'а также случаев, когда это необходимо для оказания услуг (платёжные провайдеры, облачные хранилища), при этом такие лица обязуются '
                        'соблюдать конфиденциальность и безопасность данных.',
                      ),

                      _H2('6. Права пользователя'),
                      _UL(items: [
                        'Получить информацию об обработке ваших данных.',
                        'Требовать исправления неточных персональных данных.',
                        'Запросить удаление данных, если это не противоречит закону.',
                        'Отозвать согласие на обработку (если обработка основана на согласии).',
                      ]),

                      _H2('7. Cookies и аналогичные технологии'),
                      _P(
                        'Приложение может использовать идентификаторы сессии и иные технические маркеры для стабильной работы и аналитики. '
                        'Вы можете ограничить их использование в настройках устройства; это может повлиять на функциональность.',
                      ),

                      _H2('8. Обновления политики'),
                      _P(
                        'Мы можем периодически обновлять Политику. Актуальная версия доступна в приложении. '
                        'При существенных изменениях уведомим пользователей удобным способом.',
                      ),

                      _H2('9. Контакты'),
                      _P(
                        'По вопросам обработки персональных данных вы можете связаться с нами через наш Telegram-аккаунт @legitcheck или форму обратной связи.',
                      ),
                    ],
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

// ======= Текстовые помощники для единообразного стиля =======

class _H2 extends StatelessWidget {
  final String text;
  const _H2(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFD8D8DF),
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1.25,
        ),
      ),
    );
  }
}

class _P extends StatelessWidget {
  final String text;
  const _P(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        textAlign: TextAlign.justify,
        style: const TextStyle(
          color: Color(0xFFD8D8DF),
          fontSize: 16,
          height: 1.35,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _UL extends StatelessWidget {
  final List<String> items;
  const _UL({required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  ',
                        style: TextStyle(
                          color: Color(0xFFD8D8DF),
                          fontSize: 16,
                          height: 1.35,
                        )),
                    Expanded(
                      child: Text(
                        e,
                        style: const TextStyle(
                          color: Color(0xFFD8D8DF),
                          fontSize: 16,
                          height: 1.35,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
