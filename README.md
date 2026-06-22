# CSP HTML Slides Skill

This repository contains `csp-html-presentation`, a portable skill for creating fixed-size standalone HTML slide decks for academic talks in a style that roughly follows the CSP LaTeX/Beamer template.

## Structure

```text
csp-html-presentation/
  SKILL.md
  README.md
  template-csp-presentation.pdf
  template-csp-presentation.html
  examples/example-advanced.html
  examples/example-advanced.pdf
  examples/example-how-to-use-skill.html
  examples/example-how-to-use-skill.pdf
  scripts/refresh-pdfs.sh
```

## Install Locally

Copy the skill folder into the skills directory used by your coding agent. Example local install command:

```bash
cp -R csp-html-presentation "${CODEX_HOME:-$HOME/.codex}/skills/"
```

## Use

Ask your agent to use `$csp-html-presentation` when creating or revising a CSP-style academic HTML deck. The skill points to the bundled template and example only when those files are needed, keeping the loaded instructions small.

Whenever an HTML deck changes, refresh its sibling PDF:

```bash
bash csp-html-presentation/scripts/refresh-pdfs.sh path/to/deck.html
```

## License

MIT. See `LICENSE`.
