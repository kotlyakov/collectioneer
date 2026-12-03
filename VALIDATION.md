# Проверки T01 · 03.12.2026

Linux, Godot 4.7.2.stable.official.ed1daf0bf. Команды выполняются из корня репозитория.

- PASS — `godot --headless --path game --quit-after 120`. Основная сцена открылась, ошибок выполнения нет.
- PASS — `godot --headless --path game --fixed-fps 60 --script res://tests/smoke_test.gd`. Камера активна. Ящик падает с 1,4 м и останавливается на полу, центр на 0,190 м при ожидаемых 0,200 м с допуском 0,040 м.
- BLOCKED — `mkdir -p build && godot --headless --path game --export-debug Android "$PWD/build/shipping-box-debug.apk"`. Код 1. Godot сообщает об отсутствующих шаблонах Android 4.7.2, ненастроенном Java SDK и отсутствующих platform-tools/build-tools. После настройки повторить из чистого клона.
- SKIP — `adb install -r build/shipping-box-debug.apk` и визуальный запуск приложения. APK и adb недоступны. Headless-проверка не подтверждает рендеринг и FPS на телефоне.

## Стартовый экран

- PASS — `godot --headless --path game --fixed-fps 60 --script res://tests/smoke_test.gd`. Проверены отключение изображения заставки, загрузка сцены, камера и падение ящика.
- SKIP — визуальный контроль заставки при холодном запуске Android. APK пока не собран.

## GitHub Actions

- [Прогон 1](https://github.com/kotlyakov/collectioneer/actions/runs/47160269408) — SDK и шаблоны установлены, тест сцены прошёл. Godot остановил экспорт из-за отключённого ETC2/ASTC. Настройка включена для повторного прогона.

## Приёмка T01 на Android

- PASS — [прогон Actions 2](https://github.com/kotlyakov/collectioneer/actions/runs/47160614261): тест сцены, экспорт подписанного APK arm64 и проверка подписи.
- PASS по подтверждению пользователя — APK открывает ожидаемую горизонтальную 3D-сцену с падающим ящиком, логотип Godot при старте отсутствует. Модель устройства и журнал adb не предоставлены.
