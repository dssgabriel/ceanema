#import "@preview/touying:0.8.1": config-page, utils
#import "graphics.typ" as graphics
#import "photo.typ": cea-photo
#import "colors.typ": scheme-colors
#import "metadata.typ": contributors, present

#let event-info(self) = {
  let conference = self.info.at("conference", default: none)
  (conference, utils.display-info-date(self))
    .filter(present)
    .join([ --- ])
}

// Leave the height of the underlined wordmark clear on each side of the logo.
#let clearance(side) = side * 0.36

#let strip-width = graphics.strip-width
#let panel-width = 42%
#let banner-height = 25%
#let footer-height = 60pt

#let footer-geometry(width) = {
  let side = calc.max(10mm, width * (28.82 / 960))
  let gap = clearance(side)
  (side, (x: calc.max(gap, width * (20.31 / 960)), y: gap))
}

#let footer(style: none, strip: false, panel: none, event-color: auto) = config-page(
  footer: self => context {
    let colors = if style == none { scheme-colors(self.colors, auto, "white") } else { style }
    set text(size: 10pt, fill: colors.text)
    let info = self.info
    let title = if info.short-title == auto { info.title } else { info.short-title }

    let byline = (title, contributors(info).corresponding-author.name).filter(present).join([ --- ])
    let ink = if event-color == auto { self.colors.white } else { event-color }
    let (side, inset) = footer-geometry(page.width)
    align(bottom + left, block(
      width: if strip { 100% - strip-width } else { 100% },
      inset: inset,
      fill: if panel not in ("left", "right") { colors.background },
      grid(
        align: (center + horizon, left + horizon, left + horizon, right + horizon),
        columns: (side, 1fr, auto, auto),
        column-gutter: inset.y,
        graphics.cea-logo(variant: colors.logo, width: side),
        block(width: 100%, {
          set text(fill: ink) if panel == "left"
          byline
        }),
        {
          set text(fill: ink) if panel == "right"
          event-info(self)
        },
        text(weight: "bold", fill: colors.at("counter", default: colors.primary), context {
          utils.slide-counter.display("1/") + utils.last-slide-number
        }),
      ),
    ))
  },
  footer-descent: 0%,
  margin: (bottom: footer-height),
)

#let body-inset = 45pt

// Reserve the same space in the heading, body and divider for a side panel.
#let side-margins(variant) = {
  if variant == "left" { (left: panel-width + body-inset) }
  else if variant == "right" { (right: panel-width + body-inset) }
  else if variant == "strip" { (right: strip-width + body-inset) }
  else { (:) }
}

#let slide-title(self) = if self.store.title != none {
  utils.call-or-display(self, self.store.title)
} else {
  utils.display-current-heading(level: 2, numbered: false)
}

// The page header would be hidden behind the banner in the slide body.
#let banner-title(self, color) = context {
  let ink = if color == auto { self.colors.white } else { color }
  set text(weight: "bold", fill: ink, size: 28pt)
  let top-inset = page.margin.top
  place(top + left, dy: 1em - top-inset.length - top-inset.ratio * page.height, slide-title(self))
}

#let header(variant, title-color: auto) = {
  let sides = side-margins(variant)
  let margin = (x: body-inset, top: if variant == "top" { banner-height + 28pt } else { 90pt }, ..sides)
  if variant == "bottom" { margin.bottom = footer-height + banner-height }
  if variant == "top" { return config-page(margin: margin) }
  let render = self => context {
    let ink = if title-color == auto { self.colors.primary } else { title-color }
    set text(weight: "bold", fill: ink, size: 28pt)
    let title = slide-title(self)
    let decorated = variant == "standard"
    let inset = (
      top: 1em,
      left: sides.at("left", default: body-inset),
      right: if decorated { graphics.header-width } else { sides.at("right", default: body-inset) },
    )
    align(top, block(width: 100%, height: if decorated { 70pt } else { 100% },
      fill: if decorated { self.colors.white }, {
        if decorated {
          place(top + right, graphics.decoration(self.colors.primary, graphics.header-pattern))
        }
        block(width: 100%, inset: inset, if variant in ("left", "right") {
          utils.fit-to-height(height: 44pt, grow: false, title)
        } else { title })
      },
    ))
  }
  config-page(header: render, header-ascent: 0%, margin: margin)
}

#let cover-pattern(colors) = place(top + right, graphics.decoration(colors.primary, graphics.cover-pattern))

#let cover-page(colors, variant) = config-page(
  fill: colors.white,
  margin: (left: 6%, top: 10.63%),
  background: if variant == "standard" { cover-pattern(colors) },
)

#let section-page(colors, variant) = config-page(
  margin: (top: 0pt, ..side-margins(variant)),
  fill: colors.background,
  background: if variant == "standard" {
    place(top, graphics.decoration(colors.primary, graphics.section-pattern))
  },
)

