class PlaceItem {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;

  const PlaceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
  });
}

const List<PlaceItem> samplePlaces = [
  PlaceItem(
    id: '1',
    title: 'Токио, Япония',
    subtitle: 'Мегаполис и технологии',
    description:
    'Неоновые улицы Сибуи, старинные храмы Асакусы, скоростные поезда и лучшая уличная еда в мире.',
    imageUrl: 'https://picsum.photos/seed/tokyo_city/600/350',
  ),
  PlaceItem(
    id: '2',
    title: 'Стамбул, Турция',
    subtitle: 'Город на двух континентах',
    description:
    'Уникальное сочетание Европы и Азии, Босфор, величественные мечети, шумные базары и ароматный турецкий чай.',
    imageUrl: 'https://picsum.photos/seed/istanbul_sea/600/350',
  ),
  PlaceItem(
    id: '3',
    title: 'Прага, Чехия',
    subtitle: 'Средневековая сказка',
    description:
    'Черепичные крыши Старого города, Карлов мост на рассвете и уютные мощёные улочки с вековой историей.',
    imageUrl: 'https://picsum.photos/seed/prague_old/600/350',
  ),
  PlaceItem(
    id: '4',
    title: 'Рейкьявик, Исландия',
    subtitle: 'Северное сияние и гейзеры',
    description:
    'Самая северная столица мира: вулканические пейзажи, горячие источники, водопады и бескрайние просторы.',
    imageUrl: 'https://picsum.photos/seed/iceland_nord/600/350',
  ),
  PlaceItem(
    id: '5',
    title: 'Париж, Франция',
    subtitle: 'Искусство и архитектура',
    description:
    'Прогулки вдоль Сены, Лувр, утренние круассаны в маленьких кофейнях и огни вечерней Эйфелевой башни.',
    imageUrl: 'https://picsum.photos/seed/paris_walk/600/350',
  ),
  PlaceItem(
    id: '6',
    title: 'Нью-Йорк, США',
    subtitle: 'Город, который не спит',
    description:
    'Небоскрёбы Манхэттена, зелёный Центральный парк, огни Таймс-сквер и жёлтые такси на каждом шагу.',
    imageUrl: 'https://picsum.photos/seed/newyork_sky/600/350',
  ),
];