// The PowerPoint masks have two distinct cube sizes. Coordinates are in
// thousandths of the original frame, with the decorated edge on the left.
// Each pair locates the centre of a top face or the top-left of a side face.
#let cover = (
  outline: (
    (255, 0), (1000, 0), (1000, 1000), (177, 1000), (255, 940),
    (255, 857), (171, 794), (171, 714), (253, 651), (339, 716),
    (426, 649), (426, 567), (341, 503), (341, 424), (426, 359),
    (426, 276), (341, 213), (341, 131), (255, 66),
  ),
  ends: (
    ((103, 0), (233, 0), (169, 49)),
    ((238, 0), (252, 0), (252, 66), (170, 129), (170, 52)),
    ((170, 923), (252, 861), (252, 938), (172, 1000), (170, 1000)),
  ),
  face: (82.5, 62, 77),
  tops: ((254, 132), (168, 278), (339, 278), (83, 423), (254, 423),
         (169, 568), (339, 568), (169, 859)),
  sides: ((256, 197), (170, 343), (341, 343), (85, 487), (256, 487),
          (170, 633), (341, 633), (85, 778)),
)

#let panel = (
  outline: (
    (251, 0), (1000, 0), (1000, 1000), (142, 1000), (125, 989),
    (125, 938), (186, 896), (250, 938), (314, 895), (314, 841),
    (251, 800), (251, 748), (314, 706), (314, 652), (251, 611),
    (251, 557), (188, 515), (188, 464), (249, 423), (313, 465),
    (377, 422), (377, 368), (314, 326), (314, 274), (377, 232),
    (377, 178), (314, 137), (314, 83), (251, 41),
  ),
  ends: (
    ((141, 0), (231, 0), (187, 30)),
    ((235, 0), (248, 0), (248, 41), (188, 82), (188, 32)),
    ((124, 991), (138, 1000), (110, 1000)),
    ((123, 938), (123, 989), (106, 1000), (62, 1000), (62, 979)),
  ),
  face: (61, 40.5, 50),
  tops: ((250, 84), (187, 179), (312, 179), (123, 274), (250, 274),
         (187, 368), (313, 368), (187, 558), (124, 653), (250, 653),
         (61, 747), (187, 747), (124, 843), (250, 843)),
  sides: ((251, 127), (188, 222), (314, 222), (125, 316), (251, 316),
          (188, 411), (314, 411), (125, 506), (188, 600), (125, 695),
          (251, 695), (62, 790), (188, 790), (125, 885), (251, 885)),
)

// Banners use a narrower copy of the panel edge. Only the path is mirrored.
#let masks = (
  cover: (aspect: 0.985, shape: cover, mirror: false, pitch: 1),
  right: (aspect: 0.869, shape: panel, mirror: false, pitch: 1),
  left: (aspect: 0.774, shape: panel, mirror: true, pitch: 1),
  top: (aspect: 5.035, shape: panel, mirror: true, pitch: 0.141),
  bottom: (aspect: 4.992, shape: panel, mirror: false, pitch: 0.141),
  full: (aspect: 16 / 9, shape: none, mirror: false, pitch: 0),
)

#let polygon-path(points) = (
  curve.move(points.first()),
  ..points.slice(1).map(curve.line),
  curve.close(),
)

// Keep the coordinates relative so Typst can reuse a path at any size.
#let contours(variant, edge-scale) = {
  let (shape, mirror, ..) = masks.at(variant)
  if shape == none {
    return polygon-path(((0%, 0%), (100%, 0%), (100%, 100%), (0%, 100%)))
  }
  let (a, b, c) = shape.face
  let tops = shape.tops.map(((x, y)) => ((x - a, y), (x, y - b), (x + a, y), (x, y + b)))
  let sides = shape.sides.map(((x, y)) => ((x, y), (x + a, y - b), (x + a, y - b + c), (x, y + c)))
  let project((x, y)) = {
    let dx = if x == 1000 { 100% } else { x * 0.1% * edge-scale }
    assert(dx <= 100%, message: "The cube pattern does not fit. Increase the photo width or reduce its height.")
    (if mirror { 100% - dx } else { dx }, y * 0.1%)
  }
  (shape.outline, ..shape.ends, ..tops, ..sides)
    .map(points => polygon-path(points.map(project))).flatten()
}

// Centre the selected point without exposing the edge of the source image.
#let offset(view, scaled, focus) = {
  let desired = view / 2 - scaled * focus
  calc.min(0pt, calc.max(view - scaled, desired))
}

/// Crop a photo to a CEA frame, centring the focal point where possible.
#let cea-photo(photo, variant: "cover", width: auto, height: auto, focal-point: (50%, 50%)) = {
  assert(variant in masks, message: "Unknown CEA photo variant.")
  assert(type(photo) == content and photo.func() == image, message: "Expected an image.")
  assert(type(focal-point) == array and focal-point.len() == 2 and
    focal-point.all(v => type(v) == ratio and 0% <= v and v <= 100%),
    message: "Expected two focal-point percentages between 0% and 100%.")
  let (aspect, pitch, ..) = masks.at(variant)
  let alt = photo.at("alt", default: none)
  set image(width: auto, height: auto)
  block(width: width, height: height, breakable: false, layout(area => {
    let size = measure(photo)
    assert(size.width > 0pt and size.height > 0pt,
      message: "Pass an unsized image and set the dimensions on cea-photo.")
    let w = if width != auto {
      area.width
    } else if height != auto {
      area.height * aspect
    } else {
      let fit = calc.min(area.width, area.height * aspect)
      if fit == float.inf * 1pt { size.width } else { fit }
    }
    let h = if height == auto { w / aspect } else { area.height }
    assert(0pt < w and w < float.inf * 1pt and 0pt < h and h < float.inf * 1pt,
      message: "Give the photo a positive, finite frame size.")
    let zoom = calc.max(w / size.width, h / size.height)
    let (fx, fy) = focal-point

    // Scale the decorated edge with height, keeping the far edge fixed.
    let edge-scale = if width == auto or height == auto { pitch } else { h * aspect * pitch / w }

    // One image fills the compound path, keeping the crop continuous across gaps.
    let paint = tiling(size: (w, h), relative: "self", place(top + left,
      dx: offset(w, size.width * zoom, fx), dy: offset(h, size.height * zoom, fy),
      scale(zoom * 100%, origin: top + left, box(..size, photo)),
    ))
    let path = curve(fill: paint, stroke: none, ..contours(variant, edge-scale))
    let frame = box(width: w, height: h, path)
    // A curve alone is a PDF artifact, even if its fill has an image description.
    if alt == none { frame } else {
      box(width: w, height: h, figure(frame, kind: image, numbering: none, outlined: false, alt: alt))
    }
  }))
}
