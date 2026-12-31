#import "@local/ceanema:0.3.0": cea-photo

#set page(width: 360pt, height: auto, margin: 8pt)

// Replace this landscape with a photograph for your own deck.
#let scene = image(bytes(```
<svg xmlns="http://www.w3.org/2000/svg" width="600" height="360">
  <rect width="600" height="360" fill="#95cdec"/>
  <circle cx="390" cy="144" r="52" fill="#fff2b0"/>
  <path d="M0 240L160 65L410 310L600 120V360H0Z" fill="#4879aa"/>
  <path d="M0 300L150 200L240 250L480 142L600 215V360H0Z" fill="#24456d"/>
</svg>
```.text), alt: "The sun above two mountain ridges.")

#align(right, cea-photo(scene, variant: "right", width: 60%, height: 190pt, focal-point: (65%, 40%)))
