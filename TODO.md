# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

Most of the items below came from a review of the site's search engine
optimisation (SEO) on 2026-12-17. Each is a question to consider before
anything is changed.

1. **Consider the rest of the internal links between pages.**
   - The footer of every page now links to the Blog, the Dailies and
     the Contact page. Robin means to add Workouts (once republished)
     and Subscribe to it later, as entries in the "footer" menu in
     `hugo/config.toml`.
   - Four posts are linked from the text of no other post, only from
     the Blog's list, their tags and the feed: "Our Tech Startup Was
     Acquired" (`userevents-acquisition`, linked also from the Interim
     CTO page), "Mission Defines Success", "Code Is Not An Asset" and
     "What is Nix?". Three are on the Blog's second and third pages.
     Links to them from related posts would be editorial work, for
     Robin. Candidates: "Install Nix on macOS Catalina" to "What is
     Nix?"; "Your Dev Team Needs A Mission" and "Mission Defines
     Success" to each other; the Results page to "Our Tech Startup Was
     Acquired".

2. **Consider the duplicate addresses without a trailing slash.**
   - `/blog/trust` and `/index.html`, for example, return their pages
     with status 200 rather than redirecting to `/blog/trust/` and `/`.
     This followed from turning off Netlify's Pretty URLs (to stop its
     rewriting of the slide decks' links): with it off, Netlify adds no
     slash, and its redirect rules cannot add one, as they would loop.
   - The canonical links already name the right address, so the harm
     is small.
   - The clean fix: move the two slide decks in `public/slides/` to
     folder form (`/slides/…/index.html`), with redirects from their
     old addresses, and turn Pretty URLs back on in `netlify.toml`.
     Then compare the deployed site with `public/` byte for byte, as
     before.

3. **Consider the site's freshness.**
   - 22 of the 24 posts date from 2020; the newest is from 2024. Search
     engines favour current content for many queries.
   - Only new writing can address this; see "Writings" below.

4. **Consider the minor points.**
   - Two descriptions run past what search results show (about 160
     characters): "Toxic Developers Destroy Productivity" (329) and
     "Your Dev Team Needs A Mission" (288). Several others are under 50
     characters, short to persuade a searcher. `./lint` lists every
     description outside 70–155 characters, and every title over 60, as
     warnings.
   - `http://www.robinbb.com/` takes two redirects to reach
     `https://robinbb.com/`, rather than one. `./check` allows this.
   - No `Strict-Transport-Security` (HSTS) header is sent.

5. **Consider verifying the site with Google Search Console.**
   - None of the above can be measured from the outside. Google Search
     Console, and Bing Webmaster Tools, show which pages are indexed,
     the queries that bring visitors, and any crawl errors, and accept
     the sitemap. Only Robin can verify the domain.

6. **Remove the unused templates.**
   - `./lint` passes on Hugo's report of 17 templates in `hugo/layouts/`
     that it never uses: `_default/index.html`, `_default/section.html`,
     `_default/term.html`, `_default/terms.html`,
     `partials/new-window-icon.html`, ten icons in `partials/svg/` for
     networks the site does not link, and `LICENSE.md`.
   - The report is wrong at least for `_default/term.html`, which draws
     every tag page: editing it on 2026-12-18 changed all 36 of them.
     `_default/terms.html` appears to draw the tag index. Before
     removing any template, edit it, rebuild, and see whether
     `public/` changes.
   - `LICENSE.md` is the Ananke theme's licence. It should stay in the
     repository while templates derived from Ananke remain, but could
     move out of `hugo/layouts/`.
   - Check each template before removing it: an icon may be wanted if
     the site comes to link another profile.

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
