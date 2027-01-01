#import "colors.typ": cea-red, cea-white, cea-black

#let logo = read("../assets/cea-logo.svg")

/// Draw the CEA logo in one of its fixed color combinations.
#let cea-logo(variant: "standard", width: auto, height: auto) = {
  let (background, foreground) = (
    standard: (cea-red, cea-white),
    inverted: (cea-white, cea-red),
    monochrome: (cea-black, cea-white),
    monochrome-inverted: (cea-white, cea-black),
  ).at(variant)
  let svg = logo.replace("#E50019", background.to-hex()).replace("#FFFFFF", foreground.to-hex())
  if width == auto and height == auto { width = 1cm }
  image(bytes(svg), width: width, height: height, fit: "contain")
}

// Reference the named shapes directly, without their standalone viewports.
#let motif(path) = read(path).replace(regex("<svg[^>]*>|</svg>"), "")
#let cube = motif("../assets/cube.svg")
#let corner = motif("../assets/corner.svg")
#let lines = motif("../assets/lines.svg")

// Typst uses a Unicode minus sign, but SVG expects an ASCII hyphen.
#let svg-number(value) = str(value).replace("−", "-")

#let repeat-shape(viewport, color, shape, id, positions) = {
  let cells = positions.map(((x, y)) =>
    "<use href=\"#" + id + "\" x=\"" + svg-number(x) + "\" y=\"" + svg-number(y) + "\"/>"
  ).join()
  bytes(
    "<svg xmlns=\"http://www.w3.org/2000/svg\" " + viewport + " color=\"" + color.to-hex() + "\">"
    + "<defs>" + shape + "</defs>" + cells + "</svg>"
  )
}

// Bounds include the stroke of the standalone motif.
#let motifs = (
  cubes: (
    shape: cube, id: "cube", column: (2, 0), row: (1, 1.67),
    bounds: (-1.028, -1.568, 1.028, 0.928),
  ),
  corners: (
    shape: corner, id: "corner", column: (48.34, 0), row: (0, 39.9),
    bounds: (10.25, 6, 38.721, 34.471),
  ),
  lines: (
    shape: lines, id: "lines", column: (143.967, 78.43), row: (-29.792, 139.197),
    bounds: (-1.782, -1.782, 145.749, 140.979),
    // Upper left of CEA_PATTERN artboard 1.
    origin: (103.94, 4.29),
  ),
)

/// Fill a rectangle with a repeating motif. Size is the horizontal pitch.
#let cea-pattern(kind, width: 100%, height: 2cm, size: 36pt, color: cea-red) = {
  assert(type(size) == length and size > 0pt, message: "Expected a positive pattern size.")
  let tile = motifs.at(kind)
  let (dx, dy) = tile.column
  let (sx, sy) = tile.row
  block(width: width, height: height, clip: true, breakable: false, layout(area => {
    let w = area.width / size * dx
    let h = area.height / size * dx
    let (left, top) = tile.at("origin", default: (0, 0))
    // Each row descends by dy per column. Find the rows crossing the viewport
    // from their intercepts at x = 0, allowing a motif beyond each edge.
    let pitch = sy - sx * dy / dx
    let positions = ()
    for row in range(calc.floor(-(w + left) * dy / dx / pitch) - 1, calc.ceil((h + top) / pitch) + 2) {
      let start = calc.floor((left - row * sx) / dx)
      for col in range(start - 1, start + calc.ceil(w / dx) + 2) {
        let x = col * dx + row * sx - left
        let y = col * dy + row * sy - top
        if -sy <= y and y <= h + sy { positions.push((x, y)) }
      }
    }
    let viewport = "viewBox=\"0 0 " + str(w) + " " + str(h) + "\""
    image(repeat-shape(viewport, color, tile.shape, tile.id, positions), width: area.width, height: area.height)
  }))
}

