#import "/src/lib.typ": cea-photo

#set page(width: 400pt, height: auto, margin: 8pt, fill: luma(225))

// Asymmetric marks expose unwanted mirroring, stretching and crop drift.
#let artwork = bytes(```
<svg xmlns="http://www.w3.org/2000/svg" width="300" height="200">
  <rect width="300" height="200" fill="#164677"/>
  <circle cx="100" cy="50" r="32" fill="#ffdb57"/>
  <path d="M0 170H275V0" fill="none" stroke="#00c7aa" stroke-width="24"/>
</svg>
```.text)
#let target = image(artwork)

// Deck-wide sizing rules must leave the crop unchanged on both pages.
#set image(width: 100%)
#grid(columns: (1fr, 1fr, 1fr), gutter: 6pt,
  cea-photo(target),
  cea-photo(target, variant: "left", focal-point: (0%, 50%)),
  cea-photo(target, variant: "right", focal-point: (100%, 50%)),
)
#cea-photo(target, variant: "top", focal-point: (50%, 0%))
#cea-photo(target, variant: "bottom", focal-point: (50%, 100%))
#cea-photo(target, variant: "full", width: 60%, height: 120pt)

// All six defaults must fit the body of a standard slide.
#context {
  let bounds = (width: 752pt, height: 324pt)
  let size(..args) = measure(cea-photo(target, ..args), ..bounds)
  for variant in ("cover", "left", "right", "top", "bottom", "full") {
    let frame = size(variant: variant)
    assert(frame.width <= bounds.width and frame.height <= bounds.height)
    assert(frame.width == bounds.width or frame.height == bounds.height)
  }
  assert.eq(size(height: 200pt), (width: 197pt, height: 200pt))
  assert.eq(size(width: 197pt), (width: 197pt, height: 200pt))
  assert.eq(size(width: 240pt, height: 120pt), (width: 240pt, height: 120pt))
}

#set page(height: 216pt)
#set image(width: 90pt, height: 90pt, fit: "contain")
#let description = "Yellow disc above an aqua stripe."
#let focus = (65%, 40%)
#grid(
  columns: (116pt, 1fr, 64pt), rows: (110pt, 84pt), gutter: 6pt,
  cea-photo(target, focal-point: focus),
  cea-photo(image(artwork, alt: description), variant: "right", width: 100%, height: 100%),
  cea-photo(target, variant: "left", width: 100%, height: 100%),
  grid.cell(colspan: 3, cea-photo(target, variant: "bottom", width: 100%, height: 100%, focal-point: focus)),
)

#context {
  let figures = query(figure)
  assert.eq(figures.len(), 1)
  assert.eq(figures.first().alt, description)
  assert.eq(figures.first().numbering, none)
}
