// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Fast Spoon | PI-32';

  @override
  String get searchHint => 'Search dish or category...';

  @override
  String get nothingFound => 'No dishes found 🍽️';

  @override
  String get retry => 'Retry';

  @override
  String loadError(String error) {
    return 'Failed to load dishes.\nMake sure Spring Boot is running on port 5174.\n\nError: $error';
  }

  @override
  String get dishDescription => 'Dish description';

  @override
  String likeAdded(String name) {
    return 'Liked: $name ❤️';
  }

  @override
  String likeRemoved(String name) {
    return 'Removed from favorites: $name';
  }

  @override
  String get refreshTooltip => 'Refresh';
}
