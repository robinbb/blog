# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

1. **Describe the images, and give them dimensions.**
   - The profile photograph (`/images/robinbb-profile-color.jpeg`) has
     the `alt` text "RBB" on the home, Interim CTO and Software Team
     Leadership pages (`hugo/content/_index.md`, `interim-cto.md` and
     `stl-book.md`). Describe it instead, for example "Photograph of
     Robin Bate Boerop".
   - None of the six images on the site has `width` and `height`
     attributes, so each page shifts as its images load. Add them, from
     the dimensions of the image files: in `blog/single.html` for the
     featured image, and in an image render hook for images in Markdown.

2. **Correct the feed.**
   - In `_default/rss.xml`, write `managingEditor` and `author` as
     `me@robinbb.com (Robin Bate Boerop)`, the form that RSS 2.0
     expects.
   - Remove the whitespace-only line in the `channel`, and start the
     first `<item>` on a line of its own.
   - Advertise the Blog's feed on blog posts too, with a
     `<link rel="alternate" type="application/rss+xml">`. At present
     only the home page and the Blog's list pages do.

3. **Tidy the sitemap.**
   - `_default/sitemap.xml` emits whitespace-only lines (93 at present),
     against the whitespace rule in `AGENTS.md`, and declares an `xhtml`
     namespace that it never uses.

4. **Omit the empty content section from list pages.**
   - `partials/list-content.html` emits
     `<section id="default-list-section-content">` on every list page,
     but none of them (Blog, Daily and Workout) has content to put in it.
   - Emit it only when the page has content, and as a `div`, since it has
     no heading.

5. **Record the update to "Install Nix on macOS Catalina" with
   `lastmod`.**
   - The post (`hugo/content/blog/install-nix-on-macos-catalina.md`)
     marks its update with a line written into the text, "**Updated on:
     18 Nov 2020**".
   - Replace that line with `lastmod: "2020-11-18"` and an `update_note`
     in the front matter, so that the post template shows the update like
     any other (see "Updating Posts" in `AGENTS.md`).

6. **Remove stray whitespace from the `<body>`.**
   - Apply the whitespace rule in `AGENTS.md` to the remaining templates
     and partials that generate the `<body>`: one tag per line,
     consistently indented, with no blank or whitespace-only lines.
   - The `<head>`, the `<main>` of list pages and blog posts, and the 404
     page already follow it. What remains is mainly `_default/baseof.html`
     (the `<body>` itself), the site header and nav, the footer and its
     social links, and `partials/single-content.html`.
   - At present, about 30 lines of the `<body>` are still blank on every
     page.
   - Decide whether to keep the current style of one attribute per line
     with the closing `>` on the following line (as in `<body`, `<main`
     and `<article`), or to put each opening tag on a single line.
   - Doing this before the other `<body>` items keeps their diffs small;
     otherwise, clean up each template as it is changed for another item.

7. **Tidy `robots.txt`.**
   - `hugo/layouts/robots.txt` emits stray blank lines and an indented
     `Disallow:` line, and its comment describes the template rather than
     the site.
   - Add `Sitemap: https://robinbb.com/sitemap.xml`, so that crawlers
     find the sitemap.

8. **Consider real redirects for Hugo's alias pages.**
   - Aliases such as `/post/74880055672/our-tech-startup-was-acquired/`
     and `/blog/page/1/` are served as pages with a
     `<meta http-equiv="refresh">` and status 200.
   - Redirects in `netlify.toml` (status 301) would be cleaner for
     browsers and search engines.

9. **Wrap the pagination in a `nav`.**
   - In `partials/list-content.html`, put the re-indented output of
     Hugo's built-in `pagination.html` inside
     `<nav aria-label="Pagination">…</nav>`.

10. **Fix the empty header on the home page.**
    - In `partials/site-header.html`, the home page's `header` contains
      only a spacer `div` with `&nbsp;`, which gives screen readers an
      empty banner landmark.
    - Either show the site nav on the home page as well, or omit the
      header there and create the space with CSS.

11. **Remove redundant ARIA roles.**
    - Remove `role="main"` (`_default/baseof.html`), `role="navigation"`
      (`partials/site-nav.html`) and `role="contentinfo"`
      (`partials/site-footer.html`); the elements already have these
      roles.

12. **Remove unused IDs.**
    - Almost every element carries an ID, such as `default-single-article`
      or `site-header-nav-wrapper`, left over from the Ananke theme.
    - Only `#default-single-content-wrapper` is used by the CSS
      (`hugo/theme-src/css/`). Remove the others, then rebuild the theme
      and check that nothing changes.

13. **Simplify the footer.**
    - In `partials/site-footer.html`, mark up the copyright line as
      `<p><small>…</small></p>` instead of a bare `div`.
    - In `partials/social-follow.html`, give each link a single accessible
      name, such as "LinkedIn (opens in a new window)": drop the `title`
      attributes that repeat it, and fix the doubled em-dash ("——") in the
      current labels.

14. **Replace other leftover markup.**
    - Remove `partials/i18nlist.html`, which nothing uses.
    - Remove the empty `partials/site-scripts.html`, together with the
      `scripts` block in `_default/baseof.html` that includes it.

15. **Remove the duplicate titles from the drafts.**
    - Five drafts in `hugo/content/blog/` open with a level-1 heading
      that repeats their title: `a-standard-for-dev-environments.md`,
      `levels-of-leadership.md`, `managing-up.md`, `mission.md` and
      `remote-work.md`. Published, each would have two `h1`s.
    - Remove that heading from each, and start the post's own headings at
      `##` (`levels-of-leadership.md` has a `## References` already).
    - `mission.md` has no `title` in its front matter; move its heading
      there instead.

## Writings

1. **Write a new article, or revise "Motivating Engagement", using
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

2. **Write a new post revisiting remote work.**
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
