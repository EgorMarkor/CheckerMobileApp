import 'package:flutter/material.dart';
import '../../core/widgets/app_header.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/gradient_card.dart';
import '../../app/theme.dart';

/// Пользовательское соглашение (порт license_sogl.html)
class LicenseScreen extends StatelessWidget {
  const LicenseScreen({super.key});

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
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Icon(Icons.description, size: 18, color: Colors.white70),
                    SizedBox(width: 8),
                    Text(
                      'Пользовательское соглашение',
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
                        'Настоящее Пользовательское соглашение (далее — «Соглашение») регулирует отношения между '
                        'пользователем приложения и администрацией сервиса. Используя приложение, вы подтверждаете, '
                        'что ознакомились с условиями и принимаете их.',
                      ),

                      _H2('2. Термины'),
                      _UL(items: [
                        '«Сервис» — программное обеспечение и сопутствующие материалы, доступные пользователю.',
                        '«Пользователь» — физическое лицо, использующее Сервис.',
                        '«Вердикт» — результат проверки подлинности, сформированный по загруженным данным.',
                      ]),

                      _H2('3. Предмет Соглашения'),
                      _P(
                        'Администрация предоставляет Пользователю доступ к функциональности Сервиса, в том числе '
                        'оформление заявок на проверку и получение вердиктов. Конкретный состав функций может изменяться.',
                      ),

                      _H2('4. Права и обязанности Пользователя'),
                      _UL(items: [
                        'Предоставлять достоверную информацию и не нарушать права третьих лиц.',
                        'Не использовать Сервис для противоправной деятельности.',
                        'Соблюдать авторские и смежные права на материалы, которые загружаются в Сервис.',
                        'Самостоятельно обеспечивать конфиденциальность данных учётной записи.',
                      ]),

                      _H2('5. Права и обязанности Администрации'),
                      _UL(items: [
                        'Обеспечивать работоспособность Сервиса в пределах разумной ответственности.',
                        'Модифицировать функциональность, интерфейс и правила использования без предварительного уведомления.',
                        'Ограничивать доступ при нарушении Соглашения или требований закона.',
                      ]),

                      _H2('6. Оплата и баланс'),
                      _P(
                        'Пополнение баланса осуществляется через сторонних платёжных провайдеров. Стоимость услуг, '
                        'условия списания и возвратов указываются в интерфейсе и/или соответствующих правилах. '
                        'Комиссии провайдера могут взиматься отдельно.',
                      ),

                      _H2('7. Ответственность'),
                      _P(
                        'Сервис предоставляется «как есть». Администрация не несёт ответственности за косвенные убытки, '
                        'а также за действия третьих лиц, в том числе провайдеров связи и платёжных систем. '
                        'Пользователь несёт ответственность за свои действия в Сервисе и достоверность загружаемых данных.',
                      ),

                      _H2('8. Интеллектуальная собственность'),
                      _P(
                        'Исключительные права на программный код, дизайн и иные материалы Сервиса принадлежат Администрации '
                        'или иным правообладателям. Копирование и распространение без согласия запрещены.',
                      ),

                      _H2('9. Обработка персональных данных'),
                      _P(
                        'Обработка персональных данных осуществляется в соответствии с Политикой конфиденциальности. '
                        'Используя Сервис, вы выражаете согласие на обработку данных на условиях указанной Политики.',
                      ),

                      _H2('10. Изменение условий'),
                      _P(
                        'Администрация может обновлять Соглашение. Новая редакция вступает в силу с момента публикации в приложении, '
                        'если иное не предусмотрено. Рекомендуем периодически проверять актуальность условий.',
                      ),

                      _H2('11. Заключительные положения'),
                      _P(
                        'К отношениям сторон применяется применимое право. Споры разрешаются в претензионном порядке, '
                        'а при недостижении соглашения — в суде по установленной подсудности.',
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

// ======= Примитивы форматирования текста (локальные) =======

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
