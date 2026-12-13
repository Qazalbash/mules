// The logo: a title slide in small. The parchment page, the quarter-disc in a wash of
// the accent with the arcs of the palette about it, the rule in the palette's four
// colours, and the name in the theme's type. The icon is the same on a square, with
// the name's first letter.
//
//   make logo        logo.{svg,pdf,png} and icon.{svg,pdf,png}, from the top of the
//                    repository; `--input icon=true` makes the icon
//
// The page is the logo and nothing else: the corners outside the card are clear.

#import "../lib.typ": amber, coral, indigo, sage, schemes, wash

#let (ground, ink, track) = (schemes.parchment.ground, schemes.parchment.ink, schemes.parchment.track)
#let icon = sys.inputs.at("icon", default: "false") == "true"

// The card's measures, the icon's and the logo's: its size, the radius of its corners,
// the radius of the disc and the first arc and the step between arcs, the margin of
// the name, the length of a piece of the rule, the size of the type, and the name.
#let (width, height, corner, disc, first, step, inset, piece, size, name) = if icon {
  (5cm, 5cm, 1.1cm, 1.7cm, 2.05cm, 0.36cm, 0.75cm, 0.42cm, 82pt, [m])
} else {
  (12cm, 5cm, 0.55cm, 2.9cm, 3.35cm, 0.42cm, 0.95cm, 0.62cm, 58pt, [mules])
}

#set page(width: width, height: height, margin: 0pt, fill: none)
#set text(font: "New Computer Modern", fill: ink)

// A circle about the corner at the top right.
#let ring(radius, ..style) = place(top + right, dx: radius, dy: -radius, circle(
  radius: radius,
  ..style,
))

#block(
  width: width,
  height: height,
  radius: corner,
  clip: true,
  fill: ground,
  stroke: 0.6pt + track,
  {
    ring(disc, fill: wash(indigo, strength: 17%))
    for (i, color) in (amber, coral, sage).enumerate() {
      ring(first + i * step, stroke: 1.6pt + color)
    }
    place(bottom + left, dx: inset, dy: -inset, stack(
      spacing: 0.32cm,
      stack(dir: ltr, spacing: 0.07cm, ..(indigo, amber, coral, sage).map(color => rect(
        width: piece,
        height: 0.1cm,
        fill: color,
      ))),
      text(
        size: size,
        weight: "bold",
        tracking: 0.01em,
        bottom-edge: "baseline",
        top-edge: if icon { "x-height" } else { "ascender" },
        name,
      ),
    ))
  },
)
