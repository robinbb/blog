# Change Log

Completed items from `TODO.md`, newest first, with what changed and why.
`AGENTS.md` explains how to manage this file.

## 2026-12-27

- **Made a photograph of books the default image for social previews.**
  - Pages without an image of their own now show
    `robinbb-books-social-preview.jpeg` when shared, instead of Robin's
    portrait, which at 250 × 313 pixels was too small for a large preview.
    The new image is a crop of `robinbb-books-background-1.jpeg`, at 1,200
    × 630 pixels. The original stays in `hugo/static/images/`.
  - The structured data on the home page took the author's photograph from
    the same setting. It now has its own, `author_image` in
    `hugo/config.toml`, and still shows the portrait.
  - Robin chose this for now. The new item "Select a better default image
    for social previews" replaces "Decide on the default image for social
    previews".

- **Told browsers that the site is dark.**
  - `color-scheme: dark` in `hugo/assets/css/robinbb.css` has browsers
    draw their own parts, such as scrollbars and form autofill, to match
    the dark page. Print, which is black on white, sets it to `light`.
  - This was part of "Improve the site on phones' home screens". The icon
    remains to be done.

- **Resized the illustration of "The Wayfarer and the Broken Blade".**
  - `hugo/static/images/the-wayfarer.jpeg` went from 1,401 × 736 pixels
    and 600 KB to 1,024 × 538 pixels and 164 KB. It is shown at most 512
    pixels wide, so it stays sharp on screens of high density. The
    original is in the Git history.
  - This was part of "Resize the two heaviest images". The other image,
    `robinbb-books-background-1.jpeg`, turned out not to be the default for
    social previews, as the item said: it is second in the list, and no
    page uses it. The new item "Decide on the default image for social
    previews" replaces that part.

## 2026-12-26

- **Closed "Send new subscribers to a thank-you page", with no page
  added.**
  - Robin decided against a thank-you page. Subscribing works without one:
    Buttondown shows its own pages after the form is submitted and after
    the address is confirmed, and emails the link for confirming.
  - If this is reconsidered, Buttondown has a setting for each step:
    `subscription_redirect_url`, for after the form, and
    `subscription_confirmation_redirect_url`, for after confirming.

## 2026-12-25

- **Completed "Give the newsletter its own sending domain".**
  - The emails of the Dailies now come from `daily@mail.robinbb.com`. A
    subdomain keeps the newsletter's sending reputation largely apart from
    that of Robin's own email at `robinbb.com`.
  - Buttondown's manual setup was used, not the managed one that the item
    proposed. Robin added Buttondown's records under `mail` at Porkbun:
    `TXT` records for the signing key (DKIM), DMARC and Google, and a
    `CNAME` record for returned mail. Do not add the `NS` records of the
    managed setup as well: they would override these.
  - The manual setup leaves reply tracking off by default. In return, the
    records must be updated by hand if Buttondown changes the company that
    sends its email, which is now Postmark.
  - Buttondown verified the records, and a preview sent to Proton Mail
    passed SPF, DKIM and DMARC. It came from `me@mail.robinbb.com`; Robin
    then changed the name to `daily`, to tell it from
    `me@robinbb.com`.
  - Replies are set to go to `me@robinbb.com`. `mail.robinbb.com` receives
    no email, so a message written to `daily@mail.robinbb.com` is not
    delivered.

## 2026-12-22

- **Completed "Consider one rule for capitalising titles".**
  - Robin chose title case, with articles, short conjunctions and short
    prepositions in lower case. `AGENTS.md` now holds the rule, under
    "Updating Posts".
  - The titles of eight pages changed, three of them drafts, such as "What
    Is a Software Build System?", "Code Is Not an Asset" and "What Is
    Nix?". The Talks page's mention of "Stories from the Real World"
    changed to match. No address changed.
  - "Work From Home Era" was left alone: it is part of the name of the
    talk that the post accompanies. Headings within posts were not
    changed.

- **Completed "Consider keeping the descriptions of list pages to the
  column's width".**
  - On a wide window, the description beneath the heading of the Blog and
    Dailies pages spanned the window, over a list in one narrow column. It
    now has the list's width (`list-description` in
    `hugo/assets/css/robinbb.css`), as do the descriptions on the tag
    pages.

- **Completed "Proofread the published posts".**
  - Every published post of the Blog and the Dailies was read, and 28
    slips were fixed in 14 of them: misspellings, doubled or missing
    words, hyphens and grammar. They were fixed in place, with no notice.
  - Three were errors of fact: Frances Frei's surname was misspelt, in "On
    Trust" and "Leadership References", and "Essential Techniques for
    Leading Software Teams in the Work From Home Era" expanded ROWE as
    "results-oriented", not "results-only", work environment.
  - Matters of style were left as they were.

- **Completed "Put space between a post's date and its featured image".**
  - The date sat directly on top of the image, as on "The Wayfarer and the
    Broken Blade". The image now has the same margin above it as below it,
    1rem (`mv3` in place of `mb3`, in `hugo/layouts/blog/single.html`).
    Where a post has an "Updated" note between the two, the margins
    overlap rather than add up.

- **Completed "Make posts readable when printed".**
  - Posts printed, and saved as PDF, as pale tan text on white. Rules for
    print (`@media print` in `hugo/assets/css/robinbb.css`) now give black
    text on white, with dark blue links, and leave out the site's header
    and footer, the link to the Subscribe page and its form, the tags, the
    Related posts and the pager.
  - A post shows its author and address beneath its date when printed
    (`print-only` in `hugo/layouts/blog/single.html`), because the site's
    header, which names the site, is left out. A post with a byline of its
    own shows only the address.
  - Code is printed smaller than on screen, so that fewer lines wrap. In
    "Install Nix on macOS Catalina", a command had wrapped after the
    hyphen of `-mountpoint`, and so read wrongly.
  - Printing the address of each external link after its text was tried
    and rejected: Robin found it unnecessary, since the links in a PDF can
    still be followed. On paper, the addresses are not shown.
  - Checked by printing posts, a list and ordinary pages to PDF from
    Chrome.

- **Completed "Launch the email newsletter for the Dailies", but for its
  sending domain, and the writing "Write a post announcing the email
  newsletter".**
  - Robin connected `https://robinbb.com/daily/index.xml` under
    Buttondown's Feeds, making a draft for each new Daily, and tested it
    by subscribing with Robin's own address. The archive pages' accent
    colour is `#2d80d2`, the emails' own.
  - The emails' footer, in Buttondown's Settings → Email, says why the
    reader receives the email, links the Dailies' archive, invites
    replies (asking leave to quote them, as testimonials for the
    Subscribe page), and gives Robin's name and postal address, which
    CASL and CAN-SPAM require. It leaves the unsubscribe link to
    Buttondown's template.
  - The "Powered by Buttondown" credit was kept: removing it takes the
    Whitelabeling add-on, about US$79 a month, out of proportion for a
    new newsletter. Hiding it with CSS was rejected.
  - After the first drafts, Robin switched the feed to send each new
    Daily automatically, and checked that replies to the emails reach
    `me@robinbb.com`.
  - Open and click tracking are off, and stay off: Robin decided never to
    track readers, so the earlier note to reconsider open tracking for a
    larger list was dropped.
  - The announcement, "The Dailies, by Email", was published on
    2026-12-22.
  - The sending domain remains in `TODO.md`, as "Give the newsletter its
    own sending domain".

- **Completed "Give ordinary pages the posts' column width".**
  - The pages that are not posts or lists (the home page, Contact,
    Interim CTO, Results, Talks, Subscribe and the others) were 48rem wide
    (`mw7`), about 100 characters to a line of Lora on a laptop. They now
    have the posts' width, 34em (`measure-wide`), in
    `hugo/layouts/partials/single-content.html`, so that the whole site is
    one column. The unused `cf` (clearfix) went with the old width, since
    nothing in these pages floats.

- **Completed "Add feed links to the list pages", with a Subscribe
  page.**
  - The form for subscribing to the Dailies by email, which had stood at
    the end of each Daily and beneath the heading of the Dailies page,
    moved to a new Subscribe page (`hugo/content/subscribe.md`, at
    `/subscribe/`), by way of a shortcode (`subscribe-form`). In its
    place, a link reads "Receive Robin’s daily email newsletter →"
    (`hugo/layouts/partials/subscribe-link.html`). Robin chose this
    because a link is subtler than a form, and because one page, with an
    address to share, can explain the terms: delivery, cost,
    confirmation, no tracking, no spam and unsubscribing. That the extra
    click may lose some sign-ups was accepted.
  - The page links both feeds, the Dailies' and the Blog's, and the
    footer gained a "Subscribe" entry, between Dailies and Contact. An
    RSS icon among the footer's icons was rejected: those icons are ways
    to reach Robin, and one icon could link to only one of the two feeds.
  - The page's promise, "I will send you nothing but the Dailies, and I
    will never sell or share your address", is a commitment that Robin
    made on 2026-12-22.
  - The page's order follows Jonathan Stark's page for his daily email:
    a short pitch, a line meeting the objection to "daily" ("Each takes a
    minute or two to read", true while the Dailies stay under about 400
    words), the form, and "Not sure? Read the Dailies first →" beneath it.
    The terms follow the form, for readers who hesitate. Robin did not
    take up a button naming the benefit, or a form at the end of each
    Daily in place of the link; a banner on every page was advised
    against. Testimonials wait until readers give leave to quote them.
  - Not done: a stylesheet (XSL) to show the feeds as readable pages in a
    browser. It is left until readers ask for it.

