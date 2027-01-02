#import "@preview/touying:0.8.1": *
#import "@local/ceanema:0.3.0": *

// https://dssgabriel.github.io/ceanema/
#show: ceanema.with(
  // lang: "fr",
  config-info(
    title: [Heat diffusion in a metal rod],
    subtitle: [A numerical approach],
    short-title: [Heat diffusion],
    authors: ((
      name: "Alex Martin",
      affiliations: ("CEA",),
      email: "alex.martin@example.org",
    ),),
    conference: [Scientific workshop],
    date: datetime(year: 2027, month: 1, day: 4),
  ),
)

#title-slide()
#outline-slide()

// Use = for sections, == for slides and === for subtitles.
= Modelling heat diffusion

== How does heat propagate?

We switch off the heater when the centre of a 1 m rod is 100 °C above ambient.

- Both ends stay at room temperature.
- The sides are insulated, so heat flows along the rod.
- The metal has uniform thermal properties.

How long does it take for the temperature difference at the midpoint to *halve*?

== The heat equation

=== Temperature above ambient

Let $T(x, t)$ measure how much warmer the rod is than the room, in °C.
The initial profile peaks halfway along the rod of length $L$.

$ T(x, 0) = 100 sin((pi x) / L) $

=== Evolution over time

We use a thermal diffusivity of $alpha = 10^(-4) thin "m"^2"/s"$ in the heat equation.

$ (partial T)/(partial t) = alpha (partial^2 T)/(partial x^2) $

== Python implementation

Each step updates the interior of a NumPy array and leaves both ends fixed.

```python
def step(T, alpha, dt, dx):
    r = alpha * dt / dx**2
    new = T.copy()
    new[1:-1] += r * (T[:-2] - 2*T[1:-1] + T[2:])
    return new
```

With a grid spacing of 2 cm and a time step of 1 s, $r = 0.25$.
The stability limit is $r = 0.5$.

= Numerical results

// Each content block supplies one column.
#slide(title: [How fast does the rod cool?], composer: (1fr, 1fr))[
  === Midpoint temperature

  #table(
    columns: 2, align: (left, right),
    stroke: (x: none, y: 0.5pt + luma(190)), inset: 9pt,
    table.header([*Time*], [*Above ambient*]),
    [0 min], [100.0 °C],
    [5 min], [74.4 °C],
    [10 min], [55.3 °C],
    [15 min], [41.1 °C],
  )
][
  === Cooling time

  The table puts the halfway mark between 10 and 15 minutes.

  Checking every second, we first see a difference below 50 °C after *11 minutes and 43 seconds*.
]

#end-slide()
