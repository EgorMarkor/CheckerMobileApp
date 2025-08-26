/// Константы размеров: отступы, радиусы, высоты.
/// Помогает держать единый ритм интерфейса.
class AppSizes {
  // Базовая сетка отступов (8pt grid)
  static const double xxs = 4;
  static const double xs  = 8;
  static const double sm  = 12;
  static const double md  = 16;
  static const double lg  = 20;
  static const double xl  = 24;
  static const double xxl = 32;
  static const double xxxl = 40;

  // Радиусы
  static const double rSm = 10;
  static const double rMd = 16;
  static const double rLg = 20;
  static const double rXl = 24;
  static const double rPill = 999; // для капсул/аватаров

  // Высоты элементов
  static const double hButton = 56;
  static const double hInput  = 56;
  static const double hChip   = 40;

  // Толщина рамок
  static const double borderThin = 1;
  static const double borderThick = 2;

  // Тени (размеры blur/offset в одном месте — если будете использовать)
  static const double shadowBlur = 16;
  static const double shadowOffsetY = 6;
}