## 2026-12-18

- **Closed "Consider the minor points" and "Consider the site's
  freshness".**
  - The site already sends HSTS: every response from
    `https://robinbb.com/`, and the redirect from `www`, carries
    `Strict-Transport-Security: max-age=31536000`, which Netlify adds by
    default. The item had said that no such header was sent.
  - `http://www.robinbb.com/` still takes two 301 redirects, by way of
    `https://www.robinbb.com/`, both made by Netlify. Robin decided to
    leave them: search engines follow such chains without loss, the
    extra hop costs readers only milliseconds on a first visit (HSTS
    skips it afterwards), and a redirect rule from `http://www.` might
    never apply, since Netlify may redirect to HTTPS before it reads the
    site's rules.
  - The site's freshness can be addressed only by new writing, which the
    "Writings" list in `TODO.md` already holds.

- **Closed "Consider the duplicate addresses without a trailing slash".**
  - Every page is served with status 200 at three addresses (`/blog/trust/`,
    `/blog/trust` and `/blog/trust/index.html`), and each slide deck at
    two, since Netlify's Pretty URLs were turned off.
  - Robin decided to do nothing. A search engine could find a duplicate
    only through a link to it, and the site itself never links one: the
    internal links, the sitemap and the feeds all use the canonical
    address. If one were found, its canonical link would fold it into
    the right address. The fix (moving the slide decks to folder form
    and turning Pretty URLs back on) was judged not worth its work and
    risk. Should Search Console show Google finding such addresses, the
    question can be reopened.

- **Closed "Consider the rest of the internal links between pages".**
  - The footer's links and the "All tags" links had already been added.
    What remained was editorial: links from related posts to four posts
    that no other post's text links ("Our Tech Startup Was Acquired",
    "Mission Defines Success", "Code Is Not An Asset" and "What is
    Nix?"), and footer entries for Workouts and Subscribe. Robin
    decided to do nothing further, and closed the item.

- **Cleared `./lint`'s SEO warnings: new descriptions, and titles
  without the site's name.**
  - Part of "Consider the minor points". Robin approved new descriptions
    for 20 pages whose descriptions fell outside 70–155 characters: four
    ran past what search results show (up to 329 characters), and the
    rest were too short to tell a searcher much. Each is also the
    page's summary on the list pages.
  - Browser titles no longer end with " | robinbb"
    (`hugo/layouts/_default/baseof.html`). Search engines now show a
    site's name apart from the title, taking it from the structured
    data and `og:site_name`, which the site gives; the suffix only took
    room. Removing it brought two of three long titles under 60
    characters. A conditional suffix, dropped only where a title would
    run long, was considered and rejected as more complex for no gain.
  - The third, "Essential Techniques for Leading Software Teams in the
    Work From Home Era" (73 characters), is kept, as Robin had decided
    for html-validate's `long-title`; `tools/accepted.yml` now accepts
    its `title-length` warning too.

- **Dealt with the 17 templates that Hugo reported as unused.**
  - Each was tested by removing it, building, and comparing the result
    with `public/`, since Hugo's report had proved wrong for
    `_default/term.html`.
  - Three were in use, and their old names misled the report:
    `_default/index.html` (the home page), `_default/term.html` (the tag
    pages) and `_default/terms.html` (the tag index). They were renamed
    to the names of Hugo's newer scheme: `home.html`, `term.html` and
    `taxonomy.html`. The built site did not change, and Hugo no longer
    reports them.
  - `_default/section.html` was used by nothing, since the Blog has its
    own layout and the Dailies borrow it, and was removed.
  - The Ananke theme's licence moved from `hugo/layouts/LICENSE.md`,
    where Hugo took it for a template, to `hugo/LICENSE-ananke.md`. It
    stays in the repository because several templates and the
    stylesheet derive from Ananke.
  - The ten icons for networks that the site does not link, and
    `partials/new-window-icon.html`, were kept by Robin's decision, in
    case the site comes to link another profile.
    `partials/social-follow.html` includes them by a computed name, which
    Hugo cannot see, so `tools/accepted.yml` accepts the report for those
    11 files by name. A test with two unused files added confirmed that
    `./lint` still reports any other unused template.

- **Linked every tag page to the tag index, and opened the tag index to
  search engines.**
  - Part of "Consider the rest of the internal links between pages":
    no page linked to the tag index (`/tags/`). Each of the 36 tag
    pages now ends with an "All tags" link to it
    (`hugo/layouts/_default/term.html`).
  - At Robin's choice, the tag index is now indexed and in the sitemap,
    while the tag pages stay `noindex, follow` and out of the sitemap
    (`_default/baseof.html`, `_default/sitemap.xml`). `./lint`'s robots
    rule now applies to the tag pages only.
  - Once indexed, the tag index fell under `./lint`'s SEO checks, which
    warned that its description was too short. Robin approved a new
    title, "Posts by Tag", and a description that names the main topics
    (`hugo/content/tags/_index.md`). The "All tags" link keeps its text.
  - Editing `_default/term.html` changed every tag page, which showed
    that Hugo's report of it as unused is wrong. The to-do item "Remove
    the unused templates" now says so, and how to test a template
    before removing it.

- **Excluded the Goodreads link from `./check`.**
  - After the push, `./check` passed everything but one link: Goodreads'
    page for Lencioni's "The Advantage", in "Employees Are More
    Important Than Customers and Investors", which answered 503 three
    times running, though earlier runs had passed.
  - Robin found the page working in a browser. Goodreads answers any
    automated client 503 at times and 200 at others, with `./check`'s
    own user agent as with a browser's: Ruby's HTTP client got 503,
    503, 200, 200, 200, and lychee 503, 200, 200. `./check`'s three
    retries, 5 seconds apart, did not get past it.
  - Checking it with longer retries, or making a 503 only a warning,
    were considered; Robin chose to exclude it. The one address was
    added to `tools/external-link-exclusions.txt`; other Goodreads links
    would still be checked.

- **Settled the links that refuse automated checks, and stopped
  accepting them.**
  - `tools/accepted.yml` had accepted nine links, on eight sites, that
    answered every automated request with a bot challenge (status 403,
    429 or 999). Robin reviewed each; a re-check found all still
    blocked.
  - Six links keep pointing to the live pages, and `./check` no longer
    requests them: the articles from VentureBeat, the Silicon Valley
    Business Journal, Forbes, Inc. and the New York Times, and
    Investopedia's definition of "contingent liability". Robin found
    all but the New York Times article working in a browser (the
    Business Journal not through a VPN). VentureBeat's article had
    moved, and is now linked at its current address. Linking to
    Wayback Machine copies was tried and rejected: the live pages work
    for readers.
  - The site's other five Wayback links were re-checked, and stay: the
    Gallup Q12 report and the higherorderlogic.com article return 404,
    `ebzzry.io` still leads to a gambling site, and, as Robin found in
    a browser, the Skills Matter page returns 404 and the Business Wire
    release redirects to Business Wire's newsroom.
  - `./check` no longer requests LinkedIn, which answers with status
    999, nor `doi.org`, since a DOI is kept working by its publisher.
    Robin chose to keep the DOI link rather than the publisher's
    current address, which may move. The link to the LinkedIn
    recommendations also stays, although visitors not signed in to
    LinkedIn are sent to the profile or a sign-up page instead.
  - Nor does `./check` request the Wayback Machine, which often closes
    connections: an archived copy does not change once made, so it is
    checked by hand, once, when a link to it is added.
  - The exclusions live in `tools/external-link-exclusions.txt`, each
    with its reason. The external-link check now has no accepted
    findings, and takes about 5 seconds rather than 40.

- **Reformatted the Markdown, and fixed the typos and dead links that
  the new checks found.**
  - 35 content files were brought into line with
    `tools/markdownlint.jsonc`: paragraphs with lines over 76 columns
    were rewrapped, runs of blank lines collapsed, stray single trailing
    spaces removed, and a blank line put before each list that followed
    a paragraph. A one-off script did the work. It kept code spans and
    URLs whole, kept hard line breaks, and never began a line with
    something Markdown would read as a list marker, heading or quote.
  - Rewrapping changes only where the soft line breaks fall, so the
    rendered pages say exactly what they did: after the rebuild, 83
    files in `public/` were identical, and the other 20 differed only in
    whitespace (compared with whitespace collapsed outside `<pre>`).
  - codespell found five typos, fixed in place: misspellings of
    "newsletter", "the", "analogous" and (twice) "millennial", in two
    posts on engagement and a draft Daily. "fulfilment", the Canadian
    spelling, was accepted.
  - lychee found that HBS had moved the "Toxic Workers" working paper
    from `/faculty/` to `/ris/`, and its Working Knowledge article to
    `www.library.hbs.edu`. Both links in "Toxic Developers Destroy
    Productivity" now point to the new addresses.

