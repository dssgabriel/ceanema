# Writing slides

A single `=` starts a section and generates a numbered divider.
A double `==` starts a content slide and supplies its header.
A paragraph directly after a section title gets its own slide after the divider.

## Sections and the outline

```typst
{{#include ../examples/structure.typ}}
```

The outline lists top-level sections.
Select an entry in the PDF to jump to its divider.

![Outline with links to Physical model and Numerical method](generated/structure-1.svg)

The first section creates a numbered divider.

![Numbered Physical model section divider](generated/structure-2.svg)

Use `===` for a bold, unnumbered subtitle within a slide.
You can use several subtitles on the same slide.
Only top-level sections appear in the outline.

![Heat equation on the third slide](generated/structure-3.svg)

For a long heading, append `#short-heading[Compact title]` to the heading line.
Touying can then use the short form when the full title does not fit.

## Slide variants

Use headings for ordinary sections and content slides.
To remove distractions around a figure, use `#slide(title: [Results], decoration: none)[...]`.
This removes the decorative cubes and leaves the body margins and footer unchanged.
You can also [set defaults across the deck](configuration.md#default-slide-layouts).
For an outline, divider or quotation, use a [colour scheme](configuration.md#colour-schemes) to coordinate the background, lettering, decorative cubes and logo.

| Slide | Standard decoration | Photographic layout |
| --- | --- | --- |
| Title and closing | Cover pattern | Cover mask |
| Section | Top strip | `"right-panel"` or `"left-panel"` |
| Content | Header cubes | Either panel, `"top-banner"`, `"bottom-banner"` or `"full-bleed"` |
| Outline | Right strip | — |
| Quotation | Cover pattern | Full-page background |

### Photographs

Pass an unsized image as `photo` and the constructor reserves space for the [photographic mask](graphics.md#photographic-masks).
On content slides and section dividers, the default is `"right-panel"`.
Only these two constructors take a `variant` argument.
Use `focal-point` to keep the subject visible.

On a top banner, the title appears in white over the photograph.
Use `title-color: cea-black` for a light photograph.

Side photographs extend to the bottom of the slide.
On a left panel, the short title and author appear in white beside the logo.
On a right panel, the conference and date appear in white.
Use `event-color: cea-black` for a light photograph.
The slide number stays red by default.

```typst
#slide(
  title: [Optical alignment],
  photo: image("bench.jpg", alt: "The detector faces the laser across the optical bench."),
  focal-point: (65%, 40%),
)[
  Record a reference signal before inserting the sample.
]
```

The `"full-bleed"` variant fills the slide and keeps the CEA logo in the lower left.
It counts as a slide but hides the header and footer.
Omit the body for an uninterrupted image or supply content to place directly over it.

```typst
#slide(variant: "full-bleed", photo: image("chamber.jpg"))
```

### Quotations

Use `quote-slide` for a short quotation with optional attribution.
The theme adds quotation marks and right-aligns the attribution below the text.
Quotation marks are black on red, white on blue and red on white or black.
If a custom background matches the quotation marks, they inherit the text colour.
A photograph gets a translucent black overlay to improve contrast.
For a solid background, omit `photo` and choose a scheme.

```typst
#quote-slide(photo: image("particles.jpg"), attribution: [Richard Feynman])[
  What I cannot create, I do not understand.
]
```

![Quotation with red marks, a right-aligned attribution and the cover pattern](generated/variants-7.svg)

### Section dividers and outlines

Use `#section-slide[Title]` in place of `= Title` to customize one divider.
Both forms create numbered sections and link from the outline.
On photographic dividers, the picture spans the full slide height and only the CEA logo remains in the footer.
These dividers still count towards the slide total.
Set `columns: 2` on the outline to split the entries into two columns.
Read down the left column first.

![A two-column outline with a band of red cubes](generated/variants-2.svg)

![A numbered divider with a photograph on the right](generated/variants-3.svg)

![A content slide with a panel on the left](generated/variants-4.svg)

### Complete example

The example reuses the landscape from [the mask example](graphics.md#photographic-masks).
For your own deck, replace `#import "photo.typ": scene` with `#let scene = image("hills.jpg")`.

```typst
{{#include ../examples/variants.typ}}
```

## Two columns

Use `slide` directly to control layout.
Each content block supplies one column.
In this example the first column gets twice the width of the second.

```typst
{{#include ../examples/columns.typ}}
```

![Two columns showing a mesh refinement explanation and the change in grid spacing](generated/columns-1.svg)

## Reveals and numbering

Insert `#pause` between two paragraphs to reveal the second on the next step.
Both PDF pages keep the same slide number.

By default, `#end-slide()` leaves the closing slide out of the total.
Use `#end-slide(config: config-common(freeze-slide-counter: false))` to count it.
Place `#show: appendix` before your backup slides to keep them out of the main total.

See [Authors and metadata](metadata.md#corresponding-author) for the closing contact block and [the API reference](reference.md) for all slide constructors.
