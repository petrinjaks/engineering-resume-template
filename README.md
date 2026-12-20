# Engineering Resume Template

A restrained, single-column A4 resume template for engineers and technical professionals. It uses XeLaTeX, 11-point body text, centralized formatting and a fictional one-page example.

> **Fictional example:** Every name, organization, contact detail, project, date, metric and achievement in the example is completely invented. No real person's resume data is included.

[![Preview of the fictional engineering resume](assets/engineering_resume_template_preview.png)](build/engineering_resume_template.pdf)

The layout applies format-focused guidance from the [MIT Mechanical Engineering Communication Lab](https://mitcommlab.mit.edu/meche/commkit/cv-resume/): readable 11-point type, clear hierarchy, consistent formatting, and whitespace and bullets that make the page easy to skim.

## Requirements

- A TeX distribution with XeLaTeX, such as MiKTeX or TeX Live.
- Source Sans 3 and Roboto available to XeLaTeX.
- The LaTeX packages required by `awesome-cv.cls`, plus `needspace`; a full TeX installation normally includes them or can install them through its package manager.

This template requires XeLaTeX and does not support pdfLaTeX. The build scripts verify these prerequisites but do not install system software or fonts.

## Use the template

1. Edit the identity fields and fictional entries in `engineering_resume_template.tex`.
2. Compile from the repository root with the script for your operating system:

Windows:

```powershell
.\build.cmd
```

macOS or Linux:

```sh
sh build.sh
```

Alternatively, run XeLaTeX directly:

```sh
xelatex -interaction=nonstopmode -file-line-error -output-directory=build engineering_resume_template.tex
```

The PDF is written to `build/engineering_resume_template.pdf`.

## Continuous integration

[![Build](https://github.com/petrinjaks/engineering-resume-template/actions/workflows/build.yml/badge.svg)](https://github.com/petrinjaks/engineering-resume-template/actions/workflows/build.yml)

GitHub Actions builds the template with XeLaTeX on TeX Live for every pull request and every push to `main` (`.github/workflows/build.yml`), and attaches the built PDF to the run as an artifact. The run fails if the build breaks, the PDF is longer than one page, the PDF title or author is missing, or hyphens no longer extract as plain text. If your resume is longer than one page, raise `MAX_PAGES` in the workflow.

## Customize

- Identity and contact details: edit the centralized `\cvfullname`, `\cvheadline`, `\cvcity`, `\cvphone` and `\cvemail` commands.
- Accent color: change `EngineeringNavy`; the supporting text colors are defined beside it.
- Page margins: adjust the single `\geometry` declaration.
- Vertical rhythm: adjust the lengths under `Centralized spacing controls`.
- Entries and bullet lists: use `\engineeringentry`, `entryitems`, `\entryitem` and `\entryprose` to preserve consistent alignment and spacing.

## License

The adapted template is licensed under CC BY-SA 4.0. The included, unmodified `awesome-cv.cls` remains under LPPL 1.3c. See `ATTRIBUTION.md`, `LICENSE.md` and `LICENSES/`.

This project is independent and is not affiliated with or endorsed by the Awesome-CV maintainers.