- **Added `./lint` and `./check`, and `./prereqs` for the tools they
  need.**
  - Until now, the site was checked with one-off scripts, written for
    each task and then lost. `./lint` checks it offline in a few
    seconds; `./check` runs `./lint`, then the checks that need the
    network. `README.md` describes what each covers.
  - `./lint` first builds the site into a temporary directory and
    compares it with `public/`, byte for byte, because Netlify publishes
    `public/` as committed and a source change pushed without `./build`
    would go out stale. Hugo's builds were found to be reproducible,
    which this relies on.
  - The design was settled with Robin:
    - Ruby, which runs on version 2.6 or later.
    - The scripts are platform-neutral. The tools published on npm
      (html-validate, markdownlint-cli2, pa11y-ci and Lighthouse) need
      no installation: when one is not on `PATH`, it runs through
      `npx`, at a pinned version. The others are documented in
      `README.md`. A Nix flake was considered and dropped, as Nix is not
      installed on Robin's Mac.
    - `./prereqs` reports missing tools but only warns, and a check
      whose tool is missing is skipped with a warning.
    - lychee checks links, internal ones offline and external ones
      online, rather than HTMLProofer or custom code.
    - A broken external link fails `./check`. Sites that answer all
      automated requests with a bot challenge (LinkedIn, Forbes, the
      New York Times and five others) are accepted, each matched by
      address and status code, so that a real 404 would still fail.
    - Accepted findings live in one file, `tools/accepted.yml`, each
      with its reason. They are printed, marked "accepted", but do not
      fail the run; an entry that matches nothing is reported.
    - The output is in full: every finding, then a summary.
    - Titles over 60 characters and descriptions outside 70–155 are
      warnings, not failures; a missing title or description fails.
    - The slide decks are checked for links only.
    - markdownlint applies only the rules that match the site's own
      conventions, to the documents and to all content.
    - `./check` compares the deployed site with `public/` in the
      working tree, so it is meaningful once a push has deployed.
    - `./check --browser` adds pa11y-ci, which can fail the run, and
      Lighthouse, which only reports, both against the deployed site.
      The Monokai colours' low contrast in code blocks is accepted, as
      those colours are kept as Monokai defines them.
    - A pre-push hook, `.githooks/pre-push`, runs `./lint`; it is
      enabled once per clone with `git config core.hooksPath .githooks`.
  - Two of the earlier scripts' ideas were dropped: an `img` without
    `loading` is not an error, and html-validate already covers
    duplicate IDs, list children and nested links.
  - Each check was tested against faults put into a copy of a page, a
    post and `_redirects`, and found all of them.

