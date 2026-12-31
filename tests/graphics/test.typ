#import "/src/lib.typ": cea-logo, cea-pattern, cea-blue, cea-white

#set page(width: 240pt, height: auto, margin: 10pt, fill: luma(225))

#stack(dir: ltr, spacing: 10pt,
  cea-logo(),
  cea-logo(variant: "inverted", width: 30pt),
  cea-logo(variant: "monochrome", height: 30pt),
  cea-logo(variant: "monochrome-inverted", width: 15%),
)
#cea-pattern("cubes")
#cea-pattern("lines", color: cea-blue.dark, size: 48pt)
#block(fill: cea-blue.dark, width: 80%, height: 48pt)[
  #cea-pattern("corners", height: 100%, color: cea-white, size: 19pt)
]
