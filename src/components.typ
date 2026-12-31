#import "@preview/touying:0.8.1": config-page, utils
#import "graphics.typ" as graphics
#import "metadata.typ": contributors, present

#let event-info(self) = {
  let conference = self.info.at("conference", default: none)
  (conference, utils.display-info-date(self))
    .filter(present)
    .join([ --- ])
}

// The clear space in the CEA guide (p. 5) is the height of the
// underlined wordmark, about 35% of the square on each side.
#let clearance(side) = side * 0.36

#let footer = config-page(
  footer: self => context {
    set text(size: 10pt, fill: self.colors.text)
    let info = self.info
    let title = if info.short-title == auto { info.title } else { info.short-title }

    let byline = (title, contributors(info).corresponding-author.name).filter(present).join([ --- ])
    let side = calc.max(10mm, page.width * (28.82 / 960))
    let gap = clearance(side)
    align(bottom, block(
      width: 100%,
      inset: (y: gap, x: calc.max(gap, page.width * (20.31 / 960))),
      fill: self.colors.white,
      grid(
        align: (center + horizon, left + horizon, left + horizon, right + horizon),
        columns: (side, 1fr, auto, auto),
        column-gutter: gap,
        graphics.cea-logo(width: side),
        block(width: 100%, byline),
        event-info(self),
        text(weight: "bold", fill: self.colors.primary, context {
          utils.slide-counter.display("1/") + utils.last-slide-number
        }),
      ),
    ))
  },
  footer-descent: 0%,
  margin: (bottom: 60pt),
)

#let body-inset = 45pt

#let header = config-page(
  header: self => {
    set text(weight: "bold", fill: self.colors.primary, size: 28pt)
    let title = if self.store.title != none {
      utils.call-or-display(self, self.store.title)
    } else {
      utils.display-current-heading(level: 2, numbered: false)
    }

    align(top, block(width: 100%, height: 70pt, fill: self.colors.white, {
      place(top + right, graphics.decoration(self.colors.primary, graphics.header-pattern))
      block(height: 100%, width: 100%, inset: (
        y: 1em, left: body-inset, right: graphics.header-width,
      ), title)
    }))
  },
  header-ascent: 0%,
  margin: (x: body-inset, top: 90pt),
)

#let cover-page(colors) = config-page(
  fill: colors.white,
  margin: (left: 6%, top: 10.63%),
  background: place(top + right, graphics.decoration(colors.primary, graphics.cover-pattern)),
)

#let section-page(colors) = config-page(
  margin: (top: 0pt),
  fill: colors.white,
  background: place(top, graphics.decoration(colors.primary, graphics.section-pattern)),
)

#let center-section(body) = context block(
  height: 100%,
  inset: (top: graphics.section-height(page.width)),
  align(horizon, body),
)

// Keep each detail as a separate stack item so the cover controls spacing.
#let cover(self, title, subtitle, ..details) = context {
  set text(fill: self.colors.text)
  let side = 142.02 * calc.min(page.width / 960, page.height / 540)
  stack(
    dir: ttb,
    spacing: 5%,
    grid(
      columns: (side, 1fr),
      column-gutter: clearance(side),
      align: left + horizon,
      graphics.cea-logo(width: side),
      self.info.at("extra-logos", default: self.info.logo),
    ),
    v(clearance(side) + 1.25em),
    if present(title) { text(size: 36pt, weight: "bold", title) },
    if present(subtitle) { text(size: 24pt, subtitle) },
    v(1fr),
    ..details.pos(),
    text(size: 12pt, {
      box(width: 1fr, repeat(" "))
      event-info(self)
    }),
  )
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
