#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: ceanema.with(
  aspect-ratio: "16-10",
  config-info(title: [Wide screens], author: [Alex Martin]),
)

#title-slide()

== A title too long for the available space in the slide header #short-heading[Compact heading]

#layout(size => {
  assert(calc.abs(page.width / page.height - 1.6) < 0.001)
  assert(calc.abs(size.width - (page.width - 90pt)) < 0.01pt)
  assert(calc.abs(size.height - (page.height - 150pt)) < 0.01pt)
  assert(text.size == 16pt)
  [A 16:10 presentation.]
})
