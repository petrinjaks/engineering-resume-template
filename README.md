# Engineering Resume Template

A restrained, single-column A4 resume template for engineers and technical professionals. It uses XeLaTeX, 11-point body text, centralized formatting and a fictional one-page example.

> **Fictional example:** Every name, organization, contact detail, project, date, metric and achievement in the example is completely invented. No real person's resume data is included.

[![Preview of the fictional engineering resume](assets/engineering_resume_template_preview.png)](build/engineering_resume_template.pdf)

The defaults follow the [MIT Mechanical Engineering Communication Lab resume guidance](https://mitcommlab.mit.edu/meche/commkit/cv-resume/): clear hierarchy, appropriate-tense action verbs, concrete evidence and quantified impact.

## Use the template

1. Install a TeX distribution with XeLaTeX and the Source Sans 3 font.
2. Edit the identity fields and fictional entries in `engineering_resume_template.tex`.
3. Compile twice:

```sh
xelatex -interaction=nonstopmode -file-line-error -output-directory=build engineering_resume_template.tex
xelatex -interaction=nonstopmode -file-line-error -output-directory=build engineering_resume_template.tex
```

The PDF is written to `build/engineering_resume_template.pdf`.

## License

The adapted template is licensed under CC BY-SA 4.0. The included, unmodified `awesome-cv.cls` remains under LPPL 1.3c. See `ATTRIBUTION.md`, `LICENSE.md` and `LICENSES/`.

This project is independent and is not affiliated with or endorsed by the Awesome-CV maintainers.
