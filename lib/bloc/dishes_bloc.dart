import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../repositories/dish_repository.dart';
import 'dishes_event.dart';
import 'dishes_state.dart';

class DishesBloc extends Bloc<DishesEvent, DishesState> {
  static const _likedPrefsKey = 'liked_dish_ids';

  final DishRepository _repository;
  final SharedPreferences _prefs;
  final Set<String> _likedIds = {};
  String _currentQuery = '';

  DishesBloc(this._repository, this._prefs)
      : super(
    DishesInitial(
      likedIds: (_prefs.getStringList(_likedPrefsKey) ?? []).toSet(),
    ),
  ) {
    // Загружаем сохранённые лайки из SharedPreferences при старте
    _likedIds.addAll(_prefs.getStringList(_likedPrefsKey) ?? []);

    on<LoadDishesEvent>(_onLoadDishes);
    on<RefreshDishesEvent>(_onRefreshDishes);
    on<ToggleLikeEvent>(_onToggleLike);
    on<SearchDishesEvent>(
      _onSearchDishes,
      transformer: _debounce(const Duration(milliseconds: 500)),
    );
  }

  EventTransformer<T> _debounce<T>(Duration duration) {
    return (events, mapper) =>
        events.debounceTime(duration).switchMap(mapper);
  }

  Future<void> _onLoadDishes(
      LoadDishesEvent event,
      Emitter<DishesState> emit,
      ) async {
    emit(DishesLoading(likedIds: Set.from(_likedIds)));
    await _fetchAndEmit(emit);
  }

  Future<void> _onSearchDishes(
      SearchDishesEvent event,
      Emitter<DishesState> emit,
      ) async {
    _currentQuery = event.query;
    debugPrint('🔎 Debounce: "$_currentQuery"');
    emit(DishesLoading(likedIds: Set.from(_likedIds)));
    await _fetchAndEmit(emit);
  }

  Future<void> _onRefreshDishes(
      RefreshDishesEvent event,
      Emitter<DishesState> emit,
      ) async {
    try {
      await _fetchAndEmit(emit);
    } finally {
      if (event.completer != null && !event.completer!.isCompleted) {
        event.completer!.complete();
      }
    }
  }

  void _onToggleLike(
      ToggleLikeEvent event,
      Emitter<DishesState> emit,
      ) {
    final dish = event.dish;
    final wasLiked = _likedIds.contains(dish.id);

    if (wasLiked) {
      _likedIds.remove(dish.id);
    } else {
      _likedIds.add(dish.id);
    }

    // Сохраняем обновлённый список лайков в SharedPreferences
    _prefs.setStringList(_likedPrefsKey, _likedIds.toList());

    final currentState = state;
    if (currentState is DishesLoaded) {
      emit(
        DishesLoaded(
          dishes: currentState.dishes,
          likedIds: Set.from(_likedIds),
          searchQuery: _currentQuery,
          lastLikedDishName: dish.name,
          lastIsLiked: !wasLiked,
        ),
      );
    }
  }

  Future<void> _fetchAndEmit(Emitter<DishesState> emit) async {
    try {
      final dishes = await _repository.getDishes(query: _currentQuery);
      emit(
        DishesLoaded(
          dishes: dishes,
          likedIds: Set.from(_likedIds),
          searchQuery: _currentQuery,
        ),
      );
    } catch (e) {
      emit(
        DishesError(
          errorDetails: e.toString(),
          likedIds: Set.from(_likedIds),
        ),
      );
    }
  }
}