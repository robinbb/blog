# robinbb.com

This is the source for Robin Bate Boerop's personal blog and professional
website at <https://robinbb.com>. It is a Hugo static site deployed to
Netlify.

## Tech Stack

- **Hugo** static site generator (TOML configuration)
- **Netlify** for hosting and deployment
- **Nix flake** development environment (`flake.nix` provides Hugo and the
  tools that the checks use), loaded automatically by direnv through
  `.envrc`

## Repository Layout

```
hugo/               Hugo project root
  config.toml       Site configuration
  content/          Markdown content (blog posts, pages)
  layouts/          HTML templates and partials
  assets/css/       The theme's CSS, which Hugo joins into one stylesheet
  static/           Static files, including the fonts, with their licenses
  LICENSE-ananke.md The licence of the Ananke theme, from which the layouts
                    and the stylesheet derive
public/             Generated site (build output, committed)
build               Shell script: runs Hugo
watch               Shell script: runs the Hugo development server
lint                Ruby script: checks the site offline
check               Ruby script: runs ./lint, then the online checks
prereqs             Ruby script: lists the tools the scripts need
tools/              The checks' code, configuration and accepted findings
.githooks/          The pre-push hook, which runs ./lint
netlify.toml        Netlify settings, headers and hand-written redirects
flake.nix           Nix flake development environment
AGENTS.md           Instructions for coding agents
TODO.md             Open work, ordered by urgency
CHANGELOG.md        Completed work from TODO.md, newest first
```

## Development Environment

Enter the development shell with `nix develop`, or let direnv load it
automatically on entering the repository. It provides everything under
[Prerequisites](#prerequisites), except Chrome on macOS.

Without Nix, install those tools by other means, such as MacPorts. Intel
Macs need this, since Nixpkgs no longer supports them. direnv then uses the
tools on `PATH`.

Either way, direnv runs `./prereqs --quiet` on entering the repository,
which prints only what is missing.

## Building

```sh
./build
```

This runs Hugo. Output goes to `public/`, as set by `publishDir` in
`hugo/config.toml`.

Hugo also builds the stylesheet: `hugo/layouts/_default/baseof.html` joins
the CSS files in `hugo/assets/css/`, in a fixed order, into
`public/dist/css/robinbb.<hash>.css`. The hash changes whenever the CSS
does, so `netlify.toml` lets browsers keep each stylesheet for a year.
To add a CSS file, add it to the list in `baseof.html`.

## Previewing Locally

```sh
./watch
```

This runs `hugo server`, bound to all interfaces, with fast rendering
disabled. It renders to memory, so it leaves `public/` alone. Extra
arguments are passed through to Hugo.

## Checking

```sh
./lint               # offline, in seconds
./check              # ./lint, then the checks that need the network
./check --browser    # also pa11y and Lighthouse, in a headless browser
```

`./lint` checks the site without the network:

- that `public/` matches a fresh build of the source, so that a source
  change is not pushed without `./build`, and Hugo's warnings;
- that no two pages share a path, since one would silently overwrite the
  other;
- the HTML, with html-validate (`tools/html-validate.json`);
- every link within the site, including fragments, with lychee;
- that the feeds and the sitemap are well-formed, with xmllint;
- the page structure, the titles, descriptions, canonical addresses,
  robots tags, sitemap and structured data, the redirects, the feeds,
  and the whitespace in the generated HTML, with Ruby checks;
- the front matter, against the rules in `AGENTS.md`;
- the Markdown's formatting, with markdownlint
  (`tools/markdownlint.jsonc`);
- spelling, with codespell.

Drafts are exempt from the last three until they are published.

`./check` runs `./lint`, and then:

- compares every file in `public/` with what robinbb.com serves. Right
  after a push, Netlify may still be deploying: run it again a minute
  later;
- checks every link to another site, with lychee, except those that
  match `tools/external-link-exclusions.txt`: sites that refuse all
  automated requests, and the Wayback Machine;
- requests each redirect, the other forms of the site's address, and a
  missing page, and checks the answers.

With `--browser`, it also checks the accessibility of every page in the
sitemap with pa11y-ci, and prints Lighthouse's scores for a few pages.
Both run against the deployed site; only pa11y can fail the run.

The checks print every finding, then a summary, then again the findings
that are not accepted (see below), up to ten for each check. They exit with
status 1 if any check fails. The code is in `tools/lib/`.

### Accepted Findings

A finding that has been looked at and is to be left as it is goes in
`tools/accepted.yml`, with the reason. It is still printed, marked
"accepted", but does not fail the run. An entry that no longer matches
anything is reported, so that it can be removed.

### Prerequisites

The checks use these tools. `./prereqs` reports which are missing; a
check whose tool is missing is skipped, with a warning.

| Tool              | Used by             | Where to get it                                    |
| ----------------- | ------------------- | -------------------------------------------------- |
| Hugo              | `./build`, `./lint` | <https://gohugo.io/installation/>                  |
| Ruby, Nokogiri    | all three           | `gem install nokogiri`                             |
| html-validate     | `./lint`            | npx (see below)                                    |
| lychee            | `./lint`, `./check` | <https://github.com/lycheeverse/lychee>            |
| xmllint           | `./lint`            | libxml2, which most systems include                |
| markdownlint-cli2 | `./lint`            | npx (see below)                                    |
| codespell         | `./lint`            | `pip install codespell`                            |
| pa11y-ci          | `./check --browser` | npx (see below)                                    |
| Lighthouse        | `./check --browser` | npx (see below)                                    |
| Chrome            | `./check --browser` | Google Chrome or Chromium                          |

The tools published on npm need no installation. When `npx` is on `PATH`
(it comes with Node.js), the scripts run them through it, at the versions
pinned in `tools/lib/prereqs.rb`; npx keeps them in npm's cache. Without
`npx`, they use a copy on `PATH`.

The scripts run on Ruby 2.6 or later. pa11y-ci and Lighthouse drive the
Chrome or Chromium at `$CHROME_PATH`, or else the first found on `PATH`
or in the usual place on macOS or Windows.

### Pre-push Hook

`.githooks/pre-push` runs `./lint` before each push, since pushing
deploys the site, and stops the push if it fails. Enable it once in each
clone:

```sh
git config core.hooksPath .githooks
```

`git push --no-verify` skips it.

## Redirects

Netlify reads redirects from two places:

- `netlify.toml` holds the redirects written by hand, such as `/about` to
  `/`.
- `public/_redirects` is generated by Hugo, from
  `hugo/layouts/home.redirects`. It holds a permanent redirect for each
  alias that a page declares in its front matter (`aliases:`), and one
  from the first page of each paginated list, such as `/blog/page/1/`,
  to the list itself. Hugo makes no pages for these URLs.

## Development Workflow

- **Trunk-based development**: there are no branches, only commits on
  `main`.
- Pushing to `main` on GitHub deploys the site. Netlify does **not** build
  it: it publishes the committed contents of `public/` as they are.
- Before pushing, run `./build` and commit `public/` together with the
  source changes. Otherwise the published site will be out of date.

## Coding Agents

Instructions for coding agents, such as Claude Code, are in `AGENTS.md`.
