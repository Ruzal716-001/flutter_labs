import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bloc/dishes_bloc.dart';
import 'bloc/dishes_event.dart';
import 'l10n/app_localizations.dart';
import 'repositories/dish_repository.dart';
import 'screens/dishes_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final savedLang = prefs.getString('app_locale') ?? 'ru';

  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2:5174',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  final DishRepository dishRepository = DishRepositoryImpl(dio);

  runApp(
    MyApp(
      dishRepository: dishRepository,
      prefs: prefs,
      initialLocale: Locale(savedLang),
    ),
  );
}

class MyApp extends StatefulWidget {
  final DishRepository dishRepository;
  final SharedPreferences prefs;
  final Locale initialLocale;

  const MyApp({
    super.key,
    required this.dishRepository,
    required this.prefs,
    required this.initialLocale,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
  }

  void _toggleLocale() {
    setState(() {
      _locale = _locale.languageCode == 'ru'
          ? const Locale('en')
          : const Locale('ru');
    });
    widget.prefs.setString('app_locale', _locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      DishesBloc(widget.dishRepository, widget.prefs)..add(LoadDishesEvent()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: _locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
          useMaterial3: true,
        ),
        home: DishesScreen(
          currentLocale: _locale,
          onToggleLocale: _toggleLocale,
        ),
      ),
    );
  }
}