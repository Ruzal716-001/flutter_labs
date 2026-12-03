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
  final String? lastLikedDishName;
  final bool? lastIsLiked;

  const DishesLoaded({
    required this.dishes,
    required super.likedIds,
    this.searchQuery = '',
    this.lastLikedDishName,
    this.lastIsLiked,
  });
}

final class DishesError extends DishesState {
  final String errorDetails;

  const DishesError({
    required this.errorDetails,
    super.likedIds,
  });
}