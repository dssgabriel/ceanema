#import "@preview/touying:0.8.1": (
  config-common, config-page, touying-set-config, touying-slide, touying-slide-wrapper, utils,
)
#import "colors.typ": scheme-colors
#import "components.typ": (
  header, banner-title, footer, cover-page, cover-pattern, section-page, center-section, cover, author-details,
  contact, photo-layer, strip,
)

// Touying applies config when rendering. Resolve it here too for components
// built before touying-slide, including covers and list markers.
#let page-defaults(self, ..defaults) = utils.merge-dicts(
  self, ..defaults.pos(), (page: self.store.page-overrides),
)

#let content-style(colors, body) = {
  show heading.where(level: 3): it => text(size: 18pt, weight: "bold", fill: colors.text, it.body)
  set list(marker: x => {
    let markers = (text(fill: colors.primary, sym.square.filled), sym.square.filled)
    markers.at(calc.min(x, markers.len() - 1))
  })
  set enum(full: true, numbering: (..n) => {
    let level = n.pos().len()
    if level == 1 {
      text(fill: colors.primary)[*#n.pos().last().*]
    } else if level == 2 {
      [*#n.pos().last().*]
    } else {
      [#n.pos().last().]
    }
  })
  body
}

// Translate slide layouts to the corresponding photographic masks.
#let panels = (right-panel: "right", left-panel: "left")
#let layouts = (..panels, top-banner: "top", bottom-banner: "bottom", full-bleed: "full")

#let resolve(variant, photo, choices) = {
  if photo == none {
    assert(variant == auto, message: "A photographic layout requires a photo.")
    return "standard"
  }
  let name = if variant == auto { "right-panel" } else { variant }
  assert(name in choices, message: "Expected a photographic variant from " + repr(choices.keys()))
  choices.at(name)
}

/// Render a content slide with an optional photographic panel or banner.
#let slide(
  title: auto,
  title-color: auto,
  decoration: auto,
  variant: auto,
  photo: none,
  focal-point: (50%, 50%),
  event-color: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  assert("scheme" not in bodies.named(), message: "Content slides do not accept a scheme.")
  let name = resolve(variant, photo, layouts)
  let decoration = if decoration == auto { self.store.slide-decoration } else { decoration }
  assert(decoration in ("header", none), message: "Expected decoration to be \"header\" or none.")
  if photo == none and decoration == none { name = none }
  if title != auto { self.store.title = title }

  if name == "full" {
    self = page-defaults(self, config-page(margin: (x: 45pt, y: 60pt)))
  } else {
    self = page-defaults(self, footer(panel: name, event-color: event-color), header(name, title-color: title-color))
  }
  let resolved = utils.merge-dicts(self, config)
  let colors = resolved.colors
  set text(fill: colors.text, size: 16pt)
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: body => {
      if photo != none { photo-layer(name, photo, focal-point) }
      if name == "top" { banner-title(resolved, title-color) }
      content-style(colors, setting(body))
    },
    composer: composer,
    ..bodies,
  )
})

/// Set a short quotation and optional attribution over a solid colour or photograph.
#let quote-slide(
  attribution: none, scheme: auto, photo: none, focal-point: (50%, 50%),
  background: auto, color: auto, config: (:), body,
) = touying-slide-wrapper(self => {
  let colors = utils.merge-dicts(self, config).colors
  let style = scheme-colors(colors, scheme, self.store.quote-scheme, photo: photo)
  let fill = if background != auto { background } else if photo == none { style.background }
    else { rgb("#00000066") }
  let ink = if color != auto { color } else if photo == none { style.text } else { colors.white }
  self = page-defaults(self, config-page(
    margin: (x: 15%, y: 12%),
    fill: if photo == none { fill } else { colors.white },
    background: if photo == none { cover-pattern(style) },
  ))
  touying-slide(self: self, config: config, {
    photo-layer("full", photo, focal-point, shade: fill, logo: style.logo)
    set text(fill: ink)
    set par(leading: 0.4em)
    let mark-color = style.at("marks", default: style.primary)
    let mark = if fill == mark-color { smartquote() } else {
      text(fill: mark-color, size: 1.2em, smartquote())
    }
    align(horizon, grid(columns: (auto,), row-gutter: 24pt,
      text(size: 36pt, weight: "bold", quote(quotes: false, mark + body + mark)),
      ..if attribution != none { (grid.cell(align: right, text(size: 18pt, attribution)),) } else { () },
    ))
  })
})

#let cover-slide(config, photo, focus, closing: false, content) = touying-slide-wrapper(self => {
  let name = if photo == none { "standard" } else { "cover" }
  let resolved = utils.merge-dicts(self, config)
  self = page-defaults(self, cover-page(resolved.colors, name),
    if closing { config-common(freeze-slide-counter: true) } else { (:) })
  let body = {
    if photo != none { photo-layer(name, photo, focus) }
    content(resolved)
  }
  touying-slide(self: self, config: config, body)
})

