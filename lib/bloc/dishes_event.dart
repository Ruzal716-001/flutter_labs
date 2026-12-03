import 'dart:async';
import '../models/dish.dart';

sealed class DishesEvent {}

final class LoadDishesEvent extends DishesEvent {}

final class SearchDishesEvent extends DishesEvent {
  final String query;
  SearchDishesEvent(this.query);
}

final class RefreshDishesEvent extends DishesEvent {
  final Completer<void>? completer;
  RefreshDishesEvent({this.completer});
}

final class ToggleLikeEvent extends DishesEvent {
  final Dish dish;
  ToggleLikeEvent(this.dish);
}