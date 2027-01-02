# Authoring a CEAnema deck

## Find the right entry point

In an existing project, follow the build command and trace imports from the file containing the document-level show rule.
Respect package paths, font paths, project root and version pins.
Avoid editing the installed theme to fix a slide.

For a new deck, check which local CEAnema version is installed.
The examples below match this skill's release.
If the project uses another version, use its starter deck and matching API.
From the parent directory of a new project, initialize an unused directory.

```sh
typst init @local/ceanema:0.3.0 my-talk
cd my-talk
```

Replace the template's sample authors, affiliations, contact details, event, date, headings and filler text.
Omit optional fields that the author has not supplied.
If the package is missing, see the [installation guide](https://dssgabriel.github.io/ceanema/getting-started.html).
Check available families with `typst fonts` before diagnosing layout differences.
The defaults are Poppins, Libertinus Math and Geist Mono.

## Start small

For a short talk, a single file can suffice.
This example uses one content slide and a closing slide.

```typst
#import "@preview/touying:0.8.1": *
#import "@local/ceanema:0.3.0": *

#show: ceanema.with(
  lang: "fr",
  config-info(title: [Diffusion thermique], author: [Alex Martin]),
)

#title-slide()

== Comment évolue la température ?

Dans une barre homogène sans source de chaleur, la température
$T$ dépend de la position $x$ et du temps $t$.

$ (partial T)/(partial t) = alpha (partial^2 T)/(partial x^2) $

Le coefficient $alpha$ représente la diffusivité thermique.

#end-slide()
```

For longer decks, keep a single show rule in the entry point and include section files in speaking order.
Keep reusable plot functions and data separate from presentation content.

## Configure the theme

- Pass Touying dictionaries such as `config-info(...)` as positional arguments to `ceanema.with`.
- Use named arguments for `lang`, `aspect-ratio`, `text-font`, `math-font` and `code-font`.
- English and French labels and dates are built in.
  Write the body in the requested language.
  For other languages, supply the outline title and closing messages explicitly.
- The default is `"16-9"`.
  For another screen use a value such as `"4-3"` or `"16-10"` and inspect the covers again.
- Use `short-title` for a crowded footer and `#short-heading[Compact heading]` on a long slide heading.
- For multiple authors, use `authors` records with `name`, optional `affiliations` and `email`.
  A one-item tuple needs a trailing comma, as in `([Grenoble],)`.
- Confirm whether to highlight a corresponding author.
  The zero-based `corresponding-author-idx` defaults to the first author.
- For equal presenters, set `corresponding-author-idx: none` in `config-info`.
  No name is underlined or added to the footer.
  Use shared `institution` and `contact` fields for the closing slide if supplied.
- Use `extra-logos` in `config-info` for supplied partner artwork on both covers.
  Keep the theme's CEA logo in place.
- Keep `cea-red` as the theme accent and follow the [logo usage rules](https://dssgabriel.github.io/ceanema/graphics.html#cea-logo).
- Only outlines, section dividers and quotations accept a [colour scheme](https://dssgabriel.github.io/ceanema/configuration.html#colour-schemes).
  Use `"white"` by default, or `"red"`, `"black"` or `"blue"` when requested.
  Set `scheme` in `outlines`, `sections` or `quotes` for the whole deck or on the corresponding constructor for one slide.
  Omit `scheme` on photographic slides.

For a [photographic slide](https://dssgabriel.github.io/ceanema/slides.html#slide-variants), pass the original image as `photo` to the constructor so it reserves space for the text.
Use `#section-slide(photo: pic)[Title]` in place of `= Title` for one illustrated divider.
Content slides and dividers default to `"right-panel"` and also accept `"left-panel"`.
Content slides additionally support `"top-banner"`, `"bottom-banner"` and `"full-bleed"`.
Use `decoration: none` on a content slide to remove the header cubes or `columns: 2` on a long outline.
Set `slides: (decoration: none)` or `outlines: (columns: 2)` on `ceanema.with` for deck-wide defaults.
Check contrast over photographs and adjust `event-color` for footer text or `title-color` for a banner title if needed.

For a [masked photograph](https://dssgabriel.github.io/ceanema/graphics.html#photographic-masks), pass the original image to `cea-photo`.
Leave both dimensions automatic to fit the available space, or set one to keep the layout’s proportions.
Check the rendered crop and adjust `focal-point` to keep the subject visible.
For meaningful photographs, supply `alt` on the image describing the visible subject after cropping.
Ask the author which detail matters if the photograph has several possible subjects.

## Choose the slide structure

| Intent | CEAnema idiom |
| --- | --- |
| List sections | Place `#outline-slide()` where the audience needs the roadmap. |
| Introduce a section | `= Heading` creates a numbered divider. Text immediately below starts a separate slide. |
| Present a point | `== Heading` opens a content slide with that header. |
| Add a subtitle | `=== Heading` sets a bold, unnumbered subtitle on the current slide. |
| Put evidence beside an explanation | Use an explicit `#slide` with a `composer` and one body per column. |
| Quote a source | Use `#quote-slide(attribution: [Source])[...]` with the supplied wording and attribution. |
| Reveal a step | Put `#pause` between blocks that belong to one logical slide. |
| Close the talk | `#end-slide()` displays the contact block. Use `thanks: none` or `questions: none` to omit a message. |
| Keep backup slides out of the main total | Place `#show: appendix` immediately before the backup slides. |

For a two-column slide, place this block after the theme setup.

```typst
#slide(
  title: [Raffinement du maillage],
  composer: (2fr, 1fr),
)[
  À longueur constante, diviser le pas par deux double le nombre
  d’intervalles.
][
  $ h arrow.r h / 2 $
]
```

Consult the [API reference](https://dssgabriel.github.io/ceanema/reference.html) for additional options.
In an installed skill, look under `references/api/` for the matching manual and `examples/` for runnable Typst files, relative to `SKILL.md`.
In a CEAnema source checkout, the corresponding directories are `docs/src/` and `docs/examples/`.
