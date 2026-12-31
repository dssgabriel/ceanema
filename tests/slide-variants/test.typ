#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *
#import "/docs/examples/photo.typ": scene

#show: ceanema.with(
  config-info(
    title: [Transmission and absorption measurements across the visible spectrum],
    subtitle: [Experimental setup],
    author: [Lou Petit],
    short-title: [Visible light],
    date: none,
  ),
  slides: (decoration: none),
  outlines: (columns: 2),
)

#title-slide(photo: scene, config: config-info(conference: [Optics workshop]))
#outline-slide()

#section-slide(photo: scene)[First light]

#slide(
  title: [A long heading beside a photograph],
  variant: "right-panel", photo: scene, focal-point: (65%, 40%),
  config: config-info(conference: [Optics workshop]),
)[
  A panel on the right.
  #pause
  The same panel after a reveal.
]

#section-slide(variant: "left-panel", photo: scene)[Shadows]

#slide(title: [Low light], variant: "left-panel", photo: scene, event-color: cea-yellow)[A panel on the left.]

= Reflections

#slide(title: [Above], variant: "top-banner", photo: scene)[The title is over the photograph.]
#slide(title: [Below], variant: "bottom-banner", photo: scene)[The banner sits above the footer.]

= Sunset

== Final observation
The defaults still apply after local overrides.

#slide(variant: "full-bleed", photo: scene)

#quote-slide(attribution: [Lab notebook], photo: scene)[The lower ridge is already in shadow.]

#quote-slide(background: cea-blue.dark, color: white)[The light changes first at the summit.]

#quote-slide(attribution: [Field notes])[The last peak is still lit.]

#slide(title: [Local override], decoration: "header")[The cubes return for this slide.]
#outline-slide(columns: 1)
#end-slide(photo: scene)
