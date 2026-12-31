# Colors and graphics

## CEA logo

Use `cea-logo` to place the logo independently of the slide layout.
Follow the CEA graphic charter (pp. 6–7).

- Use the standard logo by default.
- Use the inverted logo (red lettering and rule on white) only on red backgrounds or backgrounds incompatible with CEA red.
- Use the black or white monochrome variants only when color printing or display is impossible.

Keep the square background, proportions, orientation and opacity intact.

```typst
{{#include ../examples/logos.typ}}
```

![White on red, red on white, white on black and black on white CEA logos](generated/logos-1.svg)

The default logo is a 1 cm square.
Set either `width` or `height` to resize it proportionally.

The theme reserves clear space around the CEA logo on covers and in the footer.
When placing the logo yourself, leave at least the height of the underlined CEA lettering on all four sides (about 35% of the square’s width).
The CEA graphic charter specifies a minimum height of 10 mm in print and 30 pixels on the web.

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

Keep `primary` at `cea-red` for headings, list markers and slide decorations.
Reserve Archipel, Macaron, Glycine and Opéra for complex graphics that need more colors than the main palette provides (CEA graphic charter, pp. 14–16).
For scientific figures, feel free to use the plotting library’s default palette or retain the colors of a supplied figure.

The palette also exposes `text` (gray), `secondary` (yellow), `complementary-dark` (dark blue) and `complementary-light` (light blue).
Standalone patterns use their own `color` argument.
