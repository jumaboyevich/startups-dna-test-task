import 'dart:developer';

/// Задача 2: Алгоритмическая — 3Sum (на Dart с использованием Records)
///
/// Цель: Найти все уникальные комбинации из трёх чисел, сумма которых равна нулю.
///
/// Алгоритм: Two Pointer Technique
/// Временная сложность: O(n²)
/// Пространственная сложность: O(1) (не считая результат)

/// Основная функция для решения 3Sum задачи
List<(int, int, int)> threeSum(List<int> nums) {
  // Проверяем минимальные требования
  if (nums.length < 3) return [];

  // Сортируем массив для применения two-pointer техники
  nums.sort();

  List<(int, int, int)> result = [];

  // Проходим по массиву, фиксируя первый элемент
  for (int i = 0; i < nums.length - 2; i++) {
    // Пропускаем дубликаты для первого элемента
    if (i > 0 && nums[i] == nums[i - 1]) continue;

    // Если текущий элемент больше 0, то сумма не может быть 0
    // (так как массив отсортирован)
    if (nums[i] > 0) break;

    // Применяем two-pointer для оставшихся элементов
    int left = i + 1;
    int right = nums.length - 1;

    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];

      if (sum == 0) {
        // Найдена тройка с суммой 0
        result.add((nums[i], nums[left], nums[right]));

        // Пропускаем дубликаты для left pointer
        while (left < right && nums[left] == nums[left + 1]) {
          left++;
        }

        // Пропускаем дубликаты для right pointer
        while (left < right && nums[right] == nums[right - 1]) {
          right--;
        }

        // Двигаем оба указателя
        left++;
        right--;
      } else if (sum < 0) {
        // Сумма слишком мала, увеличиваем left
        left++;
      } else {
        // Сумма слишком велика, уменьшаем right
        right--;
      }
    }
  }

  return result;
}

/// Альтернативная реализация с использованием Set для избежания дубликатов
/// (менее эффективная, но более простая для понимания)
List<(int, int, int)> threeSumWithSet(List<int> nums) {
  if (nums.length < 3) return [];

  nums.sort();
  Set<(int, int, int)> resultSet = {};

  for (int i = 0; i < nums.length - 2; i++) {
    for (int j = i + 1; j < nums.length - 1; j++) {
      for (int k = j + 1; k < nums.length; k++) {
        if (nums[i] + nums[j] + nums[k] == 0) {
          resultSet.add((nums[i], nums[j], nums[k]));
        }
      }
    }
  }

  return resultSet.toList();
}

/// Оптимизированная версия с HashMap для O(n²) решения
List<(int, int, int)> threeSumOptimized(List<int> nums) {
  if (nums.length < 3) return [];

  nums.sort();
  List<(int, int, int)> result = [];

  for (int i = 0; i < nums.length - 2; i++) {
    // Пропускаем дубликаты
    if (i > 0 && nums[i] == nums[i - 1]) continue;

    // Используем Set для быстрого поиска
    Set<int> seen = {};
    int target = -nums[i];

    for (int j = i + 1; j < nums.length; j++) {
      int complement = target - nums[j];

      if (seen.contains(complement)) {
        // Создаем тройку и сортируем для уникальности
        List<int> triplet = [nums[i], complement, nums[j]]..sort();
        (int, int, int) record = (triplet[0], triplet[1], triplet[2]);

        // Проверяем, что такой тройки еще нет
        if (!result.contains(record)) {
          result.add(record);
        }
      }

      seen.add(nums[j]);
    }
  }

  return result;
}

/// Функция для тестирования всех реализаций
void testThreeSum() {
  log('=== Тестирование 3Sum алгоритмов ===\n');

  // Тестовые случаи
  List<List<int>> testCases = [
    [-1, 0, 1, 2, -1, -4], // Основной пример
    [0, 1, 1], // Нет решений
    [0, 0, 0], // Все нули
    [-2, 0, 1, 1, 2], // Множественные решения
    [1, 2, -2, -1], // Простой случай
    [], // Пустой массив
    [1, 2], // Недостаточно элементов
    [-4, -2, -2, -2, 0, 1, 2, 2, 2, 3, 3, 4, 4, 6, 6], // Сложный случай
  ];

  for (int i = 0; i < testCases.length; i++) {
    List<int> nums = List.from(testCases[i]);
    log('Тест ${i + 1}: $nums');

    // Тестируем основной алгоритм
    var result1 = threeSum(List.from(nums));
    log('  Основной алгоритм: $result1');

    // Тестируем альтернативный алгоритм (только для небольших массивов)
    if (nums.length <= 10) {
      var result2 = threeSumWithSet(List.from(nums));
      log('  С использованием Set: $result2');
    }

    // Тестируем оптимизированный алгоритм
    var result3 = threeSumOptimized(List.from(nums));
    log('  Оптимизированный: $result3');

    log('');
  }
}

/// Функция для измерения производительности
void benchmarkThreeSum() {
  log('=== Бенчмарк производительности ===\n');

  // Создаем большой тестовый массив
  List<int> largeArray = [];
  for (int i = -100; i <= 100; i++) {
    largeArray.add(i);
    if (i % 50 == 0) largeArray.add(i); // Добавляем дубликаты
  }
  largeArray.shuffle();

  log('Размер массива: ${largeArray.length}');

  // Тестируем основной алгоритм
  Stopwatch sw1 = Stopwatch()..start();
  var result1 = threeSum(List.from(largeArray));
  sw1.stop();
  log('Основной алгоритм: ${sw1.elapsedMilliseconds}ms, найдено: ${result1.length} троек');

  // Тестируем оптимизированный алгоритм
  Stopwatch sw2 = Stopwatch()..start();
  var result2 = threeSumOptimized(List.from(largeArray));
  sw2.stop();
  log('Оптимизированный: ${sw2.elapsedMilliseconds}ms, найдено: ${result2.length} троек');
}

/// Главная функция для запуска тестов
void main() {
  testThreeSum();
  benchmarkThreeSum();

  // Пример использования
  log('=== Пример использования ===');
  List<int> example = [-1, 0, 1, 2, -1, -4];
  var result = threeSum(example);
  log('Ввод: $example');
  log('Вывод: $result');
}
