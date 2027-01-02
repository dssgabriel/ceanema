# Theme configuration

Apply `ceanema` once with a document-level show rule.
Its named arguments select language, slide dimensions and fonts.
Pass Touying configuration dictionaries such as `config-info(...)` and `config-colors(...)` as positional arguments.

## A French presentation in 16:10

```typst
{{#include ../examples/configuration.typ}}
```

![French slide with a red heading, red list markers and a date in day/month/year order](generated/configuration-1.svg)

The default aspect ratio is `"16-9"`.
For a projector with a different shape, use `"4-3"`, `"16-10"` or another pair of positive numbers separated by a hyphen.
Check the cover and long headings on unusually wide or tall slides.
The logo, type sizes and margins do not all scale together.

Content slides use 16pt body text and 18pt bold subtitles.
The body starts 90pt below the top edge, with 45pt on either side and 60pt reserved at the bottom.

## Default slide layouts

By default, content slides have red cubes in the header and the outline has one column.
Set `slides` and `outlines` on the theme to change these defaults throughout a deck.

```typst
#show: ceanema.with(
  slides: (decoration: none),
  outlines: (columns: 2),
)
```

The `slides` setting applies to both `==` headings and explicit `slide` calls.
Use `#slide(decoration: "header")[...]` to restore the cubes on a single content slide.
Use `#outline-slide(columns: 1)` to override the column count for a particular outline.
[Photographic layouts](slides.md#slide-variants) replace the decorative patterns automatically.

## Colour schemes

Outlines, section dividers and quotations each have their own colour scheme.
Choose `"white"` (the default), `"red"`, `"black"` or `"blue"` (CEA dark blue).
Title, content and closing slides keep their white backgrounds.

The following deck uses a blue outline, red dividers and a black quotation slide.
The local `scheme: "white"` applies only to Midday.
Sunset returns to the red section default.

```typst
{{#include ../examples/schemes.typ}}
```

![Blue outline with two columns](generated/schemes-1.svg)

![Red section divider for Sunrise](generated/schemes-2.svg)

![Field notes on a black quotation slide](generated/schemes-3.svg)

Photographic dividers and quotations ignore inherited schemes.
Omit `scheme` or use `scheme: "white"` when passing a photograph.
An explicit nonwhite scheme with a photograph raises a compilation error.

## Language and dates

The theme supplies these labels.
Your own titles and slide text stay as written.

| Element | `lang: "en"` | `lang: "fr"` |
| --- | --- | --- |
| Outline | Contents | Sommaire |
| Closing line | Thank you for your attention | Merci de votre attention |
| Prompt | Questions? | Des questions ? |
| Final author separator | & | et |
| Example date | 2026-03-14 | 14/03/2026 |

Other languages use English labels.
To change one label, pass `title:` to `outline-slide` or `thanks:` and `questions:` to `end-slide`.
Use `config-common(datetime-format: "[year]")` to show only the year.
Date formatting applies to `datetime` values.
Content such as `date: [Spring 2026]` appears verbatim.

![Closing slide with “Merci de votre attention” and “Des questions ?”](generated/configuration-2.svg)

## Fonts and overrides

Use `text-font`, `math-font` and `code-font` to change the [default families](getting-started.md#install-from-source).
The fonts must be available to the compiler.

A setting passed to the theme applies across the deck.
A slide’s `config:` argument takes precedence for that slide.
For example, use `#slide(config: config-page(footer: none))[...]` to suppress the footer on one slide.
Keep the [theme accent](graphics.md#palette) at its default, `cea-red`.
