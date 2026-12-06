# Практическая работа № 8 · Алгоритмы сортировки

Flutter-приложение из седьмой практики хранит каталог алгоритмов в SQLite. При первом открытии Drift создаёт таблицу `algorithm_entries` и добавляет три записи с названиями, описаниями и путями к изображениям.

[Отчёт со скриншотами и листингами](../ПиРКМП_ПР8_Алимханов_Д.Р.pdf)

## Как проверить приложение

Откройте каталог с `pubspec.yaml` в Android Studio и выберите Android-устройство. После заставки введите данные подходящего формата, например `student@example.org` и `Practice_8`. Форма выполняет локальную валидацию. На вкладке «Главная» нажмите название алгоритма, чтобы открыть его изображение и полное описание.

```sh
flutter pub get
flutter run
```

## От SQLite до карточки

| Компонент | Ответственность |
| --- | --- |
| [AppDatabase](lib/data/database/app_database.dart) | Схема версии 1, одноразовое заполнение и открытие локального файла. |
| [AlgorithmsRepository](lib/data/algorithms_repository.dart) | Контракт чтения, добавления, изменения и удаления записей. |
| [DriftAlgorithmsRepository](lib/data/drift_algorithms_repository.dart) | Запросы Drift и преобразование строк в модель `SortAlgorithm`. |
| [Конфигурация DI](lib/di/di.dart) | GetIt и Injectable создают базу и репозиторий по одному разу, а HomeBloc — для каждого нового главного экрана. |
| [HomeBloc](lib/pages/home/bloc/home_bloc.dart) | Загружает каталог из репозитория и передаёт состояние интерфейсу. |

Сгенерированные файлы Drift и Injectable входят в проект. После изменения схемы или регистраций выполните `dart run build_runner build`. Проверки запускаются командами `flutter analyze` и `flutter test`. [Тесты SQLite, репозитория и BLoC](test/algorithms_repository_test.dart)
