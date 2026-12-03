import 'package:dio/dio.dart';
import '../models/dish.dart';
import '../models/dish_dto.dart';

// Интерфейс
abstract interface class DishRepository {
  Future<List<Dish>> getDishes({String query = ''});
}

// Реализация репозитория
class DishRepositoryImpl implements DishRepository {
  final Dio _dio;

  DishRepositoryImpl(this._dio);

  @override
  Future<List<Dish>> getDishes({String query = ''}) async {
    final trimmedQuery = query.trim();

    final response = await _dio.get(
      '/api/dishes',
      queryParameters: trimmedQuery.isNotEmpty ? {'search': trimmedQuery} : null,
    );

    final rawList = response.data as List<dynamic>;
    final dishes = rawList
        .map((item) => DishDto.fromJson(item as Map<String, dynamic>).toDomain())
        .toList();

    if (trimmedQuery.isEmpty) {
      return dishes;
    }

    final lowerQuery = trimmedQuery.toLowerCase();
    return dishes.where((dish) {
      return dish.name.toLowerCase().contains(lowerQuery) ||
          dish.description.toLowerCase().contains(lowerQuery) ||
          dish.categoryName.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}