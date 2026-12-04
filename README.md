# Структуры белков — каталог макромолекул (Flutter)

ЛР6 «Платформа». Каталог пространственных структур белков из [RCSB Protein Data Bank](https://search.rcsb.org/) с сохранением настроек темы и языка, офлайн-кэшем списка и деталей, разделом «Избранное», адаптивной двухколоночной раскладкой для широких окон и кроссплатформенным экспортом избранного в CSV.

## Запуск на двух таргетах

```bash
flutter pub get
flutter run -d edge --web-port 8080     # первый таргет: браузер (или -d chrome --web-port 8080)
flutter run -d windows                  # второй таргет: Windows Desktop
```

Если второй таргет — Android:

```bash
flutter devices                         # найти id эмулятора или устройства
flutter run -d emulator-5554            # запуск на эмуляторе Android
```

`--web-port 8080` обязателен для браузера: без него при каждом запуске выбирается случайный порт, и браузер создаёт новое пустое хранилище `localStorage`.

Для сборки плагинов на Windows (например, `shared_preferences` и `path_provider`) требуется включённый «Режим разработчика» (Developer Mode) в параметрах Windows.

Язык можно также задать флагом сборки:

```bash
flutter run -d edge --web-port 8080 --dart-define=LOCALE=en
```

## Платформа, кэш и избранное (ЛР6)

| Файл / Модуль | Что делает |
|---|---|
| `lib/main.dart` | Вызывает `WidgetsFlutterBinding.ensureInitialized()` и загружает настройки до `runApp` (без мигания темы и языка) |
| `lib/common/settings/settings_storage.dart` | Обёртка над `SharedPreferencesWithCache`: хранит тему (`theme_mode`) и язык (`locale_code`) |
| `lib/features/protein/data/dto/stored_protein_dto.dart` | `StoredProteinDto` с `.g.dart`: собственный формат записи для локального хранилища |
| `lib/features/protein/data/mappers/stored_protein_mapper.dart` | Двусторонний маппер `ProteinModel ↔ StoredProteinDto` |
| `lib/features/protein/data/data_sources/local_protein_data_source.dart` | `LocalProteinDataSource` на `SharedPreferencesAsync`: страницы кэша (`page_N_M`), детали (`entry_ID`) и избранное (`favorites`) в JSON |
| `lib/features/protein/data/protein_repository.dart` | Сохраняет успешные сетевые страницы/детали в локальный датасорс; при `NoConnectionException` или `TimeoutLoadException` читает кэш |
| `lib/features/protein/data/favorites_repository.dart` | Чтение/запись избранного целиком и экспорт в `protein_favorites.csv` |
| `lib/features/protein/presentation/bloc/favorites/favorites_cubit.dart` | Состояние избранного в корне приложения (общее для звезды на детали и экрана избранного) |
| `lib/common/layout/breakpoints.dart`, `adaptive_shell.dart` | Порог ширины `840` и каркас `ShellRoute`: список слева и экран маршрута справа на широких окнах |
| `lib/common/platform/file_export.dart` | Условный импорт: скачивание Blob через `package:web` в браузере и запись файла на диск через `path_provider` + `dart:io` на desktop/Android |
| `lib/common/platform/export_result.dart` | `sealed class ExportResult`: `SavedTo`, `Downloaded`, `NotSupported`, `ExportFailed` |

В браузере все ключи сохраняются в `localStorage` (`F12 → Application → Local Storage → http://localhost:8080`).

## Сеть и структура проекта (ЛР3 + ЛР6)

Цепочка: **API-клиент → датасорсы (сеть / локальный) → репозиторий → Cubit/Bloc → экран.**

- `lib/features/protein/domain` — доменные модели (`ProteinModel`, `ProteinPageModel`, `ProteinMethod`) и интерфейсы репозиториев (`IProteinRepository`, `IFavoritesRepository`)
- `lib/features/protein/data` — `ProteinApi`, DTO (`json_serializable`), `NetworkProteinDataSource`, `LocalProteinDataSource`, мапперы и репозитории
- `lib/features/protein/presentation` — `ProteinListCubit` (поиск, пагинация, флаг кэша), `ProteinDetailBloc` (параллельная загрузка связанных структур), `FavoritesCubit`, экраны и виджеты
- `lib/common` — сеть (`DioClient`, `LoadException`), настройки (`SettingsStorage`), адаптив (`Breakpoints`, `AdaptiveShell`), экспорт (`file_export`), навигация (`go_router`), тема и локализация

Перегенерация DTO при изменении моделей:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Проверка ARB

```bash
dart run tool/check_arb.dart
```

## Демонстрация

| WebApp |
| :---: |
| <img width="700" height="450" alt="web" src="https://github.com/user-attachments/assets/9d76cbed-da5d-464a-be9a-50efb56852fa" /> |

| DesktopApp |
| :---: |
| <img width="640" height="375" alt="desk flutter" src="https://github.com/user-attachments/assets/836512e0-7b16-4d90-bfbe-42677e325f48" /> |

| AndroidApp |
| :---: |
| <img width="380" height="654" alt="android vid (1) (1)" src="https://github.com/user-attachments/assets/cff3817a-8428-4048-bb9f-c67b629be475" /> |
