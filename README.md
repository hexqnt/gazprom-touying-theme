# Gazprom Touying Theme

Неофициальный двуязычный шаблон презентаций для ПАО «Газпром» в Typst/Touying.

## Установка

Каждому релизу соответствует Git-тег вида `v0.1.0` и версия `0.1.0` в `typst.toml`. Клонируйте нужный тег в каталог с именем этой версии.

### Linux

```sh
mkdir -p ~/.local/share/typst/packages/local/gazprom-touying-theme
git clone --branch v0.1.0 --depth 1 <URL-репозитория> ~/.local/share/typst/packages/local/gazprom-touying-theme/0.1.0
```

### macOS

```sh
mkdir -p "$HOME/Library/Application Support/typst/packages/local/gazprom-touying-theme"
git clone --branch v0.1.0 --depth 1 <URL-репозитория> "$HOME/Library/Application Support/typst/packages/local/gazprom-touying-theme/0.1.0"
```

### Windows (PowerShell)

```powershell
$path = "$env:APPDATA\typst\packages\local\gazprom-touying-theme\0.1.0"
New-Item -ItemType Directory -Force -Path (Split-Path $path) | Out-Null
git clone --branch v0.1.0 --depth 1 <URL-репозитория> $path
```

После этого пакет доступен в любой презентации.

## Использование

Русская версия:

```typst
#import "@local/gazprom-touying-theme:0.1.0": theme-ru
#show: theme-ru

= Название презентации

=== Первый слайд

Содержимое слайда.
```

Английская версия:

```typst
#import "@local/gazprom-touying-theme:0.1.0": theme-en
#show: theme-en
```

`theme` также доступна как русская версия по умолчанию.

## Фирменные цвета

```typst
#import "@local/gazprom-touying-theme:0.1.0": gazprom-blue, gazprom-orange

#rect(fill: gazprom-blue)[Текст на синем фоне]
```

Доступны цвета шаблона: `gazprom-white`, `gazprom-blue`, `gazprom-dark-blue`; цвета инфографики: `gazprom-orange`, `gazprom-green`, `gazprom-yellow`, `gazprom-cyan`, `gazprom-red`, `gazprom-purple`, `gazprom-light-yellow`, `gazprom-light-blue`, `gazprom-pink`, `gazprom-light-green`.

## Типографика

По умолчанию используется `Arial Narrow`. Если он не установлен, Typst выберет `Arial`, затем `Liberation Sans` или `DejaVu Sans`.

Шаблон не является официальным продуктом ПАО «Газпром». Наименования и логотипы принадлежат их правообладателям.
