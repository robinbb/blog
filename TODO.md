# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

The items below came from a review of the site's search engine
optimisation (SEO) on 2026-12-17. Each is a question to consider before
anything is changed.

1. **Consider the home page's title and description.**
   - The home page (`hugo/content/_index.md`) has the title "Robin Bate
     Boerop | robinbb", which serves searches for Robin's name but says
     nothing of Robin's work.
   - Its description, "About Robin Bate Boerop - Global Software
     Leadership Consultant", is left over from the old About page: it
     begins with "About", and disagrees with the page's own subtitle,
     "Software Team Leadership Consultant".
   - The page has only 46 words. Longer content would be Writings work.

2. **Consider the internal links between pages.**
   - The site nav holds only the "robinbb" link to the home page. The
     Blog is reached only through Results ("Explore my professional
     work →"). The Contact page, the tag index, Dailies and Workouts
     are linked from no page; search engines find them only through the
     sitemap, and judge a page's importance partly by the links to it.
   - Five posts are linked from no other post: "Our Tech Startup Was
     Acquired" (`userevents-acquisition`), "Mission Defines Success",
     "A New Beginning" (`a-new-daily-blog`), "Code Is Not An Asset" and
     "What is Nix?".
   - Navigation was rejected in an earlier structural review; this
     item asks whether search engines change that decision. Two links
     in the footer, "Blog" and "Contact", would do much of the good.

3. **Consider `Person` structured data for searches for Robin's name.**
   - The home page has only `WebSite` structured data, with a bare
     author name (`hugo/layouts/partials/structured-data.html`).
   - A `ProfilePage` whose subject is a `Person`, with a job title, a
     photograph and `sameAs` links to the profiles that the footer
     already lists (LinkedIn, GitHub, X, Instagram), is what Google uses
     for a profile in its results. It needs a template change only.

4. **Consider the tag pages' place in search.**
   - There are 57 tag pages. 39 of them list a single post, and none
     has a description. All are indexable and in the sitemap, where
     they are 58 of its 92 addresses (with the tag index). Such thin
     pages compete with the posts and dilute the site's quality.
   - The home page has tags of its own (CTO, manager, leader,
     consultant, software, DevOps), so it is listed on those tag pages
     as though it were a post.
   - One option: `noindex, follow` on tag pages that list one post,
     with those pages left out of the sitemap, and a generated
     description for the rest.

5. **Consider the empty Dailies and Workouts pages' place in search.**
   - `/daily/` and `/workout/` have 17 and 12 words, yet are indexable
     and in the sitemap. "A New Beginning" (2024) announces Dailies
     that do not exist.
   - Robin chose to keep these pages in the structural review. For
     search engines, they could have `noindex` and be left out of the
     sitemap until they have content; the templates already support
     `sitemap_exclude`.

6. **Consider the duplicate addresses without a trailing slash.**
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

7. **Consider the site's freshness.**
   - 22 of the 24 posts date from 2020; the newest is from 2024. Search
     engines favour current content for many queries.
   - Only new writing can address this; see "Writings" below.

8. **Consider the minor points.**
   - Two descriptions run past what search results show (about 160
     characters): "Toxic Developers Destroy Productivity" (329) and
     "Your Dev Team Needs A Mission" (288). Several others are under 50
     characters, short to persuade a searcher.
   - `http://www.robinbb.com/` takes two redirects to reach
     `https://robinbb.com/`, rather than one.
   - No `Strict-Transport-Security` (HSTS) header is sent.

9. **Consider verifying the site with Google Search Console.**
   - None of the above can be measured from the outside. Google Search
     Console, and Bing Webmaster Tools, show which pages are indexed,
     the queries that bring visitors, and any crawl errors, and accept
     the sitemap. Only Robin can verify the domain.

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
