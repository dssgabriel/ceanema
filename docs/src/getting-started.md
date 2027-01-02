# Getting started

**CEAnema** is an unofficial [Touying][touying] theme for presentations in the visual style of the [CEA][cea].
CEA does not endorse this package.

![Title slide for Heat diffusion in a metal rod](generated/starter-1.svg)

## Install from source

This manual follows the `main` branch.
You will need the following software.

- [Typst][typst] v0.15 or later
- [Just][just] v1.46 or later
- [Git][git] to clone the repository

Run the following commands in your terminal.

```console
git clone https://github.com/dssgabriel/ceanema.git
cd ceanema
just install
```

The installer uses the default Typst package directory for your user account.

- `$XDG_DATA_HOME/typst/packages` (usually `~/.local/share/typst/packages`) on Linux
- `~/Library/Application Support/typst/packages` on macOS
- `%APPDATA%\typst\packages` on Windows

Set `TYPST_PACKAGE_PATH` to choose a different package root.

### Install the fonts

The theme bundles its three default fonts under the SIL Open Font License (OFL).
If any are missing, pass a comma-separated list to `just install --fonts` (or `-f`).
Installing fonts requires `unzip` on Linux and macOS.

```console
just install --fonts=text,math,code
just install -f text
just install -f code,math
```

| Values | Typeface        | Used for                         |
| ------ | --------------- | -------------------------------- |
| `text` | Poppins         | Headings, body text and captions |
| `math` | Libertinus Math | Equations and math mode          |
| `code` | Geist Mono      | Inline code and code blocks      |

> [!NOTE]
> Only Poppins is an official CEA typeface.
> The theme’s author chose Libertinus Math and Geist Mono.
> Feel free to replace them with your preferred fonts.

If a font looks wrong, run `typst fonts` and check for the typeface names.
You may also extract the archives in `fonts/` and install the fonts manually.

## Start with the template

```console
typst init @local/ceanema:0.3.0 my-talk
typst watch my-talk/main.typ
```

Open `my-talk/main.typ` and follow [A first presentation](first-presentation.md) to adapt the starter template to your own talk.

> [!NOTE]
> Typst downloads Touying 0.8.1 on the first build unless it is cached.

## Start with a blank file

Save the following as `talk.typ` and run `typst compile talk.typ`.

```typst
{{#include ../examples/quickstart.typ}}
```

Replace the title and author details in `config-info`.
Add your slides between `#title-slide()` and `#end-slide()`.

See the rest of the documentation for more configuration options.

[touying]: https://typst.app/universe/package/touying/
[cea]: https://www.cea.fr/
[typst]: https://typst.app/
[just]: https://just.systems/
[git]: https://git-scm.com/
