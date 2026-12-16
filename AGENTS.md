# AGENTS.md

Instructions for coding agents working in this repository. For an overview
of the site, its layout and its build, read `README.md`.

## Building

- Build the site with `./build`. Output goes to `public/`.
- Preview it locally with `./watch`.

## Development Workflow

- This repository uses trunk-based development. Do not create branches;
  commit on `main`.
- Pushing to `main` on GitHub deploys the site. Netlify does not build it;
  it publishes the committed contents of `public/` as they are.
- Before committing a change to the site's source, run `./build` and
  include the resulting changes to `public/` in the same commit.

## Templates

- Templates must not generate stray whitespace. Because `public/` is
  committed, stray blank lines and indentation show up in every diff.
  - Generated HTML should have one tag per line, consistently indented,
    with no blank or whitespace-only lines left behind by template logic.
  - Use Go template trim markers (`{{-` and `-}}`) on lines that hold only
    template logic, so that they produce no output of their own.
  - A partial included in the `<head>` should start its output on a new,
    indented line and end without a trailing newline (see
    `hugo/layouts/partials/site-favicon.html`).
  - Re-indent the output of Hugo's built-in templates rather than
    including it as it is (see the Open Graph, Schema.org and Twitter tags
    in `hugo/layouts/_default/baseof.html`).
- The `<head>` already follows this rule. The `<body>` templates do not
  yet; bring each one into line when changing it.
- After changing a template, run `./build` and check the diff of
  `public/` for stray whitespace.

## Commit Messages

- Never add "Co-Authored-By" lines or any other mention of Claude or AI to
  commit messages.
