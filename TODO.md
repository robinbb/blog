# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.

1. **Verify the site with Google Search Console.**
   - How the site fares in search cannot be measured from the outside.
     Google Search Console, and Bing Webmaster Tools, show which pages are
     indexed, the queries that bring visitors, and any crawl errors, and
     accept the sitemap. Only Robin can verify the domain.
   - Do it soon: Search Console may collect little or no data from before
     a site is added.
   - Verify the domain, such as with a DNS TXT record, and then submit
     `https://robinbb.com/sitemap.xml`. Bing Webmaster Tools can import
     the site from Google.

2. **Make `./lint` reject the template's placeholders.**
   - A post copied from `hugo/content/daily/template.md` that still has
     the title "Short line" or the description "Few sentences" passes
     `./lint`, and so could be published by mistake.
   - In `front_matter`, in `tools/lib/lint_checks.rb`, report an error for
     either placeholder in a page that is not a draft. Read them from the
     template, so that the check follows any change to it.
   - Test the check against a post that still has the placeholders. Then
     correct "Writing a Daily" in `AGENTS.md`, which says that `./lint`
     does not notice them, and the list of checks in `README.md`.

3. **Select a better default image for social previews.**
   - Pages without an image of their own, which are most of them, use
     `images` in `hugo/config.toml`. For now, that is
     `robinbb-books-social-preview.jpeg`, a crop of a photograph of
     Robin's books.
   - Robin is to choose a replacement, such as a larger portrait: the
     present one, `robinbb-profile-color.jpeg`, is only 250 × 313 pixels.
     Make it 1,200 × 630 pixels, the size that social sites prefer.

4. **Improve the site on phones' home screens.**
   - Add an `apple-touch-icon`, a PNG of 180 × 180 pixels, in
     `hugo/layouts/partials/site-favicon.html`. Without one, an iPhone
     bookmark or home-screen shortcut shows a generic letter. Robin is to
     choose the image: the granola icon, or another.

5. **Consider grouping the Dailies by month.**
   - Once there are several months of Dailies, a heading for each month
     on the Dailies page could help readers to find their way. With a few
     weeks of Dailies, it would add structure without benefit.

## Writings

1. **Revise "Motivating Psychological Safety" for Google's changed stance.**
   - The post (`hugo/content/blog/motivating-psychological-safety.md`)
     relies on Google's Project Aristotle. Google still publishes its
     guide, and still lists psychological safety first of five dynamics "in
     order of importance", but has softened its emphasis:
     - The statement that the post quotes, that psychological safety "was
       by far the most important", is gone. It was still there in January
       2022, and was gone by February 2026.
     - Benefits once credited to "higher psychological safety", such as
       lower attrition, are now credited to "a stronger team culture".
     - The download "Manager Actions for Psychological Safety" was dropped
       between February 2026 and December 2026.
     - A new editor's note says that "the core insights remain relevant".
       Google gives no reason for the changes.
   - Correct "The site says", which introduces the quotation. The page that
     contained it is archived at
     `https://web.archive.org/web/20220124050654/https://rework.withgoogle.com/guides/understanding-team-effectiveness/steps/foster-psychological-safety/`.
   - Replace the links to three pages that Google has removed. They return
     status 200, so `./check` does not report them.
     - "1st position on a 5-item list": link to
       `https://rework.withgoogle.com/intl/en/guides/understand-team-effectiveness#identify-dynamics-of-effective-teams`.
     - "Tool: Foster psychological safety", under "Learn More": remove it,
       or link to the archived page above.
     - "Why psychological safety matters and what to do about it": link to
       `https://web.archive.org/web/20220123222315/https://rework.withgoogle.com/blog/how-to-foster-psychological-safety/`,
       after checking its text.
   - This is a substantive update, so set `lastmod` and `update_note`.

2. **Write a new article, or revise "Motivating Engagement", using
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

3. **Write a new post revisiting remote work.**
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
