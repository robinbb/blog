# TODO

Open work on the site, as a single list ordered by urgency, most urgent
first. Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains
how to manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

1. **Check by hand the external links that refused an automated check.**
   - About a dozen links returned 403 or 429, or timed out, which is
     common for sites that block robots: Forbes, the New York Times,
     YouTube, Business Wire, Inc., Investopedia, the Harvard Business
     School, Skills Matter, VentureBeat, the San Jose Business Journal,
     `doi.org` and Tumblr.
   - Open each in a browser, and replace only those that are really gone.

2. **Avoid a double redirect for `/meet`.**
   - `/meet` redirects to `/contact`, which Netlify then redirects to
     `/contact/`. Change the target in `netlify.toml` to `/contact/`.

3. **Rebuild the post summaries as a list of articles.**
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

4. **Rewrite the tag index (`/tags/`).**
   - In `_default/terms.html`, the heading "Taxonomy Terms" comes after
     the content it introduces, and the tag list sits outside the
     `article` in a `div > section`.
   - Each tag gets an `h2` followed by a full summary of every post with
     that tag: more than 150 headings, with posts repeated many times.
   - Replace it with `<h1>Tags</h1>` and a `<ul>` of tag links, each with
     its post count (`{{ .Count }}`).

5. **Fix the tag pages (for example `/tags/leadership/`).**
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

6. **Correct the heading levels inside blog posts.**
   - Post headings in Markdown start at `###`, so each post jumps from
     `h1` to `h3`.
   - Change the top level of headings within posts to `##`, and shift the
     lower levels to match.
   - Check the other pages under `hugo/content/` for the same problem.

7. **Give the parts of a blog post their proper elements.**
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

8. **Write the other missing descriptions.**
   - A page without a `description` in its front matter has no
     description `<meta>` at all. These published pages ought to have
     one:
     - `hugo/content/contact.md` ("Contact Robin").
     - The Daily and Workout sections, which have no `_index.md` and so
       no description. Each would need a `_index.md` in its directory.
     - Optionally, the tag index (`/tags/`), which would need a
       `hugo/content/tags/_index.md`. Individual tag pages are
       deliberately left without descriptions.
   - Every draft also needs one before it is published. At present, 18
     drafts have none: 7 in `blog/`, all 8 in `daily/` and all 3 in
     `workout/`.

9. **Write a new article, or revise "Motivating Engagement", using
   Gallup's current Q12 data.**
   - "Motivating Engagement" (`hugo/content/blog/motivating-engagement.md`)
     draws on Gallup's 2016 Q12 meta-analysis: 82,000 business units and
     1.8 million employees, with the differences in outcomes between the
     top and bottom quartiles for engagement.
   - Gallup has since published newer editions. The current one, the
     11th, is at
     `https://www.gallup.com/workplace/321725/gallup-q12-meta-analysis-report.aspx`
     and draws on data from nearly 64 million respondents.
   - Either update the post's figures and links to the current edition,
     or keep the post as a record of the 2016 findings and write a new
     article on the current data, linking the two.

10. **Write a new post revisiting remote work.**
    - "Work-From-Home Essentials Cheat Sheet" was written in 2020 for teams
      moving home in a hurry, and was updated on 2026-12-16 only to
      replace outdated tools and reorganise the checklist.
    - A new post would revisit the topic and address what the cheat sheet
      leaves out:
      - Security: a password manager, multi-factor authentication, and
        managed or encrypted devices.
      - A shared place for written documentation, such as a wiki or
        Notion, on which asynchronous work depends.
      - Agreed working hours, and conventions for teams that span time
        zones.
      - A budget for home-office equipment and ergonomics.
      - Deliberate team rituals for social connection, since remote teams
        lose chance contact, and with it some of the trust between
        colleagues.
    - Link the new post from the cheat sheet, and the cheat sheet from the
      new post.

11. **Record the update to "Install Nix on macOS Catalina" with
    `lastmod`.**
    - The post (`hugo/content/blog/install-nix-on-macos-catalina.md`)
      marks its update with a line written into the text, "**Updated on:
      18 Nov 2020**".
    - Replace that line with `lastmod: "2020-11-18"` and an `update_note`
      in the front matter, so that the post template shows the update like
      any other (see "Updating Posts" in `AGENTS.md`).

12. **Remove stray whitespace from the `<body>`.**
    - Apply the whitespace rule in `AGENTS.md` to the remaining templates
      and partials that generate the `<body>`: one tag per line,
      consistently indented, with no blank or whitespace-only lines.
    - The `<head>`, the `<main>` of list pages and blog posts, and the 404
      page already follow it. What remains is mainly `_default/baseof.html`
      (the `<body>` itself), the site header and nav, the footer and its
      social links, `partials/single-content.html`, and the tag templates
      (`_default/taxonomy.html` and `_default/terms.html`).
    - At present, about 30 lines of the `<body>` are still blank on every
      page, and many more on the tag index.
    - Decide whether to keep the current style of one attribute per line
      with the closing `>` on the following line (as in `<body`, `<main`
      and `<article`), or to put each opening tag on a single line.
    - Doing this before the other `<body>` items keeps their diffs small;
      otherwise, clean up each template as it is changed for another item.

13. **Tidy `robots.txt`.**
    - `hugo/layouts/robots.txt` emits stray blank lines and an indented
      `Disallow:` line, and its comment describes the template rather than
      the site.
    - Add `Sitemap: https://robinbb.com/sitemap.xml`, so that crawlers
      find the sitemap.

14. **Consider real redirects for Hugo's alias pages.**
    - Aliases such as `/post/74880055672/our-tech-startup-was-acquired/`
      and `/blog/page/1/` are served as pages with a
      `<meta http-equiv="refresh">` and status 200.
    - Redirects in `netlify.toml` (status 301) would be cleaner for
      browsers and search engines.

15. **Wrap the pagination in a `nav`.**
    - In `partials/list-content.html`, put the re-indented output of
      Hugo's built-in `pagination.html` inside
      `<nav aria-label="Pagination">…</nav>`.

16. **Fix the empty header on the home page.**
    - In `partials/site-header.html`, the home page's `header` contains
      only a spacer `div` with `&nbsp;`, which gives screen readers an
      empty banner landmark.
    - Either show the site nav on the home page as well, or omit the
      header there and create the space with CSS.

17. **Remove redundant ARIA roles.**
    - Remove `role="main"` (`_default/baseof.html`), `role="navigation"`
      (`partials/site-nav.html`) and `role="contentinfo"`
      (`partials/site-footer.html`); the elements already have these
      roles.

18. **Remove unused IDs.**
    - Almost every element carries an ID, such as `default-single-article`
      or `site-header-nav-wrapper`, left over from the Ananke theme.
    - Only `#default-single-content-wrapper` is used by the CSS
      (`hugo/theme-src/css/`). Remove the others, then rebuild the theme
      and check that nothing changes.

19. **Simplify the footer.**
    - In `partials/site-footer.html`, mark up the copyright line as
      `<p><small>…</small></p>` instead of a bare `div`.
    - In `partials/social-follow.html`, give each link a single accessible
      name, such as "LinkedIn (opens in a new window)": drop the `title`
      attributes that repeat it, and fix the doubled em-dash ("——") in the
      current labels.

20. **Replace other leftover markup.**
    - In `partials/list-content.html`, the `<section>` around `.Content`
      has no heading; make it a `div`.
    - Remove `partials/i18nlist.html`, which nothing uses.
    - Remove the empty `partials/site-scripts.html`, together with the
      `scripts` block in `_default/baseof.html` that includes it.
