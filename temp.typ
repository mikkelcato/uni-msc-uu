#import "@preview/equate:0.3.2": equate

// physics
#import "@preview/physica:0.9.8": *
#import "@preview/fletcher:0.5.8" as fletcher: cetz, diagram, edge, node
#import "@preview/inknertia:0.1.0": feynman

// theorem-styling
#let thm-counter = counter("theorem")

// environment renderer
#let thm-env(
  title,
  args,
  boxed: true,
  numbered: true,
  ending: none,
) = {
  let positional = args.pos()
  let name = if positional.len() > 1 {
    positional.at(0)
  } else {
    none
  }
  let body = positional.last()

  block(
    width: 100%,
    breakable: true,
    inset: if boxed { (x: 10pt, y: 10pt) } else { 0pt },
    stroke: if boxed { .8pt + black } else { none },
  )[
    #if numbered {
      thm-counter.step()
      context {
        let chapter = counter(heading.where(level: 1)).get().first() - 1
        let current = thm-counter.get().first()
        let n = numbering("1.1", chapter, current)

        if name == none {
          text(weight: "semibold")[#title #n.]
        } else {
          [#text(weight: "semibold")[#title #n] (#emph[#name]).]
        }
      }
    } else {
      text(weight: "semibold")[#title.]
    }
    #h(0.1em)
    #body

    #if ending != none {
      align(right)[#ending]
    }
  ]
}

// with boxes
#let theorem(..args) = thm-env("Theorem", args)
#let proposition(..args) = thm-env("Proposition", args)
#let definition(..args) = thm-env("Definition", args)
#let corollary(..args) = thm-env("Corollary", args)
#let lemma(..args) = thm-env("Lemma", args)
#let exercise(..args) = thm-env("Exercise", args)

// without boxes
#let remark(..args) = thm-env(
  "Remark",
  args,
  boxed: false,
  ending: $suit.spade.stroked$,
)

#let example(..args) = thm-env(
  "Example",
  args,
  boxed: false,
  ending: $suit.diamond.stroked$,
)

#let solut(..args) = thm-env(
  "Solution",
  args,
  boxed: false,
  numbered: false,
  ending: $suit.club.filled$,
)

#let proof(..args) = thm-env(
  "Proof",
  args,
  boxed: false,
  numbered: false,
  ending: $square$,
)

/*
template for main (with title page)
*/

#let note(
  title: none,
  name: [],
  prof: [],
  body,
) = {
  // page
  set page(
    fill: white,
    paper: "a4",
    margin: (
      x: 30mm,
      y: 27mm,
    ),
  )

  // general text
  set text(
    size: 12pt,
    fill: black,
    font: "Libertinus Serif", // LaTeX font
  )

  v(150pt)
  // title
  set align(center)
  text(size: 24pt, fill: black, title)

  v(10pt)

  par(justify: false)[
    #text(size: 12pt, [Notes taken by #name])
  ]

  v(50pt)
  // abstract
  par(justify: false)[
    #text(
      size: 10pt,
      [All errors are mine.],
    )
  ]

  pagebreak()

  set page(numbering: "1")

  // par
  set par(
    first-line-indent: 1.3em,
    leading: 1.3em,
    justify: true,
  )

  // headings
  set heading(
    numbering: "1.",
  )
  show heading: set block(below: 1.2em)

  show heading: set text(weight: "semibold")
  show heading.where(level: 1): set text(18pt, black)
  show heading.where(level: 2): set text(16pt, black)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    thm-counter.update(0)
    it
  }

  set heading(
    numbering: (..x) => {
      let nums = x.pos()
      nums.at(0) = nums.at(0) - 1
      numbering("1.", ..nums)
    },
  )

  // outline
  show outline.entry.where(
    level: 1,
  ): set block(above: 1.5em)
  show outline.entry.where(
    level: 2,
  ): set block(above: 1.25em)
  outline(depth: 2)

  // figures
  set scale(reflow: true)
  show figure.caption: set text(size: 11pt, style: "italic")
  //show figure: set block(spacing: 1.3em)
  show ref.where(form: "normal"): set ref(supplement: it => {
    if it.func() == figure {
      "Figure"
    }
  })

  // enum
  set enum(
    indent: 1.3em,
    body-indent: 0.75em,
    numbering: "(i)",
  )

  show enum: set block(breakable: true)
  show list: set block(breakable: true)

  // equations
  show math.equation: set text(font: "New Computer Modern Math")

  set math.equation(
    numbering: (..nums) => {
      let chapter = counter(heading.where(level: 1)).get().first() - 1
      numbering("(1.1)", chapter, nums.pos().first())
    },
  )

  show: equate.with(
    breakable: true,
    sub-numbering: false,
    number-mode: "label",
  )

  pagebreak()
  set align(left)

  body
}

/*
template for lecture notes
*/

#let lect-note(
  title: none,
  name: [],
  prof: [],
  body,
) = {
  // page
  set page(
    fill: white,
    paper: "a4",
    margin: (
      x: 30mm,
      y: 27mm,
    ),
  )

  // general text
  set text(
    size: 12pt,
    fill: black,
    font: "Libertinus Serif", // LaTeX font
  )

  v(150pt)
  // title
  set align(center)
  text(size: 28pt, fill: black, title, weight: "semibold")

  v(20pt)

  par(justify: false)[
    #text(size: 14pt, [Based on lectures by #prof])
  ]

  par(justify: false)[
    #text(size: 10pt, [Notes by #name])
  ]

  v(10pt)
  par(justify: false)[#text(
    size: 14pt,
    [#datetime.today().display("[month repr:long] [year]")],
  )]

  v(50pt)
  // abstract
  par(justify: false)[
    #text(
      size: 10pt,
      [These notes are not endorsed by the lecturers. All errors are mine.],
    )
  ]

  pagebreak()

  set page(numbering: "1")

  // par
  set par(
    first-line-indent: 1.3em,
    leading: 1.3em,
    justify: true,
  )

  // headings
  set heading(
    numbering: "1.",
  )
  show heading: set block(below: 1.2em)

  show heading: set text(weight: "semibold")
  show heading.where(level: 1): set text(24pt, black)
  show heading.where(level: 2): set text(16pt, black)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    thm-counter.update(0)
    it
  }

  set heading(
    numbering: (..x) => {
      let nums = x.pos()
      nums.at(0) = nums.at(0) - 1
      numbering("1.", ..nums)
    },
  )

  // outline
  show outline.entry.where(
    level: 1,
  ): set block(above: 1.5em)
  show outline.entry.where(
    level: 2,
  ): set block(above: 1.25em)
  outline(depth: 2)
  show outline: set text(weight: "semibold")

  // figures
  set scale(reflow: true)
  show figure.caption: set text(size: 11pt, style: "italic")
  //show figure: set block(spacing: 1.3em)
  show ref.where(form: "normal"): set ref(supplement: it => {
    if it.func() == figure {
      "Figure"
    }
  })

  // enum
  set enum(
    indent: 1.3em,
    body-indent: 0.75em,
    numbering: "(i)",
  )

  show enum: set block(breakable: true)
  show list: set block(breakable: true)

  // equations
  show math.equation: set text(font: "New Computer Modern Math")

  set math.equation(
    numbering: (..nums) => {
      let chapter = counter(heading.where(level: 1)).get().first() - 1
      numbering("(1.1)", chapter, nums.pos().first())
    },
  )

  show: equate.with(
    breakable: true,
    sub-numbering: false,
    number-mode: "label",
  )

  pagebreak()
  set align(left)

  body
}

/*
template for solutions
*/

#let solution(
  title: none,
  name: [],
  body,
) = {
  // page
  set page(
    fill: white,
    paper: "a4",
    margin: (
      x: 30mm,
      y: 27mm,
    ),
  )

  // general text
  set text(
    size: 12pt,
    fill: black,
    font: "Libertinus Serif", // LaTeX font
  )

  v(150pt)
  // title
  set align(center)
  text(size: 24pt, fill: black, title)

  v(20pt)

  par(justify: false)[
    #text(size: 14pt, [by #name])
  ]

  v(10pt)
  par(justify: false)[#text(size: 14pt, [#(
      datetime.today().display("[month repr:long] [year]")
    )])
  ]

  pagebreak()

  set page(numbering: "1")

  // par
  set par(
    first-line-indent: 1.3em,
    leading: 1.3em,
    justify: true,
  )

  // headings
  set heading(
    numbering: "1.",
  )
  show heading: set block(below: 1.2em)

  show heading: set text(weight: "semibold")
  show heading.where(level: 1): set text(24pt, black)
  show heading.where(level: 2): set text(16pt, black)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    thm-counter.update(0)
    it
  }
  set heading(
    numbering: (..x) => {
      let nums = x.pos()
      nums.at(0) = nums.at(0)
      numbering("1.", ..nums)
    },
  )

  // outline
  show outline.entry.where(
    level: 1,
  ): set block(above: 1.5em)
  show outline.entry.where(
    level: 2,
  ): set block(above: 1.25em)
  outline(depth: 2)

  show outline: set text(weight: "semibold")

  // figures
  set scale(reflow: true)
  show figure.caption: set text(size: 11pt, style: "italic")
  //show figure: set block(spacing: 1.3em)
  show ref.where(form: "normal"): set ref(supplement: it => {
    if it.func() == figure {
      "Figure"
    }
  })

  // enum
  set enum(
    indent: 1.3em,
    body-indent: 0.75em,
    numbering: "(i)",
  )

  show enum: set block(breakable: true)
  show list: set block(breakable: true)

  // equations
  show math.equation: set text(font: "New Computer Modern Math")

  set math.equation(
    numbering: (..nums) => {
      let chapter = counter(heading.where(level: 1)).get().first() - 1
      numbering("(1.1)", chapter, nums.pos().first())
    },
  )

  show: equate.with(
    breakable: true,
    sub-numbering: false,
    number-mode: "label",
  )

  pagebreak()
  set align(left)

  body
}


/*
template for chapters (no title page, no outline, etc.)
*/

#let chpt-note(body) = {
  // page
  set page(
    fill: white,
    paper: "a4",
    margin: (
      x: 30mm,
      y: 27mm,
    ),
    numbering: "1",
  )

  // text and par
  set text(
    size: 12pt,
    fill: black,
    font: "Libertinus Serif", // LaTeX font
  )

  set par(
    first-line-indent: 1.3em,
    leading: 1.3em,
    justify: true,
  )

  // headings
  set heading(
    numbering: (..x) => {
      let nums = x.pos()
      nums.at(0) = nums.at(0) - 1
      numbering("1.", ..nums)
    },
  )

  show heading: set block(below: 1.2em)
  show heading: set text(weight: "semibold")
  // show heading.where(level: 1): set text(18pt, black)
  show heading.where(level: 2): set text(16pt, black)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => context {
    v(1em)
    align(left)[
      #text(
        size: 20pt,
        "Chapter "
          + numbering(
            "1",
            counter(heading.where(level: 1)).get().first() - 1,
          ),
      ) #linebreak() #text(size: 28pt, weight: "semibold", it.body)
    ]
    v(.5em)
  }

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    thm-counter.update(0)
    it
  }

  // figures
  set scale(reflow: true)
  show figure.caption: set text(size: 11pt, style: "italic")
  //show figure: set block(spacing: 1.3em)
  show ref.where(form: "normal"): set ref(supplement: it => {
    if it.func() == figure {
      "Figure"
    }
  })

  // enums
  set enum(
    indent: 1.3em,
    body-indent: 0.75em,
    numbering: "(i)",
  )

  show enum: set block(breakable: true)
  show list: set block(breakable: true)

  // equations
  show math.equation: set text(font: "New Computer Modern Math")
  set math.equation(
    numbering: (..nums) => {
      let chapter = counter(heading.where(level: 1)).get().first() - 1
      numbering("(1.1)", chapter, nums.pos().first())
    },
  )
  show: equate.with(
    breakable: true,
    sub-numbering: false,
    number-mode: "label",
  )

  set align(left)

  body
}

#let small-note(body) = {
  // page
  set page(
    fill: white,
    paper: "a4",
    margin: (
      x: 30mm,
      y: 27mm,
    ),
    numbering: "1",
  )

  // text and par
  set text(
    size: 12pt,
    fill: black,
    font: "Libertinus Serif", // LaTeX font
  )

  set par(
    first-line-indent: 1.3em,
    leading: 1.3em,
    justify: true,
  )

  // headings
  show heading: set block(below: 1.2em)

  show heading: set text(weight: "semibold")
  show heading.where(level: 1): set text(18pt, black)
  show heading.where(level: 2): set text(14pt, black)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => {
    counter(math.equation).update(0)
    thm-counter.update(0)
    it
  }

  // figures
  set scale(reflow: true)
  show figure.caption: set text(size: 11pt, style: "italic")
  //show figure: set block(spacing: 1.3em)
  show ref.where(form: "normal"): set ref(supplement: it => {
    if it.func() == figure {
      "Figure"
    }
  })

  // enums
  set enum(
    indent: 1.3em,
    body-indent: 0.75em,
    numbering: "(i)",
  )

  show enum: set block(breakable: true)
  show list: set block(breakable: true)

  // equations
  show math.equation: set text(font: "New Computer Modern Math")
  set math.equation(
    numbering: (..nums) => {
      let chapter = counter(heading.where(level: 1)).get().first() - 1
      numbering("(1.1)", chapter, nums.pos().first())
    },
  )
  show: equate.with(
    breakable: true,
    sub-numbering: false,
    number-mode: "label",
  )

  set align(left)

  body
}
