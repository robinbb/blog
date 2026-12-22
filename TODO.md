# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

"Consider verifying the site with Google Search Console" came from a
review of the site's search engine optimisation (SEO) on 2026-12-17.
"Launch the email newsletter for the Dailies" came from setting up
Buttondown on 2026-12-21. The other items came from a review of the site
on 2026-12-22. Items whose titles begin with "Consider" are questions to
decide before anything is changed.

1. **Launch the email newsletter for the Dailies.**
   - The Subscribe page (`hugo/content/subscribe.md`) holds the sign-up
     form, and the Dailies' feed dates each post at local midnight
     (`timeZone` in `hugo/config.toml`). What remains is at Buttondown,
     and in DNS.
   - Connect `https://robinbb.com/daily/index.xml` under Buttondown's
     Feeds: one email for each new item, creating a draft, with "skip old
     items" off. The existing Dailies should be shown as "irrelevant"; if
     any is offered for sending, stop and find out why.
   - Subscribe through the Subscribe page with Robin's own address, confirm,
     and read the first draft in light and in dark mode, in Gmail if
     possible.
   - Set the accent colour of the archive pages to `#2d80d2`, the
     emails' accent colour.
   - Before the first real send, put a postal address, such as a post
     office box, in the emails' footer.
   - After a few good drafts, switch the feed to send automatically,
     unless each email is still to be reviewed by hand.
   - Once the DNS transfer is complete, and no earlier than 2026-12-24,
     set up a managed sending domain, `mail.robinbb.com`, with the two
     `NS` records that Buttondown gives, and replies sent to
     `me@robinbb.com`.
   - Open and click tracking stay off. Reconsider open tracking, as an
     alarm for problems of delivery only, if the list grows into the
     hundreds.

2. **Make posts readable when printed.**
   - File: `hugo/assets/css/robinbb.css`.
   - Browsers leave out backgrounds when printing, but keep the colours
     of text. A post therefore prints, and saves as PDF, as pale tan text
     (`#efd1b3`) on white, a contrast of about 1.5 to 1. This was found by
     printing a Daily to PDF from Chromium and reading the colours in the
     file.
   - Add rules for print (`@media print`): black text on white, dark
     links, and no site name, sign-up form, tags, Related posts or
     footer.

3. **Consider verifying the site with Google Search Console.**
   - How the site fares in search cannot be measured from the outside.
     Google Search Console, and Bing Webmaster Tools, show which pages are
     indexed, the queries that bring visitors, and any crawl errors, and
     accept the sitemap. Only Robin can verify the domain.

4. **Resize the two heaviest images.**
   - `hugo/static/images/the-wayfarer.jpeg`, the illustration of "The
     Wayfarer and the Broken Blade", is 600 KB and 1,401 × 736 pixels,
     but is shown at most 512 pixels wide (1,024 on screens of high
     density). Resize it to about 1,024 pixels wide, and recompress it.
   - `hugo/static/images/robinbb-books-background-1.jpeg`, the default
     image for previews on social sites (`images` in `hugo/config.toml`),
     is 1 MB and 3,905 × 1,623 pixels, a photograph from an iPhone 7.
     Social sites prefer about 1,200 × 630 pixels, and crop its wide
     shape. Make a version of that size.

5. **Proofread the published posts.**
   - "What Is A Software Build System?"
     (`hugo/content/daily/2026-12-18-what-is-a-software-build-system.md`)
     has "as whole" for "as a whole".
   - Read the other published posts for errors of the same kind: grammar
     and slips, not style. Fix them in place, with no notice, as
     `AGENTS.md` allows for small fixes.

6. **Improve the site on phones' home screens.**
   - Add an `apple-touch-icon`, a PNG of 180 × 180 pixels, in
     `hugo/layouts/partials/site-favicon.html`. Without one, an iPhone
     bookmark or home-screen shortcut shows a generic letter. Robin is to
     choose the image: the granola icon, or another.
   - Add `color-scheme: dark` to `:root` in `hugo/assets/css/robinbb.css`,
     so that browsers draw scrollbars and form autofill to match the dark
     page.

7. **Put space between a post's date and its featured image.**
   - File: `hugo/layouts/blog/single.html`. The date sits directly on top
     of the image, as on "The Wayfarer and the Broken Blade".

8. **Consider one rule for capitalising titles.**
   - Some titles capitalise short words ("What Is A Software Build
     System?", "Code Is Not An Asset", "Stories From The Real World");
     others do not ("What is Nix?", "Communication for Leaders", "They
     Don't Have to Like You").
   - Robin is to choose the rule: for example, title case with articles,
     short conjunctions and short prepositions in lower case. Then apply
     it to every title. Changing a title does not change its address.

9. **Consider putting the spare space of short pages above the footer.**
   - File: `hugo/layouts/_default/baseof.html`. The body is a flex column
     that spreads the header, the content and the footer over the height
     of the window. A page shorter than the window therefore has empty
     space above its heading as well as below its text. It shows most on
     the Contact and 404 pages, and on the home page on a tall screen.
   - Letting `<main>` grow (`flex-auto`) would put all the spare space
     above the footer. This changes every page; Robin left it as it is on
     2026-12-22.

10. **Consider keeping the descriptions of list pages to the column's
    width.**
    - File: `hugo/layouts/partials/list-content.html`. On a laptop, the
      description beneath the heading of the Blog and Dailies pages spans
      the window, while the list beneath it is one narrow column.

11. **Consider grouping the Dailies by month.**
    - Once there are several months of Dailies, a heading for each month
      on the Dailies page could help readers to find their way. With a few
      weeks of Dailies, it would add structure without benefit.

## Writings

1. **Write a post announcing the email newsletter.**
   - Once "Launch the email newsletter for the Dailies" has been tested,
     announce the newsletter, perhaps in a Daily of its own, and say how
     to subscribe.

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
