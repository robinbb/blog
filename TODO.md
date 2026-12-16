# TODO

Open work on the site, as a single list ordered by urgency, most urgent
first. Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains
how to manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

1. **Fix the broken link to `/about/`.**
   - `hugo/content/stl-book.md` says "By [Robin Bate Boerop](/about/)",
     but the site has no `/about/` page, so the link returns 404.
   - Point it at the home page (`/`), which is the page about Robin, or
     add a redirect from `/about/` in `netlify.toml`.

2. **Write a description for "A New Beginning".**
   - Add a `description` to the front matter of
     `hugo/content/blog/a-new-daily-blog.md`.
   - It is the only published blog post without one, so it has no
     description `<meta>`, an empty summary on the Blog page, and an empty
     `<description>` in the Blog's RSS feed. It is also the newest post,
     so it heads both the Blog page and the feed.

3. **Stop publishing empty sections.**
   - Every post in Daily and Workout is a draft, yet `/daily/` and
     `/workout/` are published as empty list pages, and both are listed
     in `sitemap.xml`.
   - Either remove them from the build until they have published posts
     (for example with `build` options in a `_index.md` for each
     section), or delete the sections.

4. **Give the 404 page a heading and a way back.**
   - In `404.html`, use an `h1` such as "Page not found", a `<p>` for the
     message, and a link to the home page. At present the page is a bare
     sentence inside an `article`.
   - Its `<title>` is now "404 Page not found | robinbb", which Hugo
     generates; change it only if a different wording is wanted.
   - Remove the `define "header"` block, which only repeats what
     `baseof.html` already does.

5. **Replace the dead link to the Gallup Q12 report.**
   - `https://news.gallup.com/reports/191489/q12-meta-analysis-report-2016.aspx`
     returns 404.
   - It is cited in `blog/motivating-engagement.md` and
     `blog/leadership-references.md`.
   - Replace it with the current location of the report, or an archived
     copy.

6. **Replace or remove the dead link to BlueJeans.**
   - `https://www.bluejeans.com/` no longer resolves; the BlueJeans
     service has been discontinued.
   - It is listed in `blog/wfh-essentials-cheat-sheet.md`.

7. **Check by hand the external links that refused an automated check.**
   - About a dozen links returned 403 or 429, or timed out, which is
     common for sites that block robots: Forbes, the New York Times,
     YouTube, Business Wire, Inc., Investopedia, the Harvard Business
     School, Skills Matter, VentureBeat, the San Jose Business Journal,
     `doi.org` and Tumblr.
   - Open each in a browser, and replace only those that are really gone.

8. **Avoid a double redirect for `/meet`.**
   - `/meet` redirects to `/contact`, which Netlify then redirects to
     `/contact/`. Change the target in `netlify.toml` to `/contact/`.

9. **Rebuild the post summaries as a list of articles.**
   - In `partials/summary.html` and the templates that loop over it
     (`partials/list-content.html`, `_default/taxonomy.html`,
     `_default/terms.html`), replace the three nested `div`s with
     `<ul>` / `<li><article>`.
   - Remove `id="partials-summary-div-summary"`, which is repeated on
     every summary and so makes the pages invalid HTML.
   - Remove the nonstandard `x-class` attribute.
   - Show the post's date in a `<time datetime="…">` element.
   - Omit the `<p>` when a post has no description, rather than emitting
     an empty `<p></p>`.

10. **Rewrite the tag index (`/tags/`).**
    - In `_default/terms.html`, the heading "Taxonomy Terms" comes after
      the content it introduces, and the tag list sits outside the
      `article` in a `div > section`.
    - Each tag gets an `h2` followed by a full summary of every post with
      that tag: more than 150 headings, with posts repeated many times.
    - Replace it with `<h1>Tags</h1>` and a `<ul>` of tag links, each with
      its post count (`{{ .Count }}`).

