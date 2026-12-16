# robinbb.com

This is the source for Robin Bate Boerop's personal blog and professional
website at <https://robinbb.com>. It is a Hugo static site deployed to
Netlify.

## Tech Stack

- **Hugo** static site generator (TOML configuration)
- **Netlify** for hosting and deployment
- **Nix flake** development environment (`flake.nix` provides `hugo`),
  loaded automatically by direnv through `.envrc`

## Repository Layout

```
hugo/               Hugo project root
  config.toml       Site configuration
  content/          Markdown content (blog posts, pages)
  layouts/          HTML templates and partials
  theme-src/        Custom theme source (has its own build script)
  static/           Static files, including the built theme CSS
  data/             Data files (asset manifests)
public/             Generated site (build output, committed)
build               Shell script: builds the theme, then runs Hugo
watch               Shell script: runs the Hugo development server
netlify.toml        Netlify publish and redirect configuration
flake.nix           Nix flake development environment
AGENTS.md           Instructions for coding agents
TODO.md             Open work, ordered by urgency
CHANGELOG.md        Completed work from TODO.md, newest first
```

## Development Environment

Enter the development shell with `nix develop`, or let direnv load it
automatically on entering the repository.

## Building

```sh
./build
```

This builds the theme from `hugo/theme-src/`, concatenating its CSS into
`hugo/static/dist/css/robinbb.css`, and then runs Hugo. Output goes to
`public/`, as set by `publishDir` in `hugo/config.toml`.

## Previewing Locally

```sh
./watch
```

This runs `hugo server`, bound to all interfaces, with fast rendering
disabled. Extra arguments are passed through to Hugo.

## Development Workflow

- **Trunk-based development**: there are no branches, only commits on
  `main`.
- Pushing to `main` on GitHub deploys the site. Netlify does **not** build
  it: it publishes the committed contents of `public/` as they are.
- Before pushing, run `./build` and commit `public/` together with the
  source changes. Otherwise the published site will be out of date.

## Coding Agents

Instructions for coding agents, such as Claude Code, are in `AGENTS.md`.