- **Published the first Daily, gave the Dailies a feed, linked them
  from the footer, and unpublished the Workouts.**
  - The Dailies and Workouts pages were empty (17 and 12 words; every
    entry was a draft), yet indexable and in the sitemap, and the blog
    post "A New Beginning" (2024) announced Dailies that did not exist.
  - "A New Beginning" moved from the Blog to the Dailies, as the first
    Daily (`hugo/content/daily/a-new-beginning.md`, at
    `/daily/a-new-beginning/`). Its old address,
    `/blog/a-new-daily-blog/`, redirects there permanently. The Daily
    replaced an earlier draft of the same essay, which had typos and a
    different ending; publishing both would have put nearly the same
    text at two addresses.
  - The Dailies' files were numbered (`0001.md` to `0008.md`), and so
    were their addresses. They were renamed after their titles, so that
    each address says what it holds, as the Blog's do. The two drafts
    titled "Dev/CI Parity" became `dev-ci-parity.md` (the problem) and
    `dev-ci-parity-tools.md` (the tools that help).
  - At Robin's choice, its date changed from 2024-09-16 to 2026-12-17,
    the day it became the first Daily. This departs knowingly from the
    rule in `AGENTS.md` never to change a post's date: the post left
    the Blog's feed, so its subscribers do not see it again, and it is
    meant as the first item of the new feed.
  - The Dailies have their own RSS feed, `/daily/index.xml` ("Dailies of
    Robin Bate Boerop"), for a newsletter publisher to send by email. A
    section that sets `rss_full_content` gets each item's full text in
    the feed, as `content:encoded`, with its links and images made
    absolute, since an email cannot resolve relative ones
    (`hugo/layouts/_default/rss.xml`). The Blog's feed is unchanged
    apart from losing the moved post.
  - Each Daily is laid out as a blog post (a `cascade` of `type: blog`
    in `hugo/content/daily/_index.md`), and has `BlogPosting`
    structured data. The Dailies' pages and each Daily advertise the
    Dailies' feed; the home page and the Blog's pages, the Blog's.
  - The footer menu gained "Dailies", between Blog and Contact.
  - The Workouts section is a draft until there are workouts to show,
    so `/workout/` no longer exists.

## 2026-12-17

- **Kept the tag pages out of search, and removed the keyword tags.**
  - There were 57 tag pages, all indexable and in the sitemap, where
    they were 58 of its 92 addresses. 39 listed a single page. 20
    listed no post at all: they came from tags on the home page,
    Interim CTO, Results, Talks, the book page and the 2016 talk page,
    which were keywords rather than topics ("CTO for hire", "fractional
    CTO", "virtual CTO" and so on). A page that only lists one other
    page is thin, and can look like a doorway page made for a search
    term.
  - The tags were removed from those six pages, so that tags describe
    only posts, and the home page no longer appears on tag pages as
    though it were a post. The 20 tag pages that listed no post are
    gone, and return 404: they were thin pages, and Google drops pages
    that no longer exist. The search terms belong in the visible text
    of the pages concerned, such as Interim CTO, if anywhere.
  - The tag index and the 36 remaining tag pages now carry
    `noindex, follow` (`hugo/layouts/_default/baseof.html`) and are
    left out of the sitemap (`hugo/layouts/_default/sitemap.xml`), which
    now lists 34 addresses. Readers still browse by tag, and search
    engines still follow the tag pages' links to the posts, but the
    tag pages no longer compete with the posts in search results.
  - Overlapping tags were reviewed. "WFH" was merged into "work from
    home", which the cheat sheet already had. "Remote work" stays
    separate from "work from home", as a different thing. At Robin's
    choice, "NixOS" stays separate from "Nix", and "management" from
    "leadership". The "talk", "talks", "speeches" and "speaking" tags,
    and "manager" and "leader", had been used only on the six pages
    above, and went with their tags.
  - Keeping tag pages with three or more posts in search, with
    generated descriptions, was considered and rejected: the gain was
    small, since the largest, "leadership", largely repeats the Blog.

- **Described Robin as a `Person` in the structured data.**
  - The home page's JSON-LD had described only a `WebSite`, with a bare
    author name, and each post's `BlogPosting` named the same bare
    author. Nothing tied the site to Robin's profiles elsewhere.
  - The home page now has a `ProfilePage` beside the `WebSite`. Its
    subject is a `Person` with the identifier
    `https://robinbb.com/#person`, Robin's photograph, the job titles
    "Interim CTO" and "Software Team Leadership Consultant", and
    `sameAs` links to LinkedIn, GitHub, X and Instagram. Search engines
    use these to connect the site and the profiles to one person, as
    for a profile or knowledge panel in searches for Robin's name. The
    `WebSite` and every post's author refer to the `Person` by its
    identifier.
  - The data comes from the site params in `hugo/config.toml`: the
    social links that the footer uses, the first of `images`, and a new
    `author_job_titles` (`hugo/layouts/partials/structured-data.html`).
  - At Robin's choice, the site's name stays "robinbb". The email
    address was left out: it does nothing for search, and would only
    make the address easier to harvest.
  - Every page's JSON-LD was parsed and checked: all 24 posts' authors
    refer to the home page's `Person`.

- **Linked the Blog and the Contact page from every page's footer.**
  - The Blog had been reached only through Results, and the Contact
    page only from the home page. A reader arriving at a post from a
    search could find neither, and search engines judge a page's
    importance partly by the links to it.
  - The footer (`hugo/layouts/partials/site-footer.html`) now opens
    with a `nav` labelled "Footer", listing the "footer" menu from
    `hugo/config.toml`: Blog and Contact. The link to the current page
    has `aria-current="page"`. The unused "main" menu, left over from
    the theme, was replaced by it. Robin means to add Dailies, Workouts
    and Subscribe later, as entries in that menu.
  - Links in the header were rejected, as in the earlier structural
    review: the header stays as bare as Robin chose it to be, and the
    home page stays without one. The footer is the one part of every
    page.
  - The rest of the item, about the tag index and the posts that no
    post links to, stays in `TODO.md`.

- **Dropped the site's name from the home page's title.**
  - The home page's title is now "Robin Bate Boerop", rather than
    "Robin Bate Boerop | robinbb": Robin's name identifies the site by
    itself, and search results show only about 60 characters of a
    title. Every other page keeps "| robinbb" after its own title.
  - The change is in `hugo/layouts/_default/baseof.html`. It reverses
    the decision, recorded in the entry below, to keep the title as it
    was.

- **Rewrote the home page's description and text, and linked the
  Contact page from it.**
  - The description, which search results and link previews show, was
    left over from the old About page: "About Robin Bate Boerop -
    Global Software Leadership Consultant". It now reads "Robin Bate
    Boerop is an interim CTO and international software team leadership
    consultant, on a mission to show the world a better way to make
    software." (152 characters, so that search results show it nearly
    whole, and the first 120 carry the name and both roles).
  - Robin set the aim: the page answers "Who am I?", while its search
    artefacts sell the professional self. "Global" was replaced by
    "international", which says the same (clients in many countries,
    and travel to them) without the vagueness of "global" on its own.
    "Canadian" was kept in the body, where it reads as background, but
    not in the description, where it could suggest that Robin works
    only in Canada; most of Robin's clients are in Europe.
  - In the body, "writes code" became "ships code": a practitioner's
    verb that says nothing of whether the code was typed or written by
    AI. "AI is changing that." follows the sentence about how software
    gets made. The mission now comes after it.
  - A "Contact me →" link now follows "Explore my professional work →".
    The Contact page had been linked from no page. Robin also retitled
    the Contact page "Contact Robin Bate Boerop", and gave it links to
    email and LinkedIn.
  - The page's title stays "Robin Bate Boerop | robinbb", at Robin's
    choice.

- **Decided to keep Tachyons as it is.**
  - `hugo/assets/css/tachyons-4.12.0.min.css` is 13.1 KB of the
    stylesheet's 16.9 KB compressed. The pages need only about 94 of
    its rules: their 66 classes, with their variants for other screen
    widths, and 17 rules of its built-in reset. Those come to 1.4 KB
    compressed, so replacing it would save first-time visitors about
    11.7 KB; after a first visit, browsers keep the stylesheet. Version
    4.12.0, from 2020, is its last release, so there is no upgrade to
    make.
  - Four options were weighed, and Robin chose to keep it. The others
    were rejected:
    - A hand-kept subset of the rules in use, with the same class names.
      It would give the whole saving, but a template that later used a
      class outside the subset would silently get no style.
    - Pruning at each build, with Hugo's list of the classes in use
      (`hugo_stats.json`) and PurgeCSS. It would add Node and npm
      packages to a build that needs only Hugo.
    - Rewriting the templates with named classes, styled in
      `robinbb.css`. It is the largest job, changes every page's HTML,
      and gains visitors nothing beyond what the subset would.
  - Anyone who revisits this should compare the computed styles of the
    pages before and after, as was done for the other changes to the
    CSS on this date. Measure only after the fonts have loaded, and test
    phone widths inside a frame: headless Chrome will not make a window
    narrower than 500px, which is wider than Tachyons' narrowest layout
    (below 30em, or 480px).

- **Drew the social icons in the text colour.**
  - The icons in the footer are solid tiles, drawn in their link's
    colour, so they were the brightest blue on the page, louder than
    anything else in the footer. They now take the text colour,
    `#efd1b3`, like the site title and the copyright line, and turn
    the link colour on hover, which shows that they are links. The
    rules are in `hugo/assets/css/robinbb.css`; the text colour became
    a custom property, `--text`, used by the body and the icons.
  - Robin chose this from four schemes, rendered side by side. The
    others were rejected:
    - Keeping the link colour left the icons too loud.
    - Ananke's intended scheme, grey with each network's own colour on
      hover, was the only cool colour on a warm page. LinkedIn's blue
      is darker than the grey, so on hover that icon seemed to switch
      off, and email has no colour of its own.
    - The muted brown of the code-block border was the quietest, but
      made the icons, email in particular, harder to find.
  - The computed styles of eleven typical pages were compared before
    and after, at 1280px and 390px. Only the icons and their links
    changed.

- **Restyled the pager to match the site.**
  - The pager on the Blog's pages still had Ananke's light-theme look:
    small white boxes with dark grey text, the only light element on
    the dark brown site. The current page was marked only by a light
    grey (1.36 to 1 against the white), and the row sat at the left,
    indented by the list's padding, though the rest of the page is
    centred.
  - Its links are now drawn like the tag links: link-coloured text in a
    link-coloured outline, on the page's background. The current page
    is filled with the link colour, with the page's brown as its text
    (10.2 to 1). Each box is at least 2.5rem square, the row is centred,
    and the text is no longer reduced to .875rem.
  - On hover, a link takes the lighter link colour and a faint tint of
    it. A solid fill in the lighter colour was tried first and
    rejected: it looked almost the same as the current page.
  - The rules in `hugo/assets/css/robinbb.css` are now the site's own,
    so the credit to Ananke there no longer names the pager. The page's
    background colour became a custom property, `--background`, used
    by the body and the pager.
  - The computed styles of eleven typical pages were compared before
    and after, at 1280px and 390px. Only the Blog's pages changed: the
    pager, and the heights of the elements that contain it.
  - The review also noted that, on a screen taller than the page, the
    content of a short page, such as a tag page or the 404 page, sits
    in the middle of the screen. Robin likes it so, and it was left
    unchanged.

- **Made code blocks stand out from the page.**
  - The Monokai background of highlighted code (`#272822`) is almost the
    colour of the page (`#291f14`), so a code block hardly showed as a
    box. Code blocks now have a 1px border in `#8c7356`, a muted brown
    with a contrast of 3.6 to 1 against the page, and corners rounded
    by 0.5em, like the images in posts. The rule is on `pre`, so that
    blocks without highlighting get the same box.
  - A lighter background was rejected: Monokai's comment colour has a
    contrast of only 3.03 to 1 on its own background, and a lighter
    one would lower it further. The Monokai colours were left as
    designed, at Robin's instruction, though comments fall short of
    the 4.5 to 1 that WCAG asks of text.
  - The computed styles of eleven typical pages were compared before
    and after, at 1280px and at 390px. Only "Install Nix on macOS
    Catalina", the one page with a code block, changed: its block
    gained the border, and 2px of height.

- **Removed the leftover Ananke stylesheets.**
  - The four files in `hugo/assets/css/ananke/` came from the Ananke
    theme. Their rules for code blocks, block quotes, long links and
    the pager were in use, and moved to `hugo/assets/css/robinbb.css`,
    with a credit to Ananke under its MIT License. The directory, its
    licence file and its entries in `hugo/layouts/_default/baseof.html`
    were removed.
  - Moving the rules fixed a bug: `overflow: scroll` overrode
    `overflow-x: auto`, so code blocks showed empty scrollbars on both
    axes wherever scrollbars are always visible, as on Windows. Code
    blocks now scroll sideways, and only when the code is too wide.
  - The rest were dropped, since they had no effect: the colours of the
    social icons, which draw themselves in the link colour; the
    new-window icon and the table of contents, which no page has; the
    disabled pager item, which the pager never produces; and
    declarations that repeated browser defaults.
  - Headless Chrome compared the computed style of every element on
    eleven typical pages, at 1280px, 500px and 390px, before and after.
    Apart from the scrollbars and the dropped no-op declarations, the
    only differences were in the inherited `fill` of the icons' wrapper
    elements, which paint nothing. (The 390px comparison was run after
    the first commit of this entry, which said "phone widths" of what
    was in fact 500px: headless Chrome will not make a window narrower,
    so 390px was tested inside a frame.)
  - Three questions of design that the review raised, and the
    replacement of Tachyons, went to `TODO.md`. Tachyons has had no
    release since 4.12.0, so it cannot be upgraded.

- **Shortened the Blog's description.**
  - The Blog page shows its description beneath its title, so it read
    "Robin Bate Boerop's Blog", then "Robin Bate Boerop's blog about
    DevOps and software team leadership." The description in
    `hugo/content/blog/_index.md` is now "On DevOps and the leadership of
    software teams." The title is unchanged.
  - The same text is the page's meta, Open Graph and Twitter
    description, and the feed's channel description. These still name
    Robin through the page title and the feed title.
  - Shortening the title to "Blog", or leaving the description out of
    the page, were rejected.

- **Rewrote five vague link texts.**
  - Links that said only "video", "slides" or "here" meant nothing out
    of context, as in a screen reader's list of links. On Talks they
    now read "video of the interview", "slides of the January 2013
    talk" and "slides of the February 2012 talk"; in "Motivating
    Psychological Safety", "video of Julia Rozovsky's talk"; and in
    the Work From Home post, "The slides for this talk are available
    as a PDF", with the link on "slides for this talk". These were
    small fixes, made in place.
  - Three other points from the same review were left as they are, at
    Robin's choice: the line breaks in "What is Nix?", the home page's
    subtitle as an `h2`, and the empty Dailies and Workouts pages.

- **Showed each tag's name one way throughout.**
  - Under a post, tags had been shown as written in front matter
    ("psychological-safety"), but on the tag index and the tag pages as
    Hugo title-cased them ("Psychological-Safety"), which also turned
    "macOS" into "MacOS".
  - Hugo no longer title-cases them (`capitalizeListTitles = false` in
    `hugo/config.toml`), and a post's tags are now taken from the tag
    pages themselves (`.GetTerms` in `partials/tags.html`), so the two
    cannot differ again.
  - Tags are written in lower case, except for names and acronyms
    ("Nix", "macOS", "CTO"), and with spaces rather than hyphens:
    "cheat sheet", "psychological safety", "remote work", "toxic
    worker" and "work from home" lost their hyphens, and "Package
    Management" and "Developer Environment" their capitals, in the
    front matter of six posts. "1-on-1s" and "decision-making" kept
    theirs. The tag pages' URLs did not change, since Hugo makes them
    from the same names.

- **Named the site nav, and removed the inline styles.**
  - Both were found by html-validate, an open-source HTML checker run
    on Node.js, which was used in place of the Nu Html Checker, since
    that needs Java. By the HTML specification the site's own pages
    had no errors; these two came from its stricter rules.
  - Pages with two `nav`s, the site nav and the pagination or the
    tags, gave only the second a name, so a screen-reader user could
    not tell them apart. The site nav now has `aria-label="Site"`
    (`partials/site-nav.html`), as does the example in `AGENTS.md`.
  - Hugo's code highlighter wrote an inline `style` on every
    highlighted element, in "Install Nix on macOS Catalina", the one
    post with code. It now writes classes (`noClasses = false` under
    `[markup.highlight]` in `hugo/config.toml`), styled by a new
    `hugo/assets/css/syntax.css`, generated by
    `hugo gen chromastyles --style=monokai`, which is the style that
    had been in use. The colours are the same.
  - The checker's other findings were left alone: it asks for an
    `integrity` attribute on the stylesheet link, which matters for
    files on other servers, not the site's own; it dislikes IDs that
    start with a digit, which HTML allows; and it finds the Work From
    Home post's title too long for search results. The slide decks'
    errors, which come from Slidy and Pandoc, were not addressed.

- **Let Hugo build the stylesheet, with a hash in its name.**
  - The theme's CSS had been joined into `hugo/static/dist/css/robinbb.css`
    by a shell script, `hugo/theme-src/build`, which `./build` ran
    first. The stylesheet's name was then read from
    `hugo/data/robinbb_assets.json`, a file written by hand, which
    always named the same file: an indirection left over from Ananke,
    whose build had put a hash in the name.
  - The CSS files moved to `hugo/assets/css/`, and
    `_default/baseof.html` now joins them with Hugo Pipes, in the same
    order, into `dist/css/robinbb.<hash>.css`, with an MD5 hash of the
    contents in the name. The shell script, the data file and the
    committed copy of the joined CSS were removed. The CSS rules are
    the same as before; only the comments that had marked each file's
    start are gone.
  - Since a changed stylesheet now gets a new URL, `netlify.toml` tells
    browsers that they may keep each one for a year without asking
    again (`Cache-Control: public, max-age=31536000, immutable`).
  - `./watch` now also rebuilds the stylesheet when the CSS changes,
    which it did not before.

- **Removed the leftover theme assets.**
  - `hugo/static/dist/css/app.5b3f9bcfbeb4fc59015d31b9927382fe.css`
    and `hugo/static/dist/js/app.3fc0f988d21662902933.js`, the Ananke
    theme's built stylesheet and script, had been published since the
    site moved to its own theme in 2020, though no page referred to
    them. `hugo/data/webpack_assets.json`, which named them and which
    no template read, went with them.
  - `images/robinbb-books-background-1.jpeg`, which no page uses
    either, was kept at Robin's request, for possible use.

- **Tidied the templates.**
  - Dates are marked up with the date alone, as
    `datetime="2020-11-25"`, instead of `2020-11-25T00:00:00Z`, since
    no time of day is known (`partials/summary.html`,
    `blog/single.html`).
  - The `div` inside the site header, whose only class was `pb0`, was
    removed; the `<nav>` is now the `<header>`'s only child. The
    optional `background_color_class` param, which the site does not
    set, now applies to the `<header>` itself
    (`partials/site-header.html`).
  - The `div` around the related posts was removed, and its classes
    moved to the `aside` (`blog/single.html`,
    `partials/menu-contextual.html`). The optional table of contents,
    which shared the `div` but which no post uses, got the same
    classes.
  - The footer's social links are now the items of a `<ul>`, each in
    an `li` with `dib`, so that they stay side by side
    (`partials/social-follow.html`, `partials/site-footer.html`).
  - The 404 page's `h1` is now in a `<header>`, as on every other page
    (`404.html`).
  - Every page changed in its markup. The classes were chosen so that
    the look of the pages would not change.

## 2026-12-16

- **Removed the `article` around list pages.**
  - On the Blog, Dailies, Workouts, the tag pages and the tag index
    (`partials/list-content.html`, `_default/term.html`,
    `_default/terms.html`), an `<article>` had held the whole page. A
    list of posts is not one self-contained composition; the posts
    within it, which remain `article`s, are.
  - The outer element is now a `div` with the same classes, which the
    layout needs for its padding and for styling the elements within
    it. Neither the stylesheet nor the look of the pages changed.

- **Corrected the X (Twitter) card type.**
  - Hugo's built-in `twitter_cards.html` asked for the large image card
    (`summary_large_image`) whenever a page had an image. For the 92
    pages whose image is the 250×313 portrait, such a card would crop
    it badly.
  - A new partial, `partials/twitter-card.html`, replaces it. It finds
    the page's image as Hugo does, and uses the large card only for an
    image at least one and a half times as wide as it is tall; other
    pages get the small card (`summary`). The three posts with wide
    images, "What is Nix?", "Install Nix on macOS Catalina" and
    "Essential Techniques for Leading Software Teams in the Work From
    Home Era", keep the large card.
  - The other tags are as before. Hugo's `twitter:site` tag, which the
    site never used, was left out.

- **Replaced the orphaned Schema.org tags with JSON-LD.**
  - Hugo's `schema.html` had written `<meta itemprop="…">` tags, such as
    `name`, `datePublished` and `wordCount`, into every page's
    `<head>`. Without an `itemscope` they belonged to no item, so
    search engines ignored them. It is no longer included.
  - A new partial, `partials/structured-data.html`, writes a JSON-LD
    block instead: a `BlogPosting` for each blog post, with its
    headline, URL, dates (`dateModified` from `lastmod`), author,
    image, description and tags; and a `WebSite` for the home page.
    Other pages have none, since they are neither posts nor the site's
    entry point.
  - A post's image is its `featured_image`, or else the site's first
    default image, the portrait. On every post it matches the
    `og:image`.

- **Served the fonts from the site itself.**
  - The four fonts, Audiowide, Lora, PT Sans Narrow and Roboto Mono,
    had been loaded from Google Fonts, so every visitor's browser
    contacted Google. They are now in `hugo/static/fonts/`, one
    directory per font, each with its license, the SIL Open Font
    License 1.1. The pages no longer refer to Google at all.
  - The files and their `@font-face` rules were taken from Google
    Fonts' own CSS for the styles the site used, so the fonts are the
    same. The rules are in a new `hugo/theme-src/css/fonts.css`, which
    the theme's build script adds to the stylesheet.
  - Only the Latin and Latin Extended subsets were kept, with their
    `unicode-range`s, so a browser fetches the second only when a page
    needs it. Lora's symbols subset was kept too, because it holds the
    arrow (→) on the home page and the Interim CTO page; the Cyrillic,
    Greek, Vietnamese and mathematical subsets, which no page uses,
    were dropped. Lora is a variable font, so one file per style
    serves both weights, 400 and 700.
  - `partials/head-additions.html`, which held only the links to
    Google, was removed, together with the `head` block in
    `_default/baseof.html` that included it.

- **Gave the Blog's later pages their own titles.**
  - `/blog/page/2/` and `/blog/page/3/` had the same `<title>` as
    `/blog/`. Every page of a paginated section after the first now
    adds its page number, as in "Robin Bate Boerop's Blog, Page 2 |
    robinbb" (`_default/baseof.html`).
  - Those pages also show "Page 2 of 3" beneath the description, in
    the page's `<header>` (`partials/list-content.html`). The `h1` was
    left as the section's name, which the pages share.
  - The `title` block around the `<title>` was removed, because no
    template defined it, and a block cannot see the variables of the
    template around it.
  - The description and the Open Graph title are still the same on
    every page.

- **Fixed the invalid and inconsistent links in the content.**
  - A link in `interim-cto.md` had an `alt` attribute, which is not
    valid on `<a>`; it was removed.
  - Twelve links in `talks.md`, `interim-cto.md` and
    `blog/userevents-acquisition.md` opened in a new window, with
    `target="_blank"` but without `rel="noopener"` or any notice to the
    reader. The `target` was removed, so that readers choose for
    themselves. The footer's social links still open in a new window,
    and say so in their labels.
  - These were small fixes, made in place without `lastmod`.

- **Removed the duplicate titles from the drafts.**
  - Five drafts in `hugo/content/blog/` opened with a level-1 heading
    that repeated their title: `a-standard-for-dev-environments.md`,
    `levels-of-leadership.md`, `managing-up.md`, `mission.md` and
    `remote-work.md`. Published, each would have had two `h1`s, since
    the post template shows the title as the page's `h1`. The headings
    were removed.
  - `mission.md` had no `title` in its front matter, so its heading,
    "Mission", moved there.
  - None of the drafts had other headings to promote, apart from the
    `## References` in `levels-of-leadership.md`, which was already at
    the right level. The drafts are not published, so the generated
    site did not change.

- **Removed leftover template code.**
  - `partials/i18nlist.html`, Ananke's list of translations, was
    removed: nothing included it, and the site has one language.
  - `partials/site-scripts.html` was empty, and was removed together
    with the `scripts` block in `_default/baseof.html` that included
    it.
  - The generated site did not change.

- **Simplified the footer.**
  - The copyright line is now `<p><small>…</small></p>` instead of a
    bare `div`. The `p` has `mv0`, to keep the browser's margins out,
    and the `f6` class moved to the `small`, so that the text keeps its
    size instead of being reduced by both `f6` and `small`. The line
    box is about two pixels taller, because the `p` has the body's
    font size.
  - Each social link now has a single accessible name, its
    `aria-label`, such as "LinkedIn (opens in a new window)" or
    "Email". The `title` attributes ("LinkedIn link"), which repeated
    it, were removed; the icons' own `<title>` still shows as a
    tooltip. The old labels ("follow on LinkedIn——Opens in a new
    window") had a doubled em dash.
  - The names "Github", "Youtube" and "Gitlab" in
    `partials/social-follow.html` were corrected to "GitHub",
    "YouTube" and "GitLab", and the RSS link lost its special label,
    since the general one now serves.

- **Removed unused IDs.**
  - Sixteen IDs left over from the Ananke theme, such as
    `default-single-article` and `site-header-nav-wrapper`, were
    removed from the templates. Nothing referred to them: no CSS rule,
    link or ARIA attribute. Every page changed, losing only those
    attributes; the stylesheet was rebuilt and did not change.
  - Three were kept: `default-single-content-wrapper`, which the
    stylesheet uses; `related-posts-heading`, which names the related
    posts' `aside` through `aria-labelledby`; and Hugo's
    `TableOfContents`. The IDs inside the social icons' `<svg>`
    elements are needed by their masks, and the IDs within rendered
    Markdown are link targets.
  - The example in `AGENTS.md` lost its ID too.

- **Removed redundant ARIA roles.**
  - `role="main"` (`_default/baseof.html`), `role="navigation"`
    (`partials/site-nav.html`) and `role="contentinfo"`
    (`partials/site-footer.html`) restated the roles that `<main>`,
    `<nav>` and `<footer>` already have, so they were removed. Every
    page changed.
  - The `role="img"` on the social icons' `<svg>` elements was kept:
    it is not redundant, and it makes screen readers treat each icon as
    one image named by its `<title>`.

- **Fixed the empty header on the home page.**
  - The home page's `<header>` held only a spacer, `&nbsp;` in large
    type, which gave it the empty banner landmark that screen readers
    announce. The home page now has no `<header>`; the spacer is a
    plain `div`, marked `aria-hidden="true"`, in
    `partials/site-header.html`.
  - Showing the site nav on the home page was rejected: it holds only
    the site's name, which there would link to the page itself.
  - The spacer was kept, rather than replaced by padding in the CSS,
    because the body is a flex column with `justify-between`: on a
    screen taller than the page, its children are spread out from top
    to bottom, and removing one would move the home page's content.
    The page looks as it did.

- **Put the pagination in a `nav`, with the site's own template.**
  - The links between the pages of the Blog are now a
    `<nav aria-label="Pagination">`, written by a new partial,
    `partials/pager.html`, in place of Hugo's built-in
    `pagination.html`. It keeps that template's classes, which the
    stylesheet styles, and follows the site's whitespace style.
  - Hugo's template marked every link `role="button"`, which told
    screen readers that the links were buttons, and it rendered the
    unavailable "First" and "Previous" (or "Next" and "Last") as links
    without an `href`, which the stylesheet hid. The new template has
    no `role`, and leaves the unavailable links out.
  - The link to the current page now has an `href` and
    `aria-current="page"`. Because of the `href`, the stylesheet's
    shading of the current page (`a:link` in
    `_hugo-internal-templates.css`) now applies; it never did before.
  - The new template lists every page number. Hugo's showed a window of
    at most seven, which makes no difference while the Blog has three
    pages.

- **Replaced Hugo's alias pages with real redirects.**
  - Four URLs were served as small pages that redirected with a
    `<meta http-equiv="refresh">` and status 200: the old Tumblr URL of
    the acquisition post (`/post/74880055672/our-tech-startup-was-acquired/`)
    and the first page of each paginated list (`/blog/page/1/`,
    `/daily/page/1/` and `/workout/page/1/`).
  - Hugo now writes Netlify's `_redirects` file (`public/_redirects`)
    from a new home-page output format and template
    (`layouts/home.redirects`). It holds a 301 redirect for each alias in
    a page's front matter, and one rule,
    `/:section/page/1/ /:section/ 301`, for the first pages of lists.
    `disableAliases`, both at the top of `config.toml` and under
    `[pagination]`, stops Hugo from making the alias pages.
  - Aliases stay declared in front matter, so an alias added later
    becomes a redirect without further work. `README.md` now describes
    the two places that hold redirects.
  - The top-level `Paginate = 9` in `config.toml` had no effect: the
    Blog showed Hugo's default of 10 posts per page. It is replaced by
    `pagerSize = 10` under `[pagination]`, which keeps the pages as they
    were.

- **Tidied `robots.txt`.**
  - `hugo/layouts/robots.txt` emitted blank lines around an indented
    `Disallow:`, and a comment about the template itself ("if ENV
    production variable is false robots will be disallowed"). The file
    now has no stray lines, and the explanation is a template comment,
    which is not published.
  - Added `Sitemap: https://robinbb.com/sitemap.xml`, after a blank
    line, so that crawlers find the sitemap.
  - As before, a production build allows crawlers everything
    (`Disallow:`) and any other build allows them nothing
    (`Disallow: /`); both were checked.

- **Removed stray whitespace from the `<body>`.**
  - No HTML page has a blank or whitespace-only line, or trailing
    whitespace, any more. Every page had about 30 blank lines in its
    `<body>`.
  - Brought the remaining templates into line with the whitespace rule:
    `_default/baseof.html` (the `<body>` itself), the site header, nav
    and footer, the social links, and `partials/single-content.html`.
  - Kept the style of one attribute per line, with the closing `>` at
    the start of the next line, followed by the first child. Robin chose
    it over putting each opening tag on one line, because it reads
    vertically. `AGENTS.md` now describes it.
  - `partials/single-content.html` and `partials/list-content.html` now
    write their output at its final indentation, as `blog/single.html`
    does. Before, their callers re-indented their output, which would
    also have re-indented a list page's own content, against the rule
    that rendered Markdown is not re-indented.
  - Rendered Markdown now has its final newline removed, so that the
    `</div>` after it is never left at the start of a line.
  - `partials/social-follow.html` repeated one block for each of 13
    networks; it is now one block over a list of networks, producing the
    same links in the same order.
  - Removed doubled spaces from the `<body>` class and from the `<svg>`
    tags of the five icons in use, and stray spaces from the classes of
    the header and footer.
  - A comparison of every page before and after, ignoring white space
    between tags, found no difference in elements, attributes or text,
    and the contents of every `<pre>` are unchanged.

- **Recorded the update to "Install Nix on macOS Catalina" with
  `lastmod`.**
  - The post marked its update of 18 November 2020 with a line written
    into its text, "**Updated on: 18 Nov 2020**". The line is gone; the
    front matter now has `lastmod: "2020-11-18"` and an `update_note`,
    so the post shows the update beneath its date like any other.
  - The note says what the history shows the update to have been: the
    `curl` command that downloads the Nix installer gained `-L`, so that
    it follows redirects.
  - The sitemap now gives the update's date for the post and its four
    tag pages. The feed keeps the post's original date, so subscribers
    do not receive it again as new.
  - Corrected the post's description and text, which called Catalina
    "macOS 15": it is macOS 10.15.

- **Omitted the empty content section from list pages.**
  - `partials/list-content.html` emitted an empty
    `<section id="default-list-section-content">` on the Blog, Daily and
    Workout pages, none of which has content of its own. It now emits
    the content only when there is some, and in a `div`, since it has no
    heading. `_default/term.html` likewise puts a tag page's content,
    if any, in a `div` rather than a `section`.
  - The empty section's padding (`pv3 pv4-l`) had made the gap between
    a page's heading and its list of posts. The list now has an equal
    top margin (`mt4 mt5-l`), so the layout is unchanged.

- **Tidied the sitemap.**
  - `_default/sitemap.xml` now follows the whitespace rule in
    `AGENTS.md`. The sitemap had 93 whitespace-only lines; it now has
    one element per line and none blank.
  - Removed the `xhtml` namespace and the links to translations that
    used it: the site has one language, so the template never emitted
    them.
  - The sitemap lists the same URLs, with the same dates, in the same
    order.

- **Corrected the feed.**
  - `managingEditor` and each item's `author` are now
    `me@robinbb.com (Robin Bate Boerop)`, the form that RSS 2.0 expects,
    in place of the bare address. The name comes from the site's
    `author` parameter.
  - `_default/rss.xml` now follows the whitespace rule in `AGENTS.md`:
    the feed has one element per line and no blank lines, where it had
    a whitespace-only line in the `channel` and an `<item>` run onto the
    end of the `atom:link`.
  - Blog posts now advertise the Blog's feed with
    `<link rel="alternate" type="application/rss+xml">`, as the home page
    and the Blog's list pages already did.
  - Removed a stray quotation mark from the end of the description of
    "Motivating Engagement", which showed in the feed and on the Blog.

- **Described the images, and gave them dimensions.**
  - The profile photograph on the home, Interim CTO and Software Team
    Leadership pages had the `alt` text "RBB". It is now "Photograph of
    Robin Bate Boerop".
  - No image had `width` and `height` attributes, so each page shifted as
    its images loaded. All six now have them, read from the image files:
    - A new render hook, `_default/_markup/render-image.html`, adds them
      to images in Markdown whose files are in `hugo/static/`. Otherwise
      it renders images as Hugo does by default.
    - `blog/single.html` adds them to the featured image.
  - `robinbb.css` now gives images `height: auto`. Without it, an image
    that the stylesheet scales down (`max-width: 100%`) would keep the
    height in its attribute, and be distorted.

- **Added a canonical link to every page.**
  - Some content is reachable at more than one URL: `/blog/page/1/`
    repeats `/blog/`, and Netlify serves files at URLs that differ only
    in case. No page said which URL was the real one.
  - The `<head>` in `_default/baseof.html` now has a
    `<link rel="canonical">` with the page's permanent URL. Each page of
    a paginated list names itself (`/blog/page/2/`, not `/blog/`), as
    search engines advise. The 404 page has none.
  - The URL of a paginated page comes from `.Paginator`, which is called
    only on sections: calling it on any other kind of page would make
    Hugo paginate that page too, and create new pages.
  - The two FDUG slide decks are static files outside Hugo's templates,
    and have no canonical link.

- **Turned off Netlify's Pretty URLs.**
  - The deployed site differed from `public/` on the Talks page: Netlify
    had rewritten the links to the two FDUG slide decks
    (`/slides/robinbb-FDUG-2012-Feb.html` and
    `/slides/robinbb-FDUG-2013-Jan.html`) to lowercase URLs without the
    extension, and redirected the original URLs to them (301).
  - `netlify.toml` now sets `pretty_urls = false` under
    `[build.processing.html]`, which overrides the setting in the
    Netlify UI, so that Netlify serves the committed HTML as it is.
  - Of Netlify's other post-processing, asset optimization ended in
    October 2023, and neither snippet injection nor prerendering was in
    effect: every other page matched `public/` byte for byte, including
    when fetched with the user agents of Google's, Facebook's and
    X's crawlers. Form detection, which the site does not need, can
    be turned off only in the Netlify UI.

- **Wrote the other missing descriptions.**
  - Wrote descriptions, drawn from their content, for the Contact page
    (`contact.md`), the Daily and Workout sections (new `_index.md`
    files in `daily/` and `workout/`) and the tag index (a new
    `tags/_index.md`). Each page now has a description `<meta>`, and its
    Open Graph, Schema.org and Twitter descriptions no longer fall back
    to the site's description, or, on the Contact page, to its first
    line.
  - On the Daily, Workout and tag index pages the description also
    appears beneath the title, as it does on the Blog page.
  - The new `_index.md` files set the titles that Hugo had generated
    ("Dailies", "Workouts" and "Tags"), because a section with an
    `_index.md` and no `title` gets none.
  - Instead of tracking the 18 drafts without descriptions, `AGENTS.md`
    now asks for a description on every post before it is published.

- **Gave the parts of a blog post their proper elements.**
  - The tags beneath a post (`blog/single.html`, `partials/tags.html`)
    are now the article's `<footer>`, holding a
    `<nav aria-label="Tags">`, in place of two `div`s. A post without
    tags no longer produces an empty list.
  - The related posts (`partials/menu-contextual.html`) are now an
    `<aside>` with a visible heading, "Related posts" (an `h2`), which
    labels it. The aside stays inside the `article`, in the same column
    as before, rather than moving after it as the to-do item proposed:
    within an article, an `aside` means content related to that article,
    which is what it holds, and moving it would have broken the layout of
    the two columns.
  - The table of contents, shown when a post sets `toc: true`, keeps its
    `div`: Hugo already renders it as a `<nav id="TableOfContents">`,
    which now gets `aria-label="Contents"`. No post uses it at present;
    it was tested by turning it on in one post temporarily.
  - The featured image takes its `alt` text from a new front-matter
    parameter, `featured_image_alt`, and has `alt=""`, marking it as
    decorative, when that is not set. The three published posts with a
    featured image now have one: "What is Nix?" and "Install Nix on macOS
    Catalina" (the Nix logo) and "Essential Techniques for Leading
    Software Teams in the Work From Home Era" (the Skills Matter
    announcement of the talk). `AGENTS.md` now asks for it.
  - The reading time and word count, which no page shows at present,
    are now a single `<p>` ("5 minutes read, 1200 words") in place of
    two `span`s with " - " written into them.

- **Corrected the heading levels inside blog posts.**
  - The headings in 14 posts (13 published, one draft) started at `###`,
    so each of those posts jumped from its title, an `h1`, to `h3`. Each
    heading moved up one level: `###` to `##` and `####` to `###`. The
    other published pages already started at `##`.
  - In "Essential Techniques for Leading Software Teams in the Work From
    Home Era", "Further Reading" had been a sub-heading of the last
    section. It is now a section of its own (`##`).
  - Every page now starts with an `h1` and skips no level. The anchors
    of the headings are unchanged, because Hugo derives them from the
    heading text.
  - Two changes are visible: the top-level headings in those posts are
    larger, matching the posts that already used `##`, and the former
    `h4`s in two posts now take the centred style that
    `#default-single-content-wrapper` gives to `h2` and `h3`.
  - Five drafts open with a duplicate `#` title. They are left for the
    new to-do item "Remove the duplicate titles from the drafts".

- **Fixed the tag pages (for example `/tags/leadership/`).**
  - The title of each tag page is now an `h1` in a `<header>`, as on the
    list pages, rather than an `h2`, and the post titles beneath it are
    `h2`s rather than `h3`s.
  - Renamed `_default/taxonomy.html` to `_default/term.html`, the name
    current Hugo uses for a single tag's page. `_default/terms.html`
    keeps its name: renaming it to `taxonomy.html`, the current name for
    the tag index, made Hugo use it for the single tag pages too,
    because Hugo still reads `taxonomy.html` under its old meaning.
  - Removed the tags from `hugo/content/blog/_index.md`, which listed
    the Blog index itself as a post under six tags and added one to
    their counts on the tag index.
  - No post has the tags Blog, Software Development, Software
    Engineering or SRE, so their pages (`/tags/blog/`,
    `/tags/software-development/`, `/tags/software-engineering/` and
    `/tags/sre/`) are gone. Robin chose to let them return 404 rather
    than redirect them to `/blog/`.

- **Rewrote the tag index (`/tags/`).**
  - `_default/terms.html` gave each tag an `h2` followed by a full
    summary of every post with that tag: more than 150 headings, with
    posts repeated many times. Its only other heading, "Taxonomy Terms",
    came after the content it introduced, and the tags sat outside the
    page's `article`.
  - The page now has an `h1` ("Tags") and an alphabetical `<ul>` of
    links to the tag pages, each followed by its number of posts. The
    generated page shrank from 1,748 lines to 183.
  - The template follows the whitespace rule in `AGENTS.md`.
  - Six tags counted one page too many, because the Blog index itself
    had them: DevOps and Leadership, and four tags that only the Blog
    index had (Blog, Software Development, Software Engineering and
    SRE). "Fixed the tag pages" records their removal.

- **Rebuilt the post summaries as a list of articles.**
  - Each summary, in `partials/summary.html`, is now an `<article>` with
    its heading, the post's date in a `<time datetime="…">` element,
    and its description. It replaces three nested `div`s.
  - On the Blog, Daily and Workout pages (`partials/list-content.html`)
    and on the tag pages (`_default/taxonomy.html`), the summaries are
    now the items of a `<ul>`, which replaces a `section` of `div`s. The
    Tachyons classes `list pl0 mv0` remove the bullets, indentation and
    margins of the list, so that the layout is unchanged.
  - Removed `id="partials-summary-div-summary"`, which was repeated on
    every summary and so made those pages invalid HTML, and the
    nonstandard `x-class` attribute.
  - A post without a description no longer produces an empty `<p></p>`.
  - The one visible change is the date beneath each title, in small
    type.
  - `_default/taxonomy.html` now follows the whitespace rule in
    `AGENTS.md`. The tag index (`_default/terms.html`) was left alone,
    because "Rewrite the tag index" removes its summaries.

- **Removed the double redirect for `/meet`.**
  - `/meet` redirected to `/contact`, which Netlify then redirected to
    `/contact/`, so visitors took two hops to reach the Contact page.
  - The redirect in `netlify.toml` now points straight to `/contact/`. It
    stays temporary (status 302).

- **Checked the external links that refused an automated check, and
  replaced those that had died.**
  - The first check of the live site's links found 16 that answered
    automated requests with 403 or 429, or timed out.
  - Confirmed working without a browser (11): the four YouTube videos,
    through YouTube's oEmbed service; the two Harvard Business School
    links and the DOI link, when requested with a browser's headers (the
    Harvard links redirect to new addresses, which still work); and the
    Inc., New York Times, Investopedia and Forbes articles, which the
    Wayback Machine captured successfully within the last year.
  - Checked by Robin in a browser (5): the Silicon Valley Business
    Journal and VentureBeat articles in "Our Tech Startup Was Acquired"
    work. (The Business Journal refuses visitors who use a VPN.) The
    other three were dead.
  - The Skills Matter page for the talk of 13 August 2020 returns 404. The
    cheat sheet, "Essential Techniques for Leading Software Teams in the
    Work From Home Era" and "Leadership References" now link to the
    Wayback Machine's copy of 13 August 2022, marked "(archived copy)".
    The recording that page embedded, Vimeo video 447829662, no longer
    exists, so the archived page shows the talk's details but cannot play
    it. The `videos` entry in the front matter of "Essential Techniques…",
    which made the dead page the post's Open Graph video, was removed.
  - Business Wire's press release on the acquisition of UserEvents now
    redirects to Business Wire's newsroom. "Our Tech Startup Was
    Acquired" now links to the Wayback Machine's copy of 3 October 2023,
    which holds the full release, marked "(archived copy)".
  - The same post's link to its original version on Robin's Tumblr blog
    returns 404, and has no archived copy. The link was removed: the post
    on this site is that article, and the site still redirects the Tumblr
    post's old path to it.

- **Revised "Work-From-Home Essentials Cheat Sheet", and replaced its
  dead link to BlueJeans.**
  - BlueJeans has been discontinued, and its domain no longer resolves.
    Microsoft Teams and Jitsi Meet replace it among the video-conferencing
    tools. Zoom was removed from them, because Robin prefers open-source
    tools where feasible, and Jitsi Meet is an open-source alternative.
  - Phabricator, no longer maintained since 1 June 2021, was replaced by
    its community successor, Phorge. IRC was replaced by Zulip, whose
    threaded conversations suit asynchronous work. Microsoft Teams and
    GitLab were added, and Rocket.Chat's link was updated to its new
    domain.
  - Every tool is now linked. The checklist is grouped under three
    headings, Equipment, Software and Practices, with the paragraph on
    choosing tools at the head of Software. The talk's slides, hosted on
    this site, are linked beside the talk. "Like" became "such as", and
    "video conferencing" became "video-conferencing"; the description was
    cut to its first sentence.
  - The post keeps its original date, 13 August 2020, since it
    accompanies a talk given that day. It records the update with
    `lastmod` and a new front-matter field, `update_note`.
  - `blog/single.html` now shows "Updated", with the date and note,
    beneath the date of any post whose `lastmod` differs from its `date`.
    The policy for updating posts is in `AGENTS.md`.
  - The post template, `partials/tags.html` and
    `partials/menu-contextual.html` were brought into line with the
    whitespace rule. Tag links now end with a slash, which avoids a
    redirect.
  - Suggestions for what the cheat sheet leaves out (security,
    documentation, working hours, home-office budgets and social
    connection) became the to-do item "Write a new post revisiting remote
    work".

- **Replaced the dead link to the Gallup Q12 report.**
  - "Motivating Engagement" and "Leadership References" linked to
    Gallup's 2016 Q12 meta-analysis report at
    `https://news.gallup.com/reports/191489/q12-meta-analysis-report-2016.aspx`,
    which now returns 404.
  - Both now link to the Wayback Machine's copy of 11 October 2020, the
    last snapshot of the page, marked "(archived copy)" in their lists of
    references. That copy is the 2016 report, with the figure of 1.8
    million employees that "Motivating Engagement" cites, and a link to
    the report's PDF.
  - Gallup's later editions report different figures, so a link to a
    newer edition would no longer support the post's text. The current
    edition, the 11th, is at
    `https://www.gallup.com/workplace/321725/gallup-q12-meta-analysis-report.aspx`.

- **Gave the 404 page a heading and a way back.**
  - The page served for missing URLs (`hugo/layouts/404.html`) was a bare
    sentence inside an `article`, with no heading.
  - It now has an `h1`, "Page not found", styled like the `h1` of other
    pages, followed by the original sentence, "This is not the page you
    are looking for.", as a paragraph, and a link to the home page.
  - The template's `define "header"` block, which only repeated what
    `_default/baseof.html` already does, was removed, and the template
    follows the whitespace rule in `AGENTS.md`.
  - The `<title>`, "404 Page not found | robinbb", is generated by Hugo
    and was left as it is.

- **Decided to keep publishing the empty Daily and Workout sections.**
  - Every post in Daily and Workout is a draft, so `/daily/` and
    `/workout/` are published as empty list pages and are listed in
    `sitemap.xml`. The to-do item "Stop publishing empty sections"
    proposed hiding them until they have published posts, or deleting
    them.
  - Robin chose to do neither: both sections stay published as they are.
    The item was removed from `TODO.md` without any change to the site.

- **Corrected three typos in "A New Beginning".**
  - In `hugo/content/blog/a-new-daily-blog.md`, "defining and
    communication their visions" became "defining and communicating their
    visions", and "creating psychologically safety" became "creating
    psychological safety".
  - A missing full stop was added after "the problem getting in the way
    of creating effective software teams".

- **Wrote a description for "A New Beginning".**
  - It was the only published blog post without a `description`, and as
    the newest post it headed the Blog page and the RSS feed with an empty
    summary. Its Open Graph, Schema.org and Twitter descriptions fell back
    to the opening paragraphs of the post.
  - The description, drawn from the post itself, reads: "Software leaders
    need less help with leadership than with making working software, so
    my writing now turns to teaching how to make software better."

- **Fixed the broken link to `/about/`.**
  - The STL book page (`hugo/content/stl-book.md`) linked the author's
    name to `/about/`, which returned 404. It now links to the home page.
  - `/about/` was the site's page about Robin until April 2024, when its
    content became the home page (commit `cd39873`); the page itself was
    deleted in April 2026 (commit `743a7f6`). Because other sites may
    still link to it, `netlify.toml` now redirects `/about` to `/` with
    status 301.

- **Removed the link to `ebzzry.io`, which now leads to a gambling site.**
  - "What is Nix?" (`hugo/content/blog/what-is-nix.md`) linked to "A
    Gentle Introduction to the Nix family" at `https://ebzzry.io/en/nix/`.
    That domain had changed hands and now redirects to a gambling domain.
  - The link now points to the last full copy of the article in the
    Wayback Machine, from 23 January 2021, and is marked "(archived
    copy)". Later snapshots are not the article.
  - Found while checking the live site's links. The same check found the
    broken and dead links that are now items in `TODO.md`.

