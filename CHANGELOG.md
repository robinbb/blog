# Change Log

Completed items from `TODO.md`, newest first, with what changed and why.
`AGENTS.md` explains how to manage this file.

## 2026-12-16

- **Fixed the broken link to `/about/`.**
  - The STL book page (`hugo/content/stl-book.md`) linked the author's
    name to `/about/`, which returned 404. It now links to the home page.
  - `/about/` was the site's page about Robin until April 2024, when its
    content became the home page (commit `cd39873`); the page itself was
    deleted in April 2026 (commit `743a7f6`). Because other sites may
    still link to it, `netlify.toml` now redirects `/about` to `/` with
    status 301.

- **Removed the link to `ebzzry.io`, which now leads to a gambling site.**
  - "What is Nix?" (`hugo/content/blog/what-is-nix.md`) linked to "A
    Gentle Introduction to the Nix family" at `https://ebzzry.io/en/nix/`.
    That domain had changed hands and now redirects to a gambling domain.
  - The link now points to the last full copy of the article in the
    Wayback Machine, from 23 January 2021, and is marked "(archived
    copy)". Later snapshots are not the article.
  - Found while checking the live site's links. The same check found the
    broken and dead links that are now items in `TODO.md`.

- **Made the post summaries on list pages `h2`s** (part of "Rebuild the
  post summaries as a list of articles").
  - The summaries on the Blog page were `h3`s with no `h2` above them.
    Beneath the new `h1`, they are now `h2`s, so the outline has no
    skipped level.
  - `partials/summary.html` takes an optional heading level; list pages
    pass level 2. A new CSS class, `summary-title`, keeps the titles the
    size of an `h3`.
  - Tag pages and the tag index still use `h3`s, because their own page
    headings are still `h2`s.

- **Added an `h1` to every list page** (Blog, Daily, Workout).
  - `partials/list-content.html` now shows the section's title as a
    visible `h1`, styled like the `h1` of other pages. The description is
    in a `<p>` instead of a `<section>`, and is omitted when a section has
    none.
  - The list pages once had an `h1` with the `hidden` attribute, removed
    in commit `085567a` (4 January 2021). Because `hidden` hides an
    element from screen readers as well as from sight, that heading served
    no one. A visible heading was chosen over making the description the
    `h1` or hiding a heading from sight only.
  - The list, summary and pagination markup was brought into line with
    the whitespace rule in `AGENTS.md`.

- **Gave every page a meaningful `<title>`.**
  - The `title` block in `_default/baseof.html` used `.Params.Title`,
    which only pages with a title in their front matter have. 65 pages,
    including list pages, tag pages, the tag index and the 404 page, were
    titled only "robinbb".
  - It now uses `.Title`, so that, for example, `/tags/leadership/` is
    titled "Leadership | robinbb". This also removed Hugo's deprecation
    warnings about `.Params.title`.

- **Cleaned up the `<head>`.**
  - Removed `<meta http-equiv="X-UA-Compatible">`, which existed only for
    old versions of Internet Explorer.
  - Removed `<META NAME="ROBOTS" CONTENT="INDEX, FOLLOW">`, which repeated
    the default. Only pages to be excluded, and every page of a
    non-production build, now get a robots tag:
    `<meta name="robots" content="noindex, nofollow">`.
  - Linked the RSS feed once, with `rel="alternate"` only, titled "Blog of
    Robin Bate Boerop". The Blog's feed is now the site's only feed, and
    the home page links to it.
  - Omitted the description `<meta>` when a page has no description,
    instead of using the placeholder "robinbb", which 67 pages had.
  - Added `crossorigin` to the font preconnect, used `rel="icon"` for the
    favicon, and dropped the self-closing slashes.
  - Trimmed the template's whitespace, so that the `<head>` has one tag
    per line and no blank lines.
