# Jake's Resume, in Typst

A [Typst](https://typst.app) port of [Jake Gutierrez's resume template](https://github.com/jakegut/resume), the one-page LaTeX resume that half of tech applies with. Same layout, same Computer Modern look, but it compiles in milliseconds with a single binary and leaves no `.aux`/`.log` files behind.

![Example resume](preview.png)

## Usage

Install Typst (`brew install typst`, or see [the installation docs](https://github.com/typst/typst#installation)), copy `lib.typ` next to your resume, and write:

```typst
#import "lib.typ": *

#show: resume.with(
  name: "Jake Ryan",
  contact: (
    [123-456-7890],
    link("mailto:jake@su.edu")[jake\@su.edu],
    link("https://github.com/jake")[github.com/jake],
  ),
)

= Education

#subheading(
  [Southwestern University], [Georgetown, TX],
  [Bachelor of Arts in Computer Science], [Aug. 2018 -- May 2021],
)

= Experience

#subheading(
  [Undergraduate Research Assistant], [June 2020 -- Present],
  [Texas A&M University], [College Station, TX],
)
- Developed a REST API using FastAPI and PostgreSQL
- Explored ways to visualize GitHub collaboration in a classroom setting

= Projects

#project[*Gitlytics* | _Python, Flask, React_][June 2020 -- Present]
- Implemented GitHub OAuth to get data from user's repositories

= Technical Skills

#entry-text[
  *Languages*: Java, Python, SQL \
  *Tools*: Git, Docker
]
```

Then `typst compile resume.typ` (or `typst watch resume.typ` to rebuild on save). See [`example.typ`](example.typ) for the full sample resume from the original template.

## Reference

| Function | LaTeX original | Notes |
| --- | --- | --- |
| `= Heading` | `\section{}` | Small caps with a rule underneath. |
| `subheading(..)` | `\resumeSubheading{}{}{}{}` | Left/right pairs: a bold first row, then italic rows. Pass more pairs for a second degree or an earlier role at the same company; pass `[]` for an empty side. |
| `project(left, right)` | `\resumeProjectHeading{}{}` | One row; the right side is italic. |
| `- bullet` | `\resumeItem{}` | Plain Typst list items. |
| `entry-text[..]` | `\item\small{..}` | Free text aligned with the entries, for skills, GPA, honors. |

`resume` options, with their defaults:

| Option | Default | |
| --- | --- | --- |
| `name`, `contact` | | Name, and an array of items joined with ` \| `. |
| `font`, `size`, `small-size` | `"New Computer Modern"`, `10pt`, `9pt` | Typst bundles New Computer Modern, so this works with no font installs. |
| `name-size`, `name-bold`, `name-smallcaps` | `24.88pt`, `false`, `true` | |
| `heading-size`, `heading-bold`, `heading-uppercase` | `12pt`, `false`, `false` | For bold uppercase headings, use `10pt`, `true`, `true`. |
| `underline-links` | `true` | |
| `paper`, `margin` | `"us-letter"`, 0.5in all round | |

Use parentheses for `subheading`: Typst only attaches trailing `[..]` blocks on the same line, so a call split across lines with bare brackets silently drops its later arguments.

## Credits

- Layout and sample content: [jakegut/resume](https://github.com/jakegut/resume) by Jake Gutierrez (MIT), which is based on [sb2nov/resume](https://github.com/sb2nov/resume) by Sourabh Bajaj (MIT).
- Repository layout (`lib.typ` + `example.typ`): [jskherman/jsk-lecnotes](https://github.com/jskherman/jsk-lecnotes) by jskherman (Apache-2.0).

MIT licensed; see [LICENSE](LICENSE).
