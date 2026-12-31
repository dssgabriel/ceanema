#import "@local/ceanema:0.3.0": cea-pattern, cea-blue, cea-white

#set page(width: 14cm, height: auto, margin: 12pt)

#cea-pattern("cubes")
#cea-pattern("lines", color: cea-blue.dark, size: 52pt)
#block(fill: cea-blue.dark, width: 100%)[
  #cea-pattern("corners", color: cea-white, size: 20pt)
]
