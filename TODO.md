# TODO

Open work on the site, as a list ordered by urgency, most urgent first,
followed by "Writings": the new pages and posts that Robin is to write.
Completed items are moved to `CHANGELOG.md`; `AGENTS.md` explains how to
manage both files.

Templates are under `hugo/layouts/`. Items about HTML structure ignore
styling and content. After each change, run `./build` and commit the
resulting changes to `public/` with it.

1. **Make code blocks stand out from the page.**
   - The highlighting background of code blocks (`#272822`, in
     `hugo/assets/css/syntax.css`) is almost the colour of the page
     (`#291f14`): the contrast between them is 1.09 to 1, so a block
     hardly shows as a box. The text inside is legible.
   - Mark the block with a border, or with a background clearly lighter
     than the page, in `hugo/assets/css/robinbb.css`. Only "Install Nix
     on macOS Catalina" has a code block at present.

2. **Restyle the pager to match the site.**
   - The pager on the Blog's pages (`hugo/layouts/partials/pager.html`,
     styled by the `.pagination` rules in `hugo/assets/css/robinbb.css`)
     shows white boxes with dark grey text: a light theme's look, and
     the only light element on the dark brown site.
   - Decide on colours that match the rest of the site, such as the
     link colour on the page's background, with the current page
     marked.

3. **Decide the colour of the social icons.**
   - The icons in the footer (`hugo/layouts/partials/social-follow.html`)
     are drawn in the link colour, `#b3d1ef`, and become lighter on
     hover. Ananke's stylesheet once meant them to be grey, with each
     network's own colour on hover, but those rules never took effect
     and were removed on 2026-12-17.
   - Either keep the link colour, which needs no change, or choose
     other colours. The networks' own colours have poor contrast on
     the dark brown background: LinkedIn's blue reaches only 3.3 to 1.

4. **Replace Tachyons with a small stylesheet of the site's own.**
   - `hugo/assets/css/tachyons-4.12.0.min.css` is 13.1 KB of the
     stylesheet's 16.9 KB compressed, but the pages use only 66 of its
     2,073 classes. Version 4.12.0, from 2020, is its last release, so
     there is no upgrade to make.
   - Visitors download the stylesheet once, before the first page can
     render; after that their browsers keep it. Replacing Tachyons
     would save about 12 KB on a first visit, and leave a stylesheet
     that can be read in full.
   - The replacement must keep the classes in use and the parts of
     Tachyons' built-in reset (normalize.css) on which the pages rely.
     Compare the computed styles of the pages before and after, as was
     done when Ananke's rules were removed.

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
