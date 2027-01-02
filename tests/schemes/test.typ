#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *
#import "/docs/examples/photo.typ": scene

#show: ceanema.with(
  config-info(title: [Light and shadow], author: [Lou Petit], date: none),
  outlines: (scheme: "blue", columns: 2),
  sections: (scheme: "red"),
  quotes: (scheme: "black"),
)

#title-slide()
#outline-slide()
#outline-slide(scheme: "black", columns: 1)
#outline-slide(scheme: "red")

= First light

#quote-slide(attribution: [Field notes])[The eastern ridge is already in sunlight.]

#section-slide(scheme: "blue")[Observations]
#quote-slide(scheme: "red")[The colour changes with the angle of the sun.]

#section-slide(scheme: "black")[Shadows]
#quote-slide(scheme: "blue")[The valley is still dark.]

// Photographs ignore inherited schemes.
#section-slide(photo: scene)[At the summit]
#quote-slide(photo: scene)[The sun clears the ridge.]

// Explicit white overrides the deck defaults and stays local.
#section-slide(scheme: "white")[Exposure]
#quote-slide(scheme: "white")[The light is fading.]

= Twilight

== Final reading
Content slides keep the standard white background.

#end-slide()