// Map occupied cells onto the same lattice used for rectangular fills.
// Only the cubes alternate between two horizontal offsets.
#let grid-positions(kind, rows) = {
  let tile = motifs.at(kind)
  let (dx, dy) = tile.column
  let (sx, sy) = tile.row
  let positions = ()
  for (row, cells) in rows.enumerate() {
    assert(type(cells) == str and cells.match(regex("[^.#]")) == none,
      message: "Pattern rows must contain only '#' and '.'.")
    let shift = if kind == "cubes" { calc.rem(row, 2) } else { row }
    for (col, cell) in cells.clusters().enumerate() {
      if cell == "#" {
        positions.push((col * dx + shift * sx, col * dy + row * sy))
      }
    }
  }
  positions
}

#let grid-image(kind, positions, bounds, width, color) = {
  let tile = motifs.at(kind)
  let viewport = "viewBox=\"" + bounds.map(svg-number).join(" ") + "\""
  image(repeat-shape(viewport, color, tile.shape, tile.id, positions), width: width)
}

// Use the same pitch across layouts. Alternate rows extend half a cube
// beyond the right edge. The section strip also bleeds on the left.
#let columns = 42.5
#let row-step = motifs.cubes.row.last()

#let decoration-grid(rows) = {
  let (_, top, _, bottom) = motifs.cubes.bounds
  let pitch = motifs.cubes.column.first()
  // Match the cover crop in PowerPoint layout 1 on every slide.
  let hide-top = 0.46 * pitch
  let count = calc.max(..rows.map(row => row.len()))
  let visible = calc.min(count, columns)
  let left = -pitch / 2
  let height = (rows.len() - 1) * row-step + bottom - top - hide-top
  (
    positions: grid-positions("cubes", rows),
    bounds: (left, top + hide-top, visible * pitch, height),
    width: visible / columns,
    height: height / (columns * pitch),
  )
}

#let cover-pattern = decoration-grid((
  "##########",
  "##########",
  "##########",
  "##..######",
  "....######",
  "....######",
  "....######",
  "....##.###",
  "........##",
))

#let header-pattern = decoration-grid((
  "##.######",
  "...##.###",
  ".......##",
))

#let section-pattern = {
  let strip = decoration-grid(("#" * calc.ceil(columns),) * 2)
  // The stagger leaves half a cell open at the left of the second row.
  strip.positions.push((strip.bounds.first(), row-step))
  strip
}

#let header-width = header-pattern.width * 100%
#let section-height(width) = width * section-pattern.height

#let decoration(color, pattern) = layout(area =>
  grid-image("cubes", pattern.positions, pattern.bounds, area.width * pattern.width, color)
)

// Use the same top crop and stagger as the horizontal decorations.
#let strip-width = 100% / columns
#let vertical-strip(color) = layout(area => {
  let width = area.width / columns
  let height = area.height / width * motifs.cubes.column.first()
  let rows = calc.ceil(height / row-step) + 1
  let strip = decoration-grid(("#",) * rows)
  strip.bounds.last() = height
  grid-image("cubes", strip.positions, strip.bounds, width, color)
})

/// Draw selected motifs. Each # marks an occupied cell and each . a gap.
/// Size is the horizontal distance between adjacent columns.
#let pattern-grid(kind, rows, color: cea-red, size: 36pt) = {
  assert(type(rows) == array, message: "Expected an array of pattern strings.")
  assert(type(size) == length and size > 0pt, message: "Expected a positive pattern size.")
  let tile = motifs.at(kind)
  let pitch = tile.column.first()
  let (x0, y0, x1, y1) = tile.bounds
  let positions = grid-positions(kind, rows)
  if positions.len() == 0 { return none }

  let xs = positions.map(pos => pos.first())
  let ys = positions.map(pos => pos.last())
  let left = calc.min(..xs) + x0
  let top = calc.min(..ys) + y0
  let width = calc.max(..xs) + x1 - left
  let height = calc.max(..ys) + y1 - top
  grid-image(kind, positions, (left, top, width, height), size * (width / pitch), color)
}
