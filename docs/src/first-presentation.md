# A first presentation

The [starter template](getting-started.md#start-with-the-template) presents a numerical simulation of a cooling metal rod.
If the centre starts 100 °C above room temperature, how long will it take to reach 50 °C above room temperature?

Open `my-talk/main.typ` with `typst watch` running.
The excerpts below follow the file from top to bottom, so you can edit each slide and see the result as you save.

## Set the title and author

Replace the sample details in `config-info` and keep `short-title` brief enough to fit in the footer.
Replace 4 January 2027 with your event date or use `datetime.today()` for the compilation date.
Uncomment `lang: "fr",` to switch the built-in labels to French.

```typst
{{#include ../../template/main.typ:1:21}}
```

![Title slide with the talk title, author, affiliation and event](generated/starter-1.svg)

## Build the outline

`#outline-slide()` collects the section headings that follow.
In the PDF, click either entry to jump to that section.

```typst
{{#include ../../template/main.typ:22:22}}
```

![Contents with links to Modelling heat diffusion and Numerical results](generated/starter-2.svg)

## Start a section

Use a single equals sign to create a numbered divider.
Rename this section and watch its entry change in the outline.

```typst
{{#include ../../template/main.typ:24:25}}
```

![Section 1, Modelling heat diffusion](generated/starter-3.svg)

## Ask a question

Start a content slide with `==`.
Here, a short list sets out the assumptions and `*halve*` puts the quantity of interest in bold.

```typst
{{#include ../../template/main.typ:27:35}}
```

![The initial temperature, three assumptions and the question about cooling time](generated/starter-4.svg)

## Introduce the model

Use `===` to add subtitles within a slide.
Write `$T(x, t)$` for inline math and leave a space inside each dollar sign to display an equation on its own line.

```typst
{{#include ../../template/main.typ:37:50}}
```

![The initial temperature profile and the heat equation under separate subtitles](generated/starter-5.svg)

## Show the implementation

Label a fenced code block with `python` to enable syntax highlighting.
Typst displays the code without running it, so you can compile the presentation without Python or NumPy.

````typst
{{#include ../../template/main.typ:52:65}}
````

![Python function that advances the temperature by one time step](generated/starter-6.svg)

## Move on to the results

The next `=` heading starts the second section.
CEAnema numbers it automatically.

```typst
{{#include ../../template/main.typ:67:67}}
```

![Section 2, Numerical results](generated/starter-7.svg)

## Put the table beside the answer

For two equal columns, use `#slide` with `composer: (1fr, 1fr)`.
The first pair of square brackets holds a Typst table and the second holds the interpretation.
Try `(2fr, 3fr)` to give the explanation more space.

```typst
{{#include ../../template/main.typ:69:88}}
```

![Midpoint temperatures at five-minute intervals and a cooling time of 11 minutes and 43 seconds](generated/starter-8.svg)

## Close with contact details

`#end-slide()` takes the affiliation, name and email address from the [author metadata](metadata.md).
Check these details before sharing your PDF.

```typst
{{#include ../../template/main.typ:90:90}}
```

![Closing slide with a prompt for questions and the author’s contact details](generated/starter-9.svg)
