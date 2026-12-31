# API reference

These are the public functions exported by `ceanema`.
The signatures show default values.
Import `config-info`, `config-page`, `config-colors` and `config-common` from [Touying](https://typst.app/universe/package/touying/).

## ceanema

```typst
ceanema(
  aspect-ratio: "16-9",
  lang: "en",
  text-font: "Poppins",
  math-font: "Libertinus Math",
  code-font: "Geist Mono",
  ..args,
  body,
)
```

Apply with `#show: ceanema.with(...)`.
The show rule supplies `body`.
Pass Touying configuration dictionaries as positional arguments.
See [theme settings](configuration.md) and [metadata fields](metadata.md).

## Slide constructors

All four accept a `config` dictionary that applies to that slide.
Use `utils.merge-dicts(...)` from Touying to combine configurations.

### slide

```typst
slide(title: auto, config: (:), repeat: auto, setting: body => body,
      composer: auto, ..bodies)
```

| Argument | Use |
| --- | --- |
| `title` | Override the current level-two heading. |
| `repeat` | Set the number of animation steps explicitly. |
| `setting` | Apply a function to the slide body, such as `align.with(center)`. |
| `composer` | Arrange the bodies using column widths or a custom function. |
| `..bodies` | Supply one or more content blocks. |

[Two-column example](slides.md#two-columns)

### title-slide

```typst
title-slide(config: (:), affiliations: true)
```

Show the title, subtitle, authors and event details.
[Multiple-author example](metadata.md#multiple-authors)

### outline-slide

```typst
outline-slide(title: auto, config: (:))
```

List top-level sections.
The default title follows the selected language.
[Outline example](slides.md#sections-and-the-outline)

### end-slide

```typst
end-slide(config: (:), thanks: auto, questions: auto, affiliations: true)
```

Show the corresponding author’s contact details.
With [`corresponding-author-idx: none`](metadata.md#presenting-together), show the shared `institution` and `contact` instead.
Override either [localized message](configuration.md#language-and-dates) or pass `none` to omit it.

## cea-logo

```typst
cea-logo(variant: "standard", width: auto, height: auto)
```

Choose `"standard"`, `"inverted"`, `"monochrome"` or `"monochrome-inverted"`.
The [logo](graphics.md#cea-logo) defaults to a 1 cm square and keeps its proportions within the specified dimensions.

## cea-photo

```typst
cea-photo(photo, variant: "cover", width: auto, height: auto, focal-point: (50%, 50%))
```

Pass an `image` and choose a [photographic mask](graphics.md#photographic-masks) from `"cover"`, `"left"`, `"right"`, `"top"`, `"bottom"` or `"full"`.
By default the frame fits the available space.
Setting one dimension preserves the layout’s aspect ratio, and setting both gives the exact frame size.
Supply `alt` on the source image to include its description in the tagged PDF.
Supply horizontal and vertical focal coordinates as percentages from 0% to 100%.

## cea-pattern

```typst
cea-pattern(kind, width: 100%, height: 2cm, size: 36pt, color: cea-red)
```

Fill a rectangle with [repeating artwork](graphics.md#decorative-patterns).
Choose `"cubes"`, `"lines"` or `"corners"` for `kind`.
The positive length `size` controls the horizontal distance between repeats.

## pattern-grid

```typst
pattern-grid(kind, rows, color: cea-red, size: 36pt)
```

Choose `"cubes"`, `"corners"` or `"lines"`.
Supply an array of strings containing `#` for occupied cells and `.` for gaps.
The positive length `size` sets the horizontal column spacing.
See [custom grids](graphics.md#custom-grids) and [color constants](graphics.md#palette).