- **Made the post summaries on list pages `h2`s** (part of "Rebuild the
  post summaries as a list of articles").
  - The summaries on the Blog page were `h3`s with no `h2` above them.
    Beneath the new `h1`, they are now `h2`s, so the outline has no
    skipped level.
  - `partials/summary.html` takes an optional heading level; list pages
    pass level 2. A new CSS class, `summary-title`, keeps the titles the
    size of an `h3`.
  - Tag pages and the tag index still use `h3`s, because their own page
    headings are still `h2`s.

- **Added an `h1` to every list page** (Blog, Daily, Workout).
  - `partials/list-content.html` now shows the section's title as a
    visible `h1`, styled like the `h1` of other pages. The description is
    in a `<p>` instead of a `<section>`, and is omitted when a section has
    none.
  - The list pages once had an `h1` with the `hidden` attribute, removed
    in commit `085567a` (4 January 2021). Because `hidden` hides an
    element from screen readers as well as from sight, that heading served
    no one. A visible heading was chosen over making the description the
    `h1` or hiding a heading from sight only.
  - The list, summary and pagination markup was brought into line with
    the whitespace rule in `AGENTS.md`.

- **Gave every page a meaningful `<title>`.**
  - The `title` block in `_default/baseof.html` used `.Params.Title`,
    which only pages with a title in their front matter have. 65 pages,
    including list pages, tag pages, the tag index and the 404 page, were
    titled only "robinbb".
  - It now uses `.Title`, so that, for example, `/tags/leadership/` is
    titled "Leadership | robinbb". This also removed Hugo's deprecation
    warnings about `.Params.title`.

- **Cleaned up the `<head>`.**
  - Removed `<meta http-equiv="X-UA-Compatible">`, which existed only for
    old versions of Internet Explorer.
  - Removed `<META NAME="ROBOTS" CONTENT="INDEX, FOLLOW">`, which repeated
    the default. Only pages to be excluded, and every page of a
    non-production build, now get a robots tag:
    `<meta name="robots" content="noindex, nofollow">`.
  - Linked the RSS feed once, with `rel="alternate"` only, titled "Blog of
    Robin Bate Boerop". The Blog's feed is now the site's only feed, and
    the home page links to it.
  - Omitted the description `<meta>` when a page has no description,
    instead of using the placeholder "robinbb", which 67 pages had.
  - Added `crossorigin` to the font preconnect, used `rel="icon"` for the
    favicon, and dropped the self-closing slashes.
  - Trimmed the template's whitespace, so that the `<head>` has one tag
    per line and no blank lines.
