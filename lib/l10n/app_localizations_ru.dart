// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Быстрая Ложка | ПИ-32';

  @override
  String get searchHint => 'Поиск блюда или категории...';

  @override
  String get nothingFound => 'Блюда не найдены 🍽️';

  @override
  String get retry => 'Повторить';

  @override
  String loadError(String error) {
    return 'Не удалось загрузить блюда.\nПроверь, запущен ли Spring Boot на порту 5174.\n\nОшибка: $error';
  }

  @override
  String get dishDescription => 'Описание блюда';

  @override
  String likeAdded(String name) {
    return 'Лайк поставлен: $name ❤️';
  }

  @override
  String likeRemoved(String name) {
    return 'Убрано из избранного: $name';
  }

  @override
  String get refreshTooltip => 'Обновить';
}
