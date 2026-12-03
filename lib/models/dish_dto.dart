import 'dish.dart';

class DishDto {
  final String id;
  final String name;
  final String desc;
  final double price;
  final String categoryId;
  final String categoryName;
  final String labelId;
  final String labelName;
  final String img;

  const DishDto({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.labelId,
    required this.labelName,
    required this.img,
  });

  factory DishDto.fromJson(Map<String, dynamic> json) {
    return DishDto(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Без названия',
      desc: json['desc']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      categoryId: json['categoryId']?.toString() ?? '',
      categoryName: json['categoryName']?.toString() ?? 'Без категории',
      labelId: json['labelId']?.toString() ?? '',
      labelName: json['labelName']?.toString() ?? '',
      img: json['img']?.toString() ?? '',
    );
  }

  Dish toDomain() {
    return Dish(
      id: id,
      name: name,
      description: desc.isEmpty ? 'Описание пока не добавлено.' : desc,
      price: price,
      categoryName: categoryName,
      labelName: labelName,
      imageUrl: _resolveImageUrl(img),
    );
  }

  static String _resolveImageUrl(String rawImg) {
    if (rawImg.isEmpty) return '';
    if (rawImg.startsWith('http://localhost')) {
      return rawImg.replaceFirst('http://localhost', 'http://10.0.2.2');
    }
    if (rawImg.startsWith('http://') || rawImg.startsWith('https://')) {
      return rawImg;
    }
    if (rawImg.startsWith('/')) {
      return 'http://10.0.2.2:5174$rawImg';
    }
    return 'http://10.0.2.2:5174/$rawImg';
  }
}