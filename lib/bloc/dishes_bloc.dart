import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../repositories/dish_repository.dart';
import 'dishes_event.dart';
import 'dishes_state.dart';

class DishesBloc extends Bloc<DishesEvent, DishesState> {
  final DishRepository _repository;
  final Set<String> _likedIds = {};
  String _currentQuery = '';

  DishesBloc(this._repository) : super(const DishesInitial()) {
    on<LoadDishesEvent>(_onLoadDishes);
    on<RefreshDishesEvent>(_onRefreshDishes);
    on<ToggleLikeEvent>(_onToggleLike);

    // Debounce 500 мс: пока пользователь быстро печатает, запросы не улетают,
    // а switchMap отменяет старый запрос, если ввели новый текст.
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
    debugPrint('🔎 Debounce сработал! Запрос на сервер: "$_currentQuery"');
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

    final currentState = state;
    if (currentState is DishesLoaded) {
      emit(
        DishesLoaded(
          dishes: currentState.dishes,
          likedIds: Set.from(_likedIds),
          searchQuery: _currentQuery,
          likeMessage: wasLiked
              ? 'Убрано из избранного: ${dish.name}'
              : 'Лайк поставлен: ${dish.name} ❤️',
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
          message:
          'Не удалось загрузить блюда.\nПроверь, запущен ли Spring Boot на порту 5174.\n\nОшибка: $e',
          likedIds: Set.from(_likedIds),
        ),
      );
    }
  }
}