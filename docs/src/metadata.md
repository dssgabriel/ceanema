# Authors and metadata

For a single author, use Touying’s `config-info` fields.

| Field | Where it appears |
| --- | --- |
| `title`, `subtitle` | Title slide |
| `short-title` | Footer, which uses the full title by default |
| `author` | Title slide, footer and closing slide |
| `institution` | Affiliation on the title and closing slides |
| `contact` | Closing slide, for example a link or an email address |
| `conference`, `date` | Covers and footer, separated by a dash when both are present |
| `logo` | Beside the CEA logo on both covers |

All fields are optional.
A plain `#show: ceanema.with()` is enough for a deck of content slides.

## Multiple authors

Use `authors` for individual affiliations and email addresses.
Each record needs a `name`.
The comma in a one-element tuple such as `([Grenoble],)` matters.

```typst
{{#include ../examples/authors.typ}}
```

![Title slide showing shared affiliation numbers and Lou Petit underlined](generated/authors-1.svg)

The theme numbers institutions in order of first appearance.
Both authors share the same number for Grenoble.
A nonempty `authors` list takes precedence over `author`.
An author without an `affiliations` field inherits `institution` if set.

## Corresponding author

`corresponding-author-idx` counts from zero.
The default, `auto`, selects the first author.
In this example, `1` selects Lou Petit.
The theme underlines Lou’s name, uses it in the footer and shows Lou’s first affiliation and email on the closing slide.
If the record has no email, the slide uses `contact`.

![Closing slide with Lou Petit’s affiliation and email](generated/authors-2.svg)

Pass `affiliations: false` to either cover independently to hide the affiliations there.
This keeps the corresponding author underlined on the title slide.

### Presenting together

Set `corresponding-author-idx: none` in `config-info` to give all presenters equal billing.
The title slide lists everyone with their affiliations and underlines no one.
The footer keeps the presentation title without adding an author’s name.

```typst
#show: ceanema.with(config-info(
  title: [Joint presentation],
  authors: (
    (name: [Alex Martin], affiliations: ([Saclay],)),
    (name: [Lou Petit], affiliations: ([Grenoble],)),
  ),
  corresponding-author-idx: none,
  institution: [Joint research group],
  contact: link("mailto:team@example.org"),
))
```

The closing slide uses the shared `institution` and `contact` fields, if supplied.
Omit both to leave the contact block empty, even when individual authors have email addresses.

## Partner logos

Pass an image or a row of images as `extra-logos` in `config-info`.
For example, `extra-logos: image("partner.svg", height: 15%)` places a partner’s logo beside the CEA logo, centered vertically.
When set, `extra-logos` takes precedence over `logo`.
