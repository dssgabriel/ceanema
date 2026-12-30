#import "@local/ceanema:0.3.0": cea-logo

#set page(width: auto, height: auto, margin: 12pt, fill: luma(225))

#stack(dir: ltr, spacing: 12pt,
  cea-logo(),
  cea-logo(variant: "inverted"),
  cea-logo(variant: "monochrome"),
  cea-logo(variant: "monochrome-inverted"),
)
