#import "@preview/touying:0.7.4": *
#import themes.simple: *

#let gazprom-white = rgb("#FFFFFF")
#let gazprom-blue = rgb("#0079C2")
#let gazprom-dark-blue = rgb("#003366")

// Основные и дополнительные цвета инфографики.
#let gazprom-orange = rgb("#FF9900")
#let gazprom-green = rgb("#99CC00")
#let gazprom-yellow = rgb("#FFD200")
#let gazprom-cyan = rgb("#00CCFF")
#let gazprom-red = rgb("#E60046")
#let gazprom-purple = rgb("#960096")
#let gazprom-light-yellow = rgb("#FFFF9B")
#let gazprom-light-blue = rgb("#A0E1FF")
#let gazprom-pink = rgb("#E66EA5")
#let gazprom-light-green = rgb("#C8D791")
#let gazprom-fonts = (
  "Arial Narrow",
  "Arial",
  "Liberation Sans",
  "DejaVu Sans",
)

#let slide-accent-fill = gradient.linear(
  gazprom-dark-blue,
  gazprom-blue,
  angle: 0deg,
)

#let slide-accent-strip = rect(
  width: 92%,
  height: 1mm,
  fill: slide-accent-fill,
  stroke: none,
)

#let slide-accent-background = [
  #place(top + center, slide-accent-strip)
  #place(bottom + center, slide-accent-strip)
]


// Создаёт преобразователь документа для `#show` с заданным логотипом.
#let make-theme = logo-path => doc => {
  set text(font: gazprom-fonts, size: 18pt)

  simple-theme.with(
    aspect-ratio: "16-9",
    // Третий уровень заголовка начинает новый слайд.
    config-common(slide-level: 3),
    config-page(background: slide-accent-background),

    config-info(
      logo: box(
        inset: (top: 16mm, right: 0mm),
        image(logo-path, width: 22.5mm, fit: "contain"),
      ),
    ),
  )(doc)
}

// Готовые преобразователи документа для `#show: theme-ru` / `#show: theme-en`.
#let theme-ru = make-theme("assets/logo-rus.svg")
#let theme-en = make-theme("assets/logo-eng.svg")

// Русская тема по умолчанию.
#let theme = theme-ru
