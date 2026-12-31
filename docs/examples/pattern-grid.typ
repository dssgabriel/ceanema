#import "@local/ceanema:0.3.0": pattern-grid, cea-blue

#set page(width: auto, height: auto, margin: 12pt)

#let rows = ("###..", ".####", "..###")
#stack(
  dir: ltr,
  spacing: 24pt,
  ..("cubes", "corners", "lines").map(kind =>
    pattern-grid(kind, rows, color: cea-blue.dark, size: 24pt)
  ),
)
