// The logo: a title slide in small. The parchment page, the quarter-disc in a wash of
// the accent with the arcs of the palette about it, the rule in the palette's four
// colours, and the name in the theme's type.
//
//   make logo        logo.svg, logo.pdf and logo.png, from the top of the repository
//
// The page is the logo and nothing else: the corners outside the card are clear.

#import "../lib.typ": amber, coral, indigo, sage, schemes, wash

#let (ground, ink, track) = (schemes.parchment.ground, schemes.parchment.ink, schemes.parchment.track)
#let (width, height) = (12cm, 5cm)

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
  radius: 0.55cm,
  clip: true,
  fill: ground,
  stroke: 0.6pt + track,
  {
    ring(2.9cm, fill: wash(indigo, strength: 17%))
    for (i, color) in (amber, coral, sage).enumerate() {
      ring(3.35cm + i * 0.42cm, stroke: 1.6pt + color)
    }
    place(bottom + left, dx: 0.95cm, dy: -0.95cm, stack(
      spacing: 0.32cm,
      stack(dir: ltr, spacing: 0.07cm, ..(indigo, amber, coral, sage).map(color => rect(
        width: 0.62cm,
        height: 0.1cm,
        fill: color,
      ))),
      text(size: 58pt, weight: "bold", tracking: 0.01em, bottom-edge: "baseline", top-edge: "ascender")[mules],
    ))
  },
)