11. **Fix the tag pages (for example `/tags/leadership/`).**
    - Make the title an `h1` rather than an `h2`, and then make the
      summary titles `h2`s, as on the list pages (pass `"level" 2` to
      `partials/summary.html`).
    - Use the new summary markup (see "Rebuild the post summaries as a
      list of articles").
    - Rename `_default/taxonomy.html` to `_default/term.html`, which is
      the name current Hugo uses for a single tag's page, and check that
      the lookup still resolves.
    - Remove the tags from `hugo/content/blog/_index.md`, which make the
      Blog index itself appear as a post under those tags.

12. **Correct the heading levels inside blog posts.**
    - Post headings in Markdown start at `###`, so each post jumps from
      `h1` to `h3`.
    - Change the top level of headings within posts to `##`, and shift the
      lower levels to match.
    - Check the other pages under `hugo/content/` for the same problem.

13. **Give the parts of a blog post their proper elements.**
    - In `blog/single.html`, make the tag list the article's `<footer>`,
      or a `<nav aria-label="Tags">`, instead of `div#default-single-tags`.
    - In `partials/menu-contextual.html`, make the related-posts list an
      `<aside>` with a heading such as "Related posts", and place it after
      the `article`, since it is not part of the post.
    - Make the table of contents a `<nav aria-label="Contents">` instead
      of a `div`.
    - Give the featured image an `alt` attribute (from a front-matter
      parameter, or `alt=""` if it is decorative).
    - Remove the " - " separators written into the reading-time and
      word-count `span`s; draw them with CSS if wanted.

14. **Write the other missing descriptions.**
    - A page without a `description` in its front matter has no
      description `<meta>` at all. These published pages ought to have
      one:
      - `hugo/content/contact.md` ("Contact Robin").
      - The Daily and Workout sections, which have no `_index.md` and so
        no description, if they are kept (see "Stop publishing empty
        sections").
      - Optionally, the tag index (`/tags/`), which would need a
        `hugo/content/tags/_index.md`. Individual tag pages are
        deliberately left without descriptions.
    - Every draft also needs one before it is published. At present, 18
      drafts have none: 7 in `blog/`, all 8 in `daily/` and all 3 in
      `workout/`.

15. **Remove stray whitespace from the `<body>`.**
    - Apply the whitespace rule in `AGENTS.md`, which the `<head>` and the
      list pages already follow, to every template and partial that
      generates the `<body>`: one tag per line, consistently indented,
      with no blank or whitespace-only lines.
    - At present, a third or more of the `<body>` lines are blank on most
      pages: for example, 30 of 96 on the home page, 47 of 203 on "On
      Trust" and 382 of 1,955 on the tag index.
    - Decide whether to keep the current style of one attribute per line
      with the closing `>` on the following line (as in `<body`, `<main`
      and `<article`), or to put each opening tag on a single line.
    - Doing this before the other `<body>` items keeps their diffs small;
      otherwise, clean up each template as it is changed for another item.

16. **Tidy `robots.txt`.**
    - `hugo/layouts/robots.txt` emits stray blank lines and an indented
      `Disallow:` line, and its comment describes the template rather than
      the site.
    - Add `Sitemap: https://robinbb.com/sitemap.xml`, so that crawlers
      find the sitemap.

17. **Consider real redirects for Hugo's alias pages.**
    - Aliases such as `/post/74880055672/our-tech-startup-was-acquired/`
      and `/blog/page/1/` are served as pages with a
      `<meta http-equiv="refresh">` and status 200.
    - Redirects in `netlify.toml` (status 301) would be cleaner for
      browsers and search engines.

18. **Wrap the pagination in a `nav`.**
    - In `partials/list-content.html`, put the re-indented output of
      Hugo's built-in `pagination.html` inside
      `<nav aria-label="Pagination">…</nav>`.

19. **Fix the empty header on the home page.**
    - In `partials/site-header.html`, the home page's `header` contains
      only a spacer `div` with `&nbsp;`, which gives screen readers an
      empty banner landmark.
    - Either show the site nav on the home page as well, or omit the
      header there and create the space with CSS.

20. **Remove redundant ARIA roles.**
    - Remove `role="main"` (`_default/baseof.html`), `role="navigation"`
      (`partials/site-nav.html`) and `role="contentinfo"`
      (`partials/site-footer.html`); the elements already have these
      roles.

21. **Remove unused IDs.**
    - Almost every element carries an ID, such as `default-single-article`
      or `site-header-nav-wrapper`, left over from the Ananke theme.
    - Only `#default-single-content-wrapper` is used by the CSS
      (`hugo/theme-src/css/`). Remove the others, then rebuild the theme
      and check that nothing changes.

22. **Simplify the footer.**
    - In `partials/site-footer.html`, mark up the copyright line as
      `<p><small>…</small></p>` instead of a bare `div`.
    - In `partials/social-follow.html`, give each link a single accessible
      name, such as "LinkedIn (opens in a new window)": drop the `title`
      attributes that repeat it, and fix the doubled em-dash ("——") in the
      current labels.

23. **Replace other leftover markup.**
    - In `partials/list-content.html`, the `<section>` around `.Content`
      has no heading; make it a `div`.
    - Remove `partials/i18nlist.html`, which nothing uses.
    - Remove the empty `partials/site-scripts.html`, together with the
      `scripts` block in `_default/baseof.html` that includes it.
