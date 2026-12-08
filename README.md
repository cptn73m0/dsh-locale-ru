<p align="center">
  <img src="assets/banner.png" alt="Русская локализация DeepSeek Harness" width="100%">
</p>

<h1 align="center">Русская локализация DeepSeek Harness</h1>

<p align="center">
  <a href="https://github.com/cptn73m0/dsh-locale-ru/releases/latest"><img alt="Release" src="https://img.shields.io/github/v/release/cptn73m0/dsh-locale-ru?style=flat-square"></a>
  <a href="https://github.com/cptn73m0/dsh-locale-ru/actions/workflows/release.yml"><img alt="Build" src="https://img.shields.io/github/actions/workflow/status/cptn73m0/dsh-locale-ru/release.yml?style=flat-square&label=build"></a>
  <img alt="Строки" src="https://img.shields.io/badge/строки-2910-ff6a3d?style=flat-square">
  <img alt="Разделы" src="https://img.shields.io/badge/разделы-64-ff6a3d?style=flat-square">
  <img alt="License" src="https://img.shields.io/badge/license-MIT-blue?style=flat-square">
</p>

<p align="center">
  <b><a href="https://github.com/cptn73m0/dsh-locale-ru/releases/latest">Скачать установщик .exe</a></b>
  ·
  <b><a href="https://github.com/cptn73m0/dsh-locale-ru/releases/latest">Скачать архив .zip</a></b>
</p>

Неофициальный языковой пакет для [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness).

> **С 0.2.1 пакет больше не переводит интерфейс с нуля, а добивает пропуски.**
> В DSH 0.2.2 появился официальный русский: язык `ru` и словари для клиентских
> разделов уже встроены. Пакет проверяет, какие разделы остались на английском,
> и переводит только их — интерфейс, который уже переведён официально, он не
> трогает.

## Что изменилось

| Версия | Что делает | Где нужна |
| --- | --- | --- |
| **0.2.1** (текущая) | Русские словари для разделов, которых нет в официальной сборке; для остальных — ничего | DSH 0.2.2+ |
| 0.1.x | Полный перевод интерфейса с нуля | DSH ≤ 0.2.1 |

Пакет 0.1.x на DSH 0.2.2+ падает при загрузке (`dsh-locale-ru: failed`): он
регистрирует язык `ru`, который уже зарегистрирован официально. Если 0.1.x
всё же установлен, удалите его средством очистки из релиза
[`v0.2.0`](https://github.com/cptn73m0/dsh-locale-ru/releases/tag/v0.2.0).

## Установка

### Вариант 1: установщик `.exe` (рекомендуется)

1. Скачайте `dsh-locale-ru-setup-*.exe` из [последнего релиза](https://github.com/cptn73m0/dsh-locale-ru/releases/latest).
2. Запустите установщик. SmartScreen может предупредить — подпись у файла отсутствует.
3. Перезапустите DeepSeek Harness.

Пакет копируется в установку DSH
(`…\resources\app.asar.unpacked\dsh\node_modules\@deepseek-ai\dsh-locale-ru`),
`dependency` и строка загрузчика добавляются в профиль `desktop`, а в
«Приложениях и возможностях» появляется штатное средство удаления.

### Вариант 2: архив `.zip` (ручная установка)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Удаление:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\uninstall.ps1
```

Обе операции идемпотентны: их можно запускать повторно.

## Как это работает

При загрузке пакет спрашивает хост, в каких разделах официальной сборки нет
русских строк, и регистрирует словари только для них. Если официальный русский
есть везде, пакет не регистрирует ничего и на работу интерфейса не влияет.
База перевода — 2910 строк в 64 разделах клиентских плагинов DSH.

## Что остаётся на английском

- Ответы модели и содержимое ваших файлов.
- Названия инструментов и технические идентификаторы.
- Тексты, которые приходят из описаний плагинов сообщества.
- Строки самого DSH, добавленные в сборке, для которой нет словаря.

## Сборка

```powershell
node tools/build-client.mjs
```

Релиз собирается GitHub Actions при пуше тега:

```powershell
git tag v0.2.1
git push origin v0.2.1
```

## Ограничения

- Перевод неофициальный и обновляется после выхода новых сборок DSH.
- Установщик не подписан: SmartScreen может предупредить.
- Пакет рассчитан на Windows и профиль `desktop`.

## Лицензия

[MIT](LICENSE). DeepSeek Harness — продукт DeepSeek; этот репозиторий не связан с
компанией и распространяется сообществом.
