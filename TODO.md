# TODO: HTML structure

Improvements to the structure of the site's generated HTML, ignoring
styling and content. Items are in order of priority, highest first.
Templates are under `hugo/layouts/`. After each change, run `./build` and
commit the resulting changes to `public/` with it.

## High priority

- [x] **Give every page a meaningful `<title>`.**
  - In `_default/baseof.html`, use `.Title` instead of `.Params.Title` in
    the `title` block.
  - List pages, tag pages, the tag index and the 404 page were titled only
    "robinbb".
  - This also removed the Hugo deprecation warnings about `.Params.title`.

- [x] **Add an `h1` to every list page** (Blog, Daily, Workout).
  - In `partials/list-content.html`, render the section's title as a
    visible `h1`, styled like the `h1` of other pages.
  - Put the description in a `<p>` instead of a `<section>`, and omit it
    when a section has none.
  - The list pages once had an `h1` with the `hidden` attribute, removed
    in commit `085567a`; `hidden` hides an element from screen readers as
    well as from sight, so that heading served no one.

- [ ] **Rebuild the post summaries as a list of articles.**
  - In `partials/summary.html` and the templates that loop over it
    (`partials/list-content.html`, `_default/taxonomy.html`,
    `_default/terms.html`), replace the three nested `div`s with
    `<ul>` / `<li><article>`.
  - [x] On list pages, make each summary title an `h2` (beneath the page's
    `h1`), not an `h3`. The class `summary-title` keeps the size of an
    `h3`. Tag pages and the tag index still use `h3`, until their own
    headings are fixed.
  - Remove `id="partials-summary-div-summary"`, which is repeated on every
    summary and so makes the pages invalid HTML.
  - Remove the nonstandard `x-class` attribute.
  - Show the post's date in a `<time datetime="…">` element.
  - Omit the `<p>` when a post has no description, rather than emitting an
    empty `<p></p>`.

- [ ] **Give the 404 page a heading and a way back.**
  - In `404.html`, use an `h1` such as "Page not found", a `<p>` for the
    message, and a link to the home page.
  - Give it a `<title>` such as "Page not found | robinbb".
  - Remove the `define "header"` block, which only repeats what
    `baseof.html` already does.

## Medium priority

- [ ] **Rewrite the tag index (`/tags/`).**
  - In `_default/terms.html`, the heading "Taxonomy Terms" comes after the
    content it introduces, and the tag list sits outside the `article` in a
    `div > section`.
  - Each tag currently gets an `h2` followed by a full summary of every
    post with that tag: more than 150 headings, with posts repeated many
    times.
  - Replace it with `<h1>Tags</h1>` and a `<ul>` of tag links, each with
    its post count (`{{ .Count }}`).

- [ ] **Fix the tag pages (for example `/tags/leadership/`).**
  - Make the title an `h1` rather than an `h2`.
  - Use the new summary markup (see above).
  - Rename `_default/taxonomy.html` to `_default/term.html`, which is the
    name current Hugo uses for a single tag's page, and check that the
    lookup still resolves.
  - Remove the tags from `hugo/content/blog/_index.md`, which make the Blog
    index itself appear as a post under those tags.

- [ ] **Correct the heading levels inside blog posts.**
  - Post headings in Markdown start at `###`, so each post jumps from `h1`
    to `h3`.
  - Change the top level of headings within posts to `##`, and shift the
    lower levels to match.
  - Check the other pages under `hugo/content/` for the same problem.

- [ ] **Give the parts of a blog post their proper elements.**
  - In `blog/single.html`, make the tag list the article's `<footer>`, or a
    `<nav aria-label="Tags">`, instead of `div#default-single-tags`.
  - In `partials/menu-contextual.html`, make the related-posts list an
    `<aside>` with a heading such as "Related posts", and place it after
    the `article`, since it is not part of the post.
  - Make the table of contents a `<nav aria-label="Contents">` instead of
    a `div`.
  - Give the featured image an `alt` attribute (from a front-matter
    parameter, or `alt=""` if it is decorative).
  - Remove the " - " separators written into the reading-time and
    word-count `span`s; draw them with CSS if wanted.

- [ ] **Stop publishing empty sections.**
  - Every post in Daily and Workout is a draft, yet `/daily/` and
    `/workout/` are published as empty list pages.
  - Either remove them from the build until they have published posts
    (for example with `build` options in a `_index.md` for each section),
    or delete the sections.