/// Introduce the presentation and underline the corresponding author, if selected.
#let title-slide(
  config: (:), affiliations: true, photo: none, focal-point: (50%, 50%), event-color: auto,
) = cover-slide(config, photo, focal-point, self =>
  cover(self, self.info.title, self.info.subtitle, photographic: photo != none, event-color: event-color,
    ..author-details(self, affiliations: affiliations))
)

/// Close with individual or shared contact details. Exclude this slide from the total by default.
#let end-slide(
  config: (:), thanks: auto, questions: auto, affiliations: true,
  photo: none, focal-point: (50%, 50%), event-color: auto,
) = cover-slide(config, photo, focal-point, closing: true, self => {
  let locale = self.store.locale
  let thanks = if thanks == auto { locale.thanks } else { thanks }
  let questions = if questions == auto { locale.questions } else { questions }
  cover(self, thanks, if questions != none { text(weight: "bold", questions) },
    photographic: photo != none, event-color: event-color, contact(self.info, affiliations: affiliations))
})

/// List the top-level sections with links to their dividers.
#let outline-slide(title: auto, config: (:), columns: auto, scheme: auto) = touying-slide-wrapper(self => {
  let columns = if columns == auto { self.store.outline-columns } else { columns }
  assert(columns in (1, 2), message: "Expected one or two outline columns.")
  let resolved = utils.merge-dicts(self, config)
  self.store.title = if title == auto { resolved.store.locale.contents } else { title }
  let colors = scheme-colors(resolved.colors, scheme, self.store.outline-scheme)
  self = page-defaults(self, footer(style: colors, strip: true),
    header("strip", title-color: colors.primary), strip(colors))
  let body = context {
    let target = heading.where(level: 1)
    let split = if columns == 2 {
      let sections = query(target).filter(it => it.outlined)
      if sections.len() > 1 { sections.at(calc.ceil(sections.len() / 2)).location() }
    }
    show outline.entry: it => {
      let location = it.element.location()
      let number = counter(heading).at(location).first()
      let prefix = {
        set text(fill: colors.primary)
        text(size: 20pt, weight: "bold", str(number))
        text(size: 8pt, sym.square.filled)
      }
      let inner = text(size: 20pt, weight: "bold", fill: colors.text, it.element.body)
      set block(spacing: 2em)
      if location == split { colbreak() }
      link(location, it.indented(prefix, inner))
    }
    let entries = outline(title: none, target: target)
    align(top, if columns == 1 { block(entries) } else { std.columns(2, gutter: 32pt, entries) })
  }
  touying-slide(self: self, config: config, body)
})

// Touying supplies the heading through self and renders section text separately.
#let new-section-slide(
  config: (:), scheme: auto, variant: auto, photo: none, focal-point: (50%, 50%), _body,
) = touying-slide-wrapper(self => {
  let name = resolve(variant, photo, panels)
  let colors = scheme-colors(utils.merge-dicts(self, config).colors, scheme, self.store.section-scheme, photo: photo)
  let base = if photo == none { footer(style: colors) } else { config-page(margin: (bottom: 0pt)) }
  self = page-defaults(self, base, section-page(colors, name))
  set text(fill: colors.text)
  let number = utils.display-current-heading-number(level: 1, numbering: "1")
  let title = utils.display-current-heading(level: 1, numbered: false)
  let body = if photo != none {
    stack(dir: ttb, spacing: 18pt,
      text(size: 76pt, weight: "bold", fill: colors.primary,
        number + text(size: 28pt, sym.square.filled)),
      text(size: 42pt, weight: "bold", { set par(leading: 0.35em); title }),
    )
  } else {
    grid(
      align: (right + bottom, right + bottom, left + horizon),
      columns: (0.22fr, auto, 0.7fr),
      column-gutter: (1pt, 3em),
      text(weight: "bold", size: 128pt, fill: colors.primary, number),
      text(weight: "bold", size: 48pt, fill: colors.primary, sym.square.filled),
      text(weight: "bold", size: 64pt, { set par(leading: 0.35em); title }),
    )
  }
  touying-slide(self: self, config: config, setting: body => {
    if photo != none { photo-layer(name, photo, focal-point, divider: true) }
    if name == "standard" { center-section(body) } else { align(horizon, body) }
  }, body)
})

/// Scope the divider layout to one real heading so Touying handles links and numbering.
#let section-slide(
  title, config: (:), scheme: auto, variant: auto, photo: none, focal-point: (50%, 50%),
) = touying-set-config(
  config-common(new-section-slide-fn: new-section-slide.with(
    config: config, scheme: scheme, variant: variant, photo: photo, focal-point: focal-point,
  )),
  defer: true,
  heading(level: 1, title),
)
