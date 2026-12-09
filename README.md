# Практична робота 11 (Частина 1): HTTP запити та REST API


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

## Примітки

- API: https://jsonplaceholder.typicode.com/users (мок-сервер, зміни не зберігаються на сервері)
- Після створення/оновлення/видалення список оновлюється локально або через refresh
- Для карти використовується `url_launcher` (відкриває Google Maps у браузері/додатку)
- Skeleton loading реалізовано простими сірими контейнерами

## Залежності

- `http` - HTTP клієнт
- `url_launcher` - відкриття зовнішніх посилань (карта)
