# Burrow

[English](README.md) · **[Скачать Burrow](https://github.com/376east/burrow/releases/latest)**

Burrow — настольный лаунчер Minecraft Java Edition. В нём можно выбрать версию игры и модлоадер, установить модпаки Modrinth и управлять модами и мирами из библиотеки.

Burrow поддерживает офлайн-профили и аккаунты совместимых сторонних провайдеров Yggdrasil. Вход через Microsoft недоступен.

## Запуск

1. Скачайте файл для своей системы из [последнего релиза](https://github.com/376east/burrow/releases/latest). В Windows запустите Setup. В macOS откройте DMG и перетащите Burrow в папку «Программы». В Linux разрешите выполнение AppImage и откройте файл.
2. Откройте Burrow. Введите ник для офлайн-профиля на экране «Играть» или добавьте совместимый аккаунт Yggdrasil в настройках.
3. Выберите версию Minecraft и нажмите «Играть». Для своей сборки откройте «Библиотеку» и создайте или выберите модпак.

Перед открытием файла проверьте сведения о подписи и контрольные суммы SHA-256 в релизе. Quilt пока не поддерживается.

## Поддержка

[Руководство](docs/ru/user-guide.md) · [Известные ограничения](docs/ru/known-issues.md) · [Сообщить о проблеме](https://github.com/376east/burrow/issues/new) · [Сообщить об уязвимости](SECURITY.md)

## Разработка

Для запуска из исходников нужны Node.js 24 и npm 11.

```sh
git clone https://github.com/376east/burrow.git
cd burrow
npm ci
npm run dev
```

[Руководство по разработке](docs/ru/development.md) · [История изменений](CHANGELOG.ru.md) · [MIT](LICENSE) · [Сторонние компоненты](THIRD_PARTY_NOTICES.md)
