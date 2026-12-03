// 1. Enums (перечисления — фиксированный набор значений)
enum Priority { low, medium, high }

enum TaskStatus { todo, inProgress, done }

// 2. Extensions (добавляем новые методы к уже существующим типам)
extension MinutesFormatter on int {
  String toReadableTime() {
    final hours = this ~/ 60;
    final mins = this % 60;
    if (hours == 0) return '$mins мин';
    return '$hours ч $mins мин';
  }
}

extension StatusLabel on TaskStatus {
  String get label {
    switch (this) {
      case TaskStatus.todo:
        return 'К выполнению';
      case TaskStatus.inProgress:
        return 'В процессе';
      case TaskStatus.done:
        return 'Готово';
    }
  }
}

// 3. Класс с полями и методами
class StudyTask {
  final String title;
  final Priority priority;
  final int estimatedMinutes;
  TaskStatus status;

  StudyTask({
    required this.title,
    required this.priority,
    required this.estimatedMinutes,
    this.status = TaskStatus.todo,
  });

  void start() {
    status = TaskStatus.inProgress;
  }

  void complete() {
    status = TaskStatus.done;
  }

  String formatInfo() {
    return '[$title] | Приоритет: ${priority.name} | '
        'Статус: ${status.label} | Время: ${estimatedMinutes.toReadableTime()}';
  }
}

// 4. Generics (универсальный класс, который умеет хранить любой тип T через List<T>)
class Storage<T> {
  final List<T> _items = [];

  void add(T item) {
    _items.add(item);
  }

  List<T> get allItems => List.unmodifiable(_items);

  // Метод принимает анонимную функцию для фильтрации
  List<T> findWhere(bool Function(T item) condition) {
    return _items.where(condition).toList();
  }
}

// 5. Future (асинхронная функция — имитация загрузки с сервера)
Future<List<StudyTask>> fetchTasksFromCloud() async {
  print('⏳ Загрузка задач с сервера...');
  await Future.delayed(const Duration(seconds: 2));
  print('✅ Задачи успешно получены!\n');

  return [
    StudyTask(
      title: 'Сделать лабу №2 по Dart',
      priority: Priority.high,
      estimatedMinutes: 75,
      status: TaskStatus.inProgress,
    ),
    StudyTask(
      title: 'Повторить ООП и классы',
      priority: Priority.medium,
      estimatedMinutes: 45,
    ),
    StudyTask(
      title: 'Прочитать документацию Flutter',
      priority: Priority.low,
      estimatedMinutes: 90,
    ),
    StudyTask(
      title: 'Загрузить код на GitHub',
      priority: Priority.high,
      estimatedMinutes: 15,
    ),
  ];
}

Future<void> main() async {
  final storage = Storage<StudyTask>();

  // Ждём завершения Future
  final loadedTasks = await fetchTasksFromCloud();

  // 6. Loops (циклы)
  // Цикл for-in: складываем полученные задачи в хранилище
  for (final task in loadedTasks) {
    storage.add(task);
  }

  // Помечаем первую задачу как выполненную
  storage.allItems.first.complete();

  print('=== Все задачи ===');
  // Обычный цикл for со счётчиком
  for (var i = 0; i < storage.allItems.length; i++) {
    print('${i + 1}. ${storage.allItems[i].formatInfo()}');
  }

  // 7. Anonymous functions (анонимные функции без имени: (task) => ...)
  print('\n=== Важные невыполненные задачи ===');
  final urgentLines = storage
      .findWhere(
        (task) => task.priority == Priority.high && task.status != TaskStatus.done,
  )
      .map((task) => '🔥 ${task.title} (${task.estimatedMinutes.toReadableTime()})');

  for (final line in urgentLines) {
    print(line);
  }

  // Считаем общее оставшееся время через цикл
  var totalMinutesLeft = 0;
  for (final task in storage.allItems) {
    if (task.status != TaskStatus.done) {
      totalMinutesLeft += task.estimatedMinutes;
    }
  }

  print('\n⏱ Осталось времени на все дела: ${totalMinutesLeft.toReadableTime()}');
}