# Colors and graphics

## CEA logo

Use `cea-logo` to place the logo independently of the slide layout.
The standard and inverted logos use CEA red even when you change the theme’s primary color.
The two monochrome variants work for black-and-white printing.

```typst
{{#include ../examples/logos.typ}}
```

![White on red, red on white, white on black and black on white CEA logos](generated/logos-1.svg)

The default logo is a 1 cm square.
Set either `width` or `height` to resize it proportionally.

## Decorative patterns

Use `cea-pattern` to fill a rectangular strip with cubes, lines or corners.
Set `width` and `height` to change the area covered.
Set `size` to change the horizontal spacing between repeats, scaling the artwork with it.
For cubes, `size` is the full cube width before the outline.

The gaps are transparent.
The last example puts white corners on a blue background by wrapping the pattern in a filled block.

```typst
{{#include ../examples/patterns.typ}}
```

![Red cubes, blue angular lines and white corners on blue](generated/patterns-1.svg)

## Custom grids

Use `pattern-grid` to choose which cells to draw.
Each `#` places one motif and each `.` leaves a gap.
The same rows produce three different arrangements.

```typst
{{#include ../examples/pattern-grid.typ}}
```

![The same cells drawn with staggered cubes, aligned corners and diagonal lines](generated/pattern-grid-1.svg)

- `"cubes"` shifts every second row half a cube to the right.
- `"corners"` aligns the rows and columns.
- `"lines"` steps down and right across each row and down and left between rows.

As with `cea-pattern`, `size` sets the horizontal distance between consecutive columns.
The result fits the occupied cells, preserving internal gaps.
An empty grid draws nothing.

## Palette

Use a named constant directly, or look up a key in `color-palette`.
For example, `cea-blue.dark` and `color-palette.dblue` give the same color.

| Constant | Palette key | RGB |
| --- | --- | --- |
| `cea-red` | `red` | `#E50019` |
| `cea-black` | `black` | `#000000` |
| `cea-white` | `white` | `#FFFFFF` |
| `cea-blue.dark` | `dblue` | `#3E4A83` |
| `cea-blue.light` | `lblue` | `#7E9CBB` |
| `cea-yellow` | `yellow` | `#FFCD31` |
| `cea-gray` | `gray` | `#1E1E1E` |
| `cea-macaron` | `macaron` | `#DA837B` |
| `cea-archipel` | `archipel` | `#00939D` |
| `cea-opera` | `opera` | `#BD987A` |
| `cea-glycine` | `glycine` | `#A72587` |

The palette also exposes `text` (gray), `primary` (red), `secondary`
(yellow), `complementary-dark` (dark blue) and `complementary-light`
(light blue). Override `primary` with [theme configuration](configuration.md)
to change headings, list markers and decorative cubes. The CEA logo
keeps its original colors. Standalone patterns use their own
`color` argument.
