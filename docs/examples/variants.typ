#import "@preview/touying:0.8.1": *
#import "@local/ceanema:0.3.0": *
#import "photo.typ": scene

#show: ceanema.with(
  config-info(title: [Light in the mountains], author: [Lou Petit], date: none),
  outlines: (columns: 2),
)

#title-slide(photo: scene)
#outline-slide()

#section-slide(photo: scene)[Sunrise]

#slide(title: [First light], variant: "left-panel", photo: scene, focal-point: (65%, 40%))[
  The eastern ridge catches the first rays of sunlight.
]

= Sunset

#slide(title: [Last light], variant: "bottom-banner", photo: scene)[
  The valley floor falls into shadow before the peaks.
]

#quote-slide(attribution: [Field notes])[
  The valley was dark while the summit was still in sunlight.
]

#end-slide(photo: scene)