#let strip(colors) = config-page(
  fill: colors.background,
  background: place(top + right, graphics.vertical-strip(colors.primary)),
)

// Place photos in the slide body so their alternative text survives PDF export.
#let photo-layer(variant, photo, focus, divider: false, shade: none, logo: "standard") = context {
  let margin = page.margin
  let x = margin.left.length + margin.left.ratio * page.width
  let y = margin.top.length + margin.top.ratio * page.height
  let render = cea-photo.with(photo, variant: variant, focal-point: focus)
  place(top + left, dx: -x, dy: -y, block(width: page.width, height: page.height, {
    if variant == "cover" {
      place(top + right, render(width: 50%, height: 100%))
    } else if variant in ("left", "right") {
      let side = if variant == "left" { left } else { right }
      place(top + side, render(width: panel-width, height: 100%))
    } else if variant in ("top", "bottom") {
      let above = variant == "top"
      place(if above { top } else { bottom }, dy: if above { 0pt } else { -footer-height },
        render(width: 100%, height: banner-height))
    } else if photo != none {
      place(top + left, render(width: 100%, height: 100%))
      if shade != none { place(top + left, rect(width: 100%, height: 100%, fill: shade, stroke: none)) }
    }
    if divider or variant == "full" {
      let (side, inset) = footer-geometry(page.width)
      place(bottom + left, dx: inset.x, dy: -inset.y, graphics.cea-logo(variant: logo, width: side))
    }
  }))
}

#let center-section(body) = context block(
  height: 100%,
  inset: (top: graphics.section-height(page.width)),
  align(horizon, body),
)

// Keep each detail as a separate stack item so the cover controls spacing.
#let cover(self, title, subtitle, photographic: false, event-color: auto, ..details) = context {
  set text(fill: self.colors.text)
  let side = 142.02 * calc.min(page.width / 960, page.height / 540)
  let logos = grid(
    columns: (side, 1fr),
    column-gutter: clearance(side),
    align: left + horizon,
    graphics.cea-logo(width: side),
    {
      set image(fit: "contain") if photographic
      self.info.at("extra-logos", default: self.info.logo)
    },
  )
  let lines = (
    if present(title) { text(size: 36pt, weight: "bold", title) },
    if present(subtitle) { text(size: 24pt, subtitle) },
  )
  let ink = if event-color != auto { event-color } else if photographic { self.colors.white } else { self.colors.text }
  let event = text(size: 12pt, fill: ink, event-info(self))
  let items = stack.with(dir: ttb, spacing: 5%)
  if photographic {
    set par(leading: 12pt)
    // Fit the title in the space left by the logos and author or contact details.
    grid(
      columns: (42% * page.width, 1fr, 26% * page.width), rows: (auto, 1fr, auto, auto),
      logos,
      grid.cell(x: 0, y: 1, inset: (top: clearance(side), bottom: 14pt),
        utils.fit-to-height(height: 100%, grow: false, lines.filter(it => it != none).join(linebreak()))),
      grid.cell(x: 0, y: 2, inset: (bottom: 12pt), items(..details.pos())),
      grid.cell(x: 2, y: 3, align: right, event),
    )
  } else {
    items(logos, v(clearance(side) + 1.25em), ..lines, v(1fr), ..details.pos(),
      text(size: 12pt, { box(width: 1fr, repeat(" ")); event }))
  }
}

#let author-details(self, affiliations: true) = {
  let (people, index, corresponding-author) = contributors(self.info)
  if people.len() == 0 {
    return (if affiliations { text(size: 12pt, corresponding-author.affiliations.join[\ ]) },)
  }
  let institutions = people.map(person => person.affiliations).flatten().dedup()
  let names = people.enumerate().map(((i, person)) => {
    if i == index { underline(person.name) } else { person.name }
    if affiliations and person.affiliations.len() > 0 {
      let indices = person.affiliations.map(aff => str(institutions.position(a => a == aff) + 1))
      super(typographic: false, indices.join[,])
    }
  })
  (
    text(size: 16pt, names.join([, ], last: self.store.locale.last-author)),
    if affiliations and institutions.len() > 0 {
      text(size: 12pt, institutions.enumerate().map(
        ((i, aff)) => super(str(i + 1)) + [ ] + aff
      ).join[\ ])
    },
  )
}

#let contact(info, affiliations: true) = {
  let person = contributors(info).corresponding-author
  let institution = person.affiliations.at(0, default: none)
  let lines = (
    if affiliations and present(institution) { text(weight: "bold", institution) },
    person.name,
    if present(person.email) { link("mailto:" + person.email) } else { info.contact },
  ).filter(present)
  if lines.len() > 0 { text(size: 14pt, lines.join[\ ]) }
}
