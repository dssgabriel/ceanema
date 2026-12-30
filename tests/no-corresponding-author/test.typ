#import "@preview/touying:0.8.1": *
#import "/src/lib.typ": *

#show: ceanema.with(config-info(
  title: [Joint presentation],
  authors: (
    (name: [Alex Martin], affiliations: ([Saclay],), email: "alex@example.org"),
    (name: [Lou Petit], affiliations: ([Grenoble],), email: "lou@example.org"),
  ),
  corresponding-author-idx: none,
  institution: [Joint research group],
  contact: link("mailto:team@example.org"),
))

#title-slide()

== Results

Alex and Lou present together.

#end-slide()
