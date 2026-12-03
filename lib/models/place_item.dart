class PlaceItem {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;
  final String bestSeason;
  final List<String> highlights;

  const PlaceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
    required this.bestSeason,
    required this.highlights,
  });
}

const List<PlaceItem> samplePlaces = [
  PlaceItem(
    id: '1',
    title: 'Токио, Япония',
    subtitle: 'Мегаполис и технологии',
    description:
    'Неоновые улицы Сибуи, старинные храмы Асакусы, скоростные поезда и лучшая уличная еда в мире. Город, где небоскрёбы соседствуют с тихими садами.',
    imageUrl: 'https://picsum.photos/seed/tokyo_city/600/350',
    bestSeason: 'Март – Май (цветение сакуры) и Октябрь – Ноябрь',
    highlights: [
      'Перекрёсток Сибуя',
      'Храм Сэнсо-дзи в Асакусе',
      'Телебашня Tokyo Skytree',
      'Район электроники и аниме Акихабара',
    ],
  ),
  PlaceItem(
    id: '2',
    title: 'Стамбул, Турция',
    subtitle: 'Город на двух континентах',
    description:
    'Уникальное сочетание Европы и Азии, пролив Босфор, величественные мечети, шумные базары и ароматный турецкий чай на закате.',
    imageUrl: 'https://picsum.photos/seed/istanbul_sea/600/350',
    bestSeason: 'Апрель – Июнь и Сентябрь – Октябрь',
    highlights: [
      'Собор Святой Софии (Айя-София)',
      'Гранд-базар и Египетский рынок',
      'Прогулка на пароме по Босфору',
      'Галатская башня',
    ],
  ),
  PlaceItem(
    id: '3',
    title: 'Прага, Чехия',
    subtitle: 'Средневековая сказка',
    description:
    'Черепичные крыши Старого города, Карлов мост на рассвете и уютные мощёные улочки с вековой историей и готической архитектурой.',
    imageUrl: 'https://picsum.photos/seed/prague_old/600/350',
    bestSeason: 'Май – Сентябрь и декабрьские ярмарки',
    highlights: [
      'Карлов мост',
      'Староместская площадь и астрономические часы',
      'Пражский Град и собор Святого Вита',
      'Танцующий дом',
    ],
  ),
  PlaceItem(
    id: '4',
    title: 'Рейкьявик, Исландия',
    subtitle: 'Северное сияние и гейзеры',
    description:
    'Самая северная столица мира: вулканические пейзажи, горячие термальные источники, мощные водопады и бескрайние просторы.',
    imageUrl: 'https://picsum.photos/seed/iceland_nord/600/350',
    bestSeason: 'Июнь – Август (белые ночи) и Октябрь – Март (сияние)',
    highlights: [
      'Голубая лагуна',
      'Церковь Хатльгримскиркья',
      'Золотое кольцо Исландии и гейзер Строккюр',
      'Водопад Гюдльфосс',
    ],
  ),
  PlaceItem(
    id: '5',
    title: 'Париж, Франция',
    subtitle: 'Искусство и архитектура',
    description:
    'Прогулки вдоль Сены, легендарный Лувр, утренние круассаны в маленьких кофейнях и огни вечерней Эйфелевой башни.',
    imageUrl: 'https://picsum.photos/seed/paris_walk/600/350',
    bestSeason: 'Апрель – Июнь и Сентябрь – Октябрь',
    highlights: [
      'Эйфелева башня и Марсово поле',
      'Музей Лувр',
      'Район Монмартр и базилика Сакре-Кёр',
      'Елисейские поля и Триумфальная арка',
    ],
  ),
  PlaceItem(
    id: '6',
    title: 'Нью-Йорк, США',
    subtitle: 'Город, который не спит',
    description:
    'Небоскрёбы Манхэттена, зелёный Центральный парк, яркие огни Таймс-сквер, Бродвей и жёлтые такси на каждом шагу.',
    imageUrl: 'https://picsum.photos/seed/newyork_sky/600/350',
    bestSeason: 'Май – Июнь и Сентябрь – Ноябрь',
    highlights: [
      'Центральный парк',
      'Таймс-сквер и Бродвей',
      'Статуя Свободы',
      'Бруклинский мост и смотровая Эмпайр-стейт-билдинг',
    ],
  ),
];