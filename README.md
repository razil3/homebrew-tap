# Homebrew tap · yamusiq

[Яндекс Музыка в терминале](https://github.com/razil3/yamusiq) для macOS и Linux.

## Установка

```sh
brew install razil3/tap/yamusiq
yamusiq
```

Homebrew соберёт опубликованные исходники с crates.io и проверит SHA-256. Первая установка может занять несколько минут. FFmpeg и необходимые зависимости устанавливаются автоматически; на Linux также нужна ALSA, которую формула устанавливает сама.

Устанавливается консольная команда `yamusiq`, без macOS-приложения `.app`. При первом запуске плеер поможет войти в Яндекс Музыку.

## Обновление и удаление

```sh
brew update
brew upgrade razil3/tap/yamusiq

# Удалить программу; пользовательские настройки и музыка сохранятся:
brew uninstall yamusiq
```

## Если раньше устанавливали другим способом

Проверьте `command -v yamusiq`: старая команда в `~/.local/bin` может оказаться выше Homebrew в `PATH`. Homebrew-бинарник можно запустить явно: `"$(brew --prefix)/bin/yamusiq"`. Старые установки автоматически не удаляются.

## Проверка формулы

```sh
brew style razil3/tap/yamusiq
brew audit --strict razil3/tap/yamusiq
brew install --build-from-source razil3/tap/yamusiq
brew test razil3/tap/yamusiq
```

CI проверяет сборку и запуск `--version` / `--help` на macOS и Linux. Вход в аккаунт, токены и воспроизведение для этих проверок не нужны.
