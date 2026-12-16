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

## Commit Messages

- Never add "Co-Authored-By" lines or any other mention of Claude or AI to
  commit messages.