- [ ] **Wrap the pagination in a `nav`.**
  - In `partials/list-content.html`, put the output of
    `_internal/pagination.html` inside
    `<nav aria-label="Pagination">…</nav>`.

- [ ] **Remove stray whitespace from the `<body>`.**
  - Apply the whitespace rule in `AGENTS.md`, which the `<head>` already
    follows, to every template and partial that generates the `<body>`:
    one tag per line, consistently indented, with no blank or
    whitespace-only lines.
  - At present, a third or more of the `<body>` lines are blank: for
    example, 30 of 96 on the home page, 47 of 203 on "On Trust" and 382 of
    1,955 on the tag index.
  - Decide whether to keep the current style of one attribute per line
    with the closing `>` on the following line (as in `<body`, `<main`
    and `<article`), or to put each opening tag on a single line.
  - Doing this before the other `<body>` items keeps their diffs small;
    otherwise, clean up each template as it is changed for another item.

## Low priority

- [ ] **Fix the empty header on the home page.**
  - In `partials/site-header.html`, the home page's `header` contains only
    a spacer `div` with `&nbsp;`, which gives screen readers an empty
    banner landmark.
  - Either show the site nav on the home page as well, or omit the header
    there and create the space with CSS.

- [x] **Clean up the `<head>`.**
  - In `_default/baseof.html`, remove
    `<meta http-equiv="X-UA-Compatible">`, which existed only for old
    versions of Internet Explorer.
  - Remove `<META NAME="ROBOTS" CONTENT="INDEX, FOLLOW">`, which repeats
    the default; keep only the `noindex, nofollow` case, in lower case.
  - Link the RSS feed once, with `rel="alternate"` only, and give it the
    section's title rather than the site's.
  - Omit the description `<meta>` when a page has no description, instead
    of using the default "robinbb". (See "Write the missing descriptions"
    below.)
  - Add `crossorigin` to the font preconnect, use `rel="icon"` for the
    favicon, and drop the self-closing slashes in the `<head>`.

- [ ] **Remove redundant ARIA roles.**
  - Remove `role="main"` (`_default/baseof.html`), `role="navigation"`
    (`partials/site-nav.html`) and `role="contentinfo"`
    (`partials/site-footer.html`); the elements already have these roles.

- [ ] **Remove unused IDs.**
  - Almost every element carries an ID, such as `default-single-article`
    or `site-header-nav-wrapper`, left over from the Ananke theme.
  - Only `#default-single-content-wrapper` is used by the CSS
    (`hugo/theme-src/css/`). Remove the others, then rebuild the theme and
    check that nothing changes.

- [ ] **Simplify the footer.**
  - In `partials/site-footer.html`, mark up the copyright line as
    `<p><small>…</small></p>` instead of a bare `div`.
  - In `partials/social-follow.html`, give each link a single accessible
    name, such as "LinkedIn (opens in a new window)": drop the `title`
    attributes that repeat it, and fix the doubled em-dash ("——") in the
    current labels.

- [ ] **Replace other leftover markup.**
  - In `partials/list-content.html`, the `<section>` around `.Content` has
    no heading; make it a `div`.
  - Remove `partials/i18nlist.html`, which nothing uses.
  - Remove the empty `partials/site-scripts.html`, together with the
    `scripts` block in `_default/baseof.html` that includes it.

## Content

- [ ] **Write a description for "A New Beginning".**
  - Add a `description` to the front matter of
    `hugo/content/blog/a-new-daily-blog.md`.
  - It is the only published blog post without one, so it currently has
    no description `<meta>`, an empty summary on the Blog page, and an
    empty `<description>` in the Blog's RSS feed. It is also the newest
    post, so it heads both the Blog page and the feed.

- [ ] **Write the other missing descriptions.** Since the `<head>`
  clean-up, a page without a `description` in its front matter has no
  description `<meta>` at all. These published pages ought to have one:
  - `hugo/content/contact.md` ("Contact Robin").
  - The Daily and Workout sections, which have no `_index.md` and so no
    description, if they are kept (see "Stop publishing empty sections").
  - Optionally, the tag index (`/tags/`), which would need a
    `hugo/content/tags/_index.md`. Individual tag pages are deliberately
    left without descriptions.
  - Every draft, before it is published. At present, 18 drafts have no
    description: 7 in `blog/`, all 8 in `daily/` and all 3 in `workout/`.
