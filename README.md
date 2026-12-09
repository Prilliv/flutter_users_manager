# Практична робота 11 (Частина 1): HTTP запити та REST API

**Дисципліна:** Програмування для мобільних платформ  
**Тема:** Робота з мережею та REST API  
**Варіант:** 1 - Менеджер користувачів

## Опис

Flutter-додаток для управління користувачами через REST API (JSONPlaceholder).

Реалізовано:
- GET список користувачів з картками (name, email, phone, company.name)
- GET деталі користувача (повна інформація, адреса, координати)
- POST створення користувача (з валідацією email)
- PUT оновлення користувача (pre-fill форми)
- DELETE з confirmation dialog
- Пошук/фільтр за ім'ям
- Pull-to-refresh
- Skeleton loading
- Обробка помилок з retry
- Відкриття координат на Google Maps

## Архітектура

```
lib/
├── main.dart
├── models/
│   └── user.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── list_screen.dart
│   ├── detail_screen.dart
│   └── create_edit_screen.dart
└── widgets/
    ├── item_card.dart
    └── error_widget.dart
```

## Як запустити

### Варіант 1: Створити новий Flutter проект і скопіювати файли

1. Переконайтеся, що встановлено Flutter SDK.
2. Створіть новий проект:
   ```bash
   flutter create users_manager
   cd users_manager
   ```
3. Замініть вміст `pubspec.yaml` на той, що в архіві.
4. Скопіюйте папку `lib/` з архіву в проект (замінивши існуючу).
5. Встановіть залежності:
   ```bash
   flutter pub get
   ```
6. Запустіть додаток:
   ```bash
   flutter run
   ```

### Варіант 2: Якщо є вже створений проект

1. Скопіюйте всі файли з `lib/` у свій проект.
2. Додайте залежності в `pubspec.yaml`:
   ```yaml
   dependencies:
     http: ^1.2.0
     url_launcher: ^6.2.0
   ```
3. Виконайте `flutter pub get`.
4. Запустіть `flutter run`.

## Примітки

- API: https://jsonplaceholder.typicode.com/users (мок-сервер, зміни не зберігаються на сервері)
- Після створення/оновлення/видалення список оновлюється локально або через refresh
- Для карти використовується `url_launcher` (відкриває Google Maps у браузері/додатку)
- Skeleton loading реалізовано простими сірими контейнерами

## Залежності

- `http` - HTTP клієнт
- `url_launcher` - відкриття зовнішніх посилань (карта)

## Оцінювання

- GET + список: реалізовано
- POST створення: реалізовано
- PUT/DELETE: реалізовано
- Обробка помилок + UI: реалізовано
