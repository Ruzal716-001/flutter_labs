import '../models/dish.dart';

sealed class DishesState {
  final Set<String> likedIds;

  const DishesState({this.likedIds = const {}});
}

final class DishesInitial extends DishesState {
  const DishesInitial({super.likedIds});
}

final class DishesLoading extends DishesState {
  const DishesLoading({super.likedIds});
}

final class DishesLoaded extends DishesState {
  final List<Dish> dishes;
  final String searchQuery;
  final String? likeMessage;

  const DishesLoaded({
    required this.dishes,
    required super.likedIds,
    this.searchQuery = '',
    this.likeMessage,
  });
}

final class DishesError extends DishesState {
  final String message;

  const DishesError({
    required this.message,
    super.likedIds,
  });
}