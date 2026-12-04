// Jake's Resume, in Typst ==============================================
//
// A port of Jake Gutierrez's LaTeX resume template
// (https://github.com/jakegut/resume, MIT), itself based on
// https://github.com/sb2nov/resume (MIT). Repository layout follows
// jskherman's jsk-lecnotes (https://github.com/jskherman/jsk-lecnotes).
//
// Usage:
//
//   #import "lib.typ": *
//   #show: resume.with(
//     name: "Jake Ryan",
//     contact: ("123-456-7890", link("mailto:jake@su.edu")[jake\@su.edu]),
//   )
//
//   = Education
//   #subheading([Southwestern University], [Georgetown, TX],
//     [Bachelor of Arts in Computer Science], [Aug. 2018 -- May 2021])

// Layout constants, taken from the LaTeX original =======================

// The outer list's `leftmargin=0.15in`.
#let entry-indent = 0.15in
// The `tabular*{0.97\textwidth}` rows stop 3% short of the right margin.
#let row-width = 97%

// Template ============================================================

#let resume(
  // Your name, shown large in small caps at the top.
  name: "Your Name",
  // Items for the contact line, joined with " | ". Strings or content,
  // e.g. link("https://github.com/jake")[github.com/jake].
  contact: (),
  // Underline links, as the original does.
  underline-links: true,

  // Fonts and sizes. Defaults match the LaTeX original
  // (10pt article in Computer Modern; Typst bundles New Computer Modern).
  font: "New Computer Modern",
  size: 10pt,
  // Size of bullet text, subtitles and skills (LaTeX \small at 10pt).
  small-size: 9pt,
  // Size of the name (LaTeX \Huge at 10pt).
  name-size: 24.88pt,
  // Whether the name is bold and in small caps. (In the LaTeX original,
  // Latin Modern has no bold small caps, so a bold name comes out upright.)
  name-bold: false,
  name-smallcaps: true,

  // Section headings. The original is \large small caps, not bold.
  heading-size: 12pt,
  heading-bold: false,
  heading-uppercase: false,

  paper: "us-letter",
  margin: (x: 0.5in, top: 0.5in, bottom: 0.5in),

  body,
) = {
  set document(title: name, author: name)
  set page(paper: paper, margin: margin, numbering: none)
  set text(font: font, size: size, lang: "en")
  set par(justify: false, leading: 0.55em, spacing: 0.55em)

  show link: it => if underline-links { underline(it) } else { it }

  // Section headings: small caps with a rule underneath.
  show heading.where(level: 1): it => {
    set text(size: heading-size, weight: if heading-bold { "bold" } else { "regular" })
    let t = if heading-uppercase { upper(it.body) } else { it.body }
    block(above: 1.15em, below: 0.5em, sticky: true)[
      #smallcaps(t)
      #v(-0.75em)
      #line(length: 100%, stroke: 0.4pt)
    ]
  }

  // Bullets: small text, hanging indent past the entry headings.
  set list(
    indent: entry-indent + 0.9em,
    body-indent: 0.5em,
    spacing: 0.75em,
    marker: text(size: small-size)[•],
  )
  show list: it => {
    set text(size: small-size)
    block(above: 0.6em, below: 0.95em, it)
  }

  // Header.
  align(center)[
    #text(size: name-size, weight: if name-bold { "bold" } else { "regular" },
      if name-smallcaps { smallcaps(name) } else { name })
    #v(-0.5em)
    #text(size: small-size, contact.join([ | ]))
  ]
  v(0.2em)

  body
}

// Entries =============================================================

// One left/right row: indented by entry-indent, then 97% of the text width
// wide, as tabular*{0.97\textwidth} inside the indented list is in LaTeX.
#let _row(l, r) = block(h(entry-indent) + box(width: row-width, grid(
  columns: (1fr, auto),
  column-gutter: 1em,
  l, align(right, r),
)))

// A titled entry: a bold row, then any number of italic small rows.
//
//   #subheading([Title], [Right side], [Subtitle], [Right side])
//   #subheading([Company], [], [Role], [Dates], [Earlier role], [Earlier dates])
//
// Arguments come in left/right pairs; pass [] for an empty side. Use
// parentheses: trailing [..][..] blocks don't continue onto a new line.
#let subheading(..args) = {
  let a = args.pos()
  assert(calc.even(a.len()) and a.len() >= 2,
    message: "subheading takes left/right pairs: [title], [right], [subtitle], [right], ...")
  let pairs = a.chunks(2)
  block(above: 0.9em, below: 0.5em, stack(
    spacing: 0.6em,
    _row(strong(pairs.first().at(0)), pairs.first().at(1)),
    ..pairs.slice(1).map(((l, r)) => text(size: 0.9em, _row(emph(l), emph(r)))),
  ))
}

// A project heading: one row, left content as given, right side italic.
//
//   #project[*Gitlytics* | _Python, Flask, React_][June 2020 -- Present]
#let project(left, right) = block(above: 0.9em, below: 0.5em,
  text(size: 0.9em, _row(left, emph(right))))

// A free-form block aligned with entry headings, for GPA lines, skills, etc.
//
//   #entry-text[*Languages:* Java, Python \ *Tools:* Git, Docker]
#let entry-text(body) = block(above: 0.8em, below: 0.5em,
  pad(left: entry-indent, text(size: 0.9em, body)))
