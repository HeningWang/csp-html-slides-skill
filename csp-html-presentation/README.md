# CSP HTML Presentation

Portable skill for building fixed-size standalone HTML slide decks that roughly follow the CSP LaTeX/Beamer style.

## Files

- `SKILL.md`: skill trigger metadata and operational instructions.
- `template-csp-presentation.html`: starting point for a new 1280x720 deck in the CSP LaTeX-inspired style.
- `template-csp-presentation.pdf`: generated review PDF for the template.
- `examples/example-advanced.html`: component examples for figures, stat cards, tables, equations, and code.
- `examples/example-advanced.pdf`: generated review PDF for the component examples.
- `examples/example-how-to-use-skill.html`: worked example presentation explaining how to use the skill.
- `examples/example-how-to-use-skill.pdf`: generated review PDF for the worked example.
- `scripts/refresh-pdfs.sh`: refreshes sibling PDFs for HTML review decks.

## Use

Copy the skill folder into the skills directory used by your coding agent, or reference it directly. Example local install command:

```bash
cp -R csp-html-presentation "${CODEX_HOME:-$HOME/.codex}/skills/"
```

Then ask your agent to use `$csp-html-presentation` when creating or revising academic HTML slides.
The bundled HTML style follows the old CSP LaTeX template: Lato, white slides, Glaucous title accents, triangular bullets, lower-left frame numbers, and geometric section slides.

For a new deck, start from:

```bash
cp csp-html-presentation/template-csp-presentation.html my-talk.html
```

Open `my-talk.html` in a browser and edit slides in place. Keep the CSS `@page` size at `1280px 720px` so PDF export matches the slide canvas without extra page margin.

Refresh PDFs after every HTML change:

```bash
bash csp-html-presentation/scripts/refresh-pdfs.sh my-talk.html
```

Running the script with no arguments refreshes PDFs for every HTML file in the skill package.

## License

MIT. See `../LICENSE`.
