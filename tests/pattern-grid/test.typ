#import "/src/lib.typ": pattern-grid, cea-blue

#set page(width: auto, height: auto, margin: 10pt)

#for kind in ("cubes", "corners", "lines") {
  assert(pattern-grid(kind, ()) == none)
  assert(pattern-grid(kind, ("...", "")) == none)
  stack(
    dir: ltr,
    spacing: 12pt,
    pattern-grid(kind, ("#",)),
    pattern-grid(kind, ("###..", ".####", "..###"), color: cea-blue.dark, size: 24pt),
    pattern-grid(kind, (".#", "", "#."), size: 16pt),
  )
  v(8pt)
}
