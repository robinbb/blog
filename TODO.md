# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

1. **Fix the invalid and inconsistent links in the content.**
   - `hugo/content/interim-cto.md` has an `alt` attribute on an `<a>`,
     which is invalid HTML. Remove it.
   - `hugo/content/talks.md`, `interim-cto.md` and
     `blog/userevents-acquisition.md` open some links in a new window
     with `target="_blank"`, without `rel="noopener"` and without
     telling the reader, unlike the footer's links. Remove the
     `target="_blank"`, so that readers choose for themselves.

2. **Give the Blog's later pages their own titles.**
   - `/blog/page/2/` and `/blog/page/3/` have the same `<title>`, `h1`
     and description as `/blog/`. Search engines see three pages with
     one title, and a screen-reader user cannot tell them apart.
   - Add the page number to the `<title>` of every page after the
     first, such as "Robin Bate Boerop's Blog, Page 2 | robinbb", and
     consider adding it to the `h1` too (`_default/baseof.html`,
     `partials/list-content.html`).

3. **Serve the fonts from the site itself.**
   - `partials/head-additions.html` loads Audiowide, Lora, PT Sans
     Narrow and Roboto Mono from Google Fonts, so every visitor's
     browser contacts Google.
   - The fonts are open source. Download the `woff2` files of the
     styles in use into `hugo/static/`, declare them with `@font-face`
     in `hugo/theme-src/css/robinbb.css`, and remove the links to
     Google, including the `preconnect`.
   - Check each font's license (the SIL Open Font License or Apache
     2.0) and keep a copy with the files.

4. **Replace the orphaned Schema.org tags.**
   - Hugo's `schema.html`, included in `_default/baseof.html`, writes
     `<meta itemprop="…">` tags into the `<head>`, such as `name`,
     `datePublished` and `wordCount`. Without an `itemscope` they
     belong to no item, so search engines ignore them.
   - Replace them with a JSON-LD block of the site's own: a
     `BlogPosting` on posts, with the headline, dates, description,
     author and image, and perhaps a `WebSite` on the home page. Or
     remove them.

5. **Correct the Twitter card type.**
   - Hugo's `twitter_cards.html` sets `twitter:card` to
     `summary_large_image`, which wants a wide image, but the only
     image is the 250×313 portrait, which would be cropped badly.
   - Use `summary` instead, which suits a square or portrait image.
     This means writing the site's own template instead of Hugo's.

6. **Remove the `article` around list pages.**
   - On the Blog, Dailies, Workouts, tag pages and the tag index
     (`partials/list-content.html`, `_default/term.html`,
     `_default/terms.html`), an `<article>` holds the whole page. A
     list of posts is not one self-contained composition; the posts
     within it are rightly `article`s.
   - Put the page's `<header>` and list directly in `<main>`, moving
     the `article`'s classes to a `div` if the layout needs them.

7. **Tidy the templates.**
   - Mark up dates with the date alone, as `datetime="2020-11-25"`,
     instead of `2020-11-25T00:00:00Z`: no time of day is known
     (`partials/summary.html`, `blog/single.html`).
   - Remove the wrapper `div` inside the site header
     (`partials/site-header.html`), whose only class is `pb0`.
   - Move the classes of the `div` around the related posts' `aside`
     (`blog/single.html`) to the `aside`, and remove the `div`.
   - Make the footer's social links a `<ul>`
     (`partials/social-follow.html`, `partials/site-footer.html`).
   - Put the 404 page's `h1` in a `<header>`, as on every other page
     (`404.html`).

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
