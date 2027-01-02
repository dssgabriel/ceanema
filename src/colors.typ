#let cea-red      = rgb("#E50019")
#let cea-black    = rgb("#000000")
#let cea-white    = rgb("#FFFFFF")
#let cea-blue     = (
  "dark":  rgb("#3E4A83"),
  "light": rgb("#7E9CBB"),
)
#let cea-yellow   = rgb("#FFCD31")
#let cea-gray     = rgb("#1E1E1E")
#let cea-macaron  = rgb("#DA837B")
#let cea-archipel = rgb("#00939D")
#let cea-opera    = rgb("#BD987A")
#let cea-glycine  = rgb("#A72587")

#let color-palette = (
  red:   cea-red,
  black: cea-black,
  white: cea-white,

  // Secondary colors
  dblue:  cea-blue.dark,
  lblue:  cea-blue.light,
  yellow: cea-yellow,
  gray:   cea-gray,

  // Tertiary colors
  macaron:  cea-macaron,
  archipel: cea-archipel,
  opera:    cea-opera,
  glycine:  cea-glycine,

  // Shortcuts
  text: cea-gray,
  primary: cea-red,
  complementary-dark: cea-blue.dark,
  complementary-light: cea-blue.light,
  secondary: cea-yellow,
)

// Named schemes apply to a single slide. Keep Touying colour overrides on white.
#let schemes = (
  white: (logo: "standard"),
  red: (background: cea-red, text: cea-white, primary: cea-white, marks: cea-black, logo: "inverted"),
  black: (background: cea-black, text: cea-white, primary: cea-red, counter: cea-white, logo: "standard"),
  blue: (background: cea-blue.dark, text: cea-white, primary: cea-white, logo: "inverted"),
)

#let check-scheme(name) = {
  assert(type(name) == str and name in schemes, message: "Expected a scheme from " + repr(schemes.keys()))
  name
}

#let scheme-colors(colors, local, default, photo: none) = {
  let name = if photo != none {
    assert(local in (auto, "white"), message: "Photographic slides require the white scheme.")
    "white"
  } else if local == auto { default } else { check-scheme(local) }
  (background: colors.white, text: colors.text, primary: colors.primary) + schemes.at(name)
}
