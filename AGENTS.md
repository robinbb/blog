# AGENTS.md

Instructions for coding agents working in this repository. For an overview
of the site, its layout and its build, read `README.md`.

## Building

- Build the site with `./build`. Output goes to `public/`.
- Preview it locally with `./watch`.
- Before running `./build`, run `git status`. The build publishes every
  post that is not marked `draft: true`, committed or not. If a post
  unrelated to your change is uncommitted and not a draft, stop and ask
  Robin, rather than letting it into `public/`.

## Checking

- Run `./lint` before committing, and fix what it reports. Run `./check`
  after a push, once Netlify has deployed. `README.md` describes both.
- If a check's tool is missing, the check is skipped with a warning; say
  so when reporting, rather than treating the run as clean.
- Do not add an entry to `tools/accepted.yml` without Robin's agreement.
  Each entry needs a reason, and should match as narrowly as it can.
- When a check is wrong rather than the site, fix the check in
  `tools/lib/`, and test it against a known fault.

## Development Workflow

- This repository uses trunk-based development. Do not create branches;
  commit on `main`.
- Pushing to `main` on GitHub deploys the site. Netlify does not build it;
  it publishes the committed contents of `public/` as they are.
- Before committing a change to the site's source, run `./build` and
  include the resulting changes to `public/` in the same commit.

## Templates

- Templates must not generate stray whitespace. Because `public/` is
  committed, stray blank lines and indentation show up in every diff.
  - Generated HTML should have one tag per line, consistently indented,
    with no blank or whitespace-only lines left behind by template logic.
  - Use Go template trim markers (`{{-` and `-}}`) on lines that hold only
    template logic, so that they produce no output of their own.
  - A partial included in the `<head>` should start its output on a new,
    indented line and end without a trailing newline (see
    `hugo/layouts/partials/site-favicon.html`).
  - Re-indent the output of Hugo's built-in templates rather than
    including it as it is (see the Open Graph, Schema.org and Twitter tags
    in `hugo/layouts/_default/baseof.html`).
  - Do not re-indent rendered Markdown (`.Content`): doing so would change
    the contents of `<pre>` blocks.
- In the `<body>`, write an element with attributes one attribute per
  line, so that it reads vertically. Put the closing `>` at the start of
  the line after the last attribute, followed directly by the first
  child tag, as in `hugo/layouts/blog/single.html`. When the children
  come from a loop, such as the items of a list, start them on the next
  line instead:

  ```html
  <nav
   class="pa3 pb4 tc"
   aria-label="Site"
   ><a
     href="/"
     class="audiowide f2 site-title"
     >robinbb</a>
  </nav>
  ```

  The `<head>` keeps one tag per line.
- In the `<body>`, show text from front matter, such as titles and
  descriptions, through `markdownify`, so that it gets the typographic
  quotation marks and apostrophes of a post's text. Leave it plain in the
  `<head>`, the feeds and the structured data, which machines read.
- After changing a template, run `./build` and check the indentation in
  the diff of `public/`, which `./lint` does not check.

## Writing a Daily

- Copy `hugo/content/daily/template.md` to
  `hugo/content/daily/YYYY-MM-DD-<slug>.md`. The post's URL is
  `/daily/<slug>/`, so no two Dailies may share a slug.
- Replace the placeholder title ("Short line") and description ("Few
  sentences"). `./lint` does not notice them.
- Keep the `daily` tag, and add tags for the subject, preferring those
  that other posts already use.
- Keep `draft: true` until the post is ready to publish, and then remove
  the line.

## Updating Posts

- Never change a post's `date`: it records when the post was written, and
  changing it would move the post to the top of the Blog page and could
  send it to feed subscribers again as new.
- A daily post takes its date from the start of its file name
  (`YYYY-MM-DD-`). Give it no `date` in its front matter, and do not change
  the date in its name once it is published.
- Make small fixes, such as dead links and typos, in place, with no
  notice.
- For a substantive update, edit the same file, and set `lastmod` to the
  date of the update and `update_note` to a sentence saying what changed.
  The post template then shows "Updated", with that date and note,
  beneath the post's date.
- For a new perspective or new data, write a new post instead, and link
  the old and new posts to each other.
- Give every post a `description` before publishing it: without one, the
  page has no description `<meta>`, and its summary on list pages has no
  text beneath the title.
- Write titles in title case, with articles (a, an, the), short
  conjunctions (and, but, or, nor) and prepositions of up to four letters
  (as, for, from, in, of, on, to, with) in lower case, unless they begin
  or end the title or follow a colon. Capitalise every other word,
  including short verbs: "What Is a Software Build System?". "Work From
  Home" keeps its capitals, as a name.
- A post with a `featured_image` should also set `featured_image_alt` to
  a description of the image. Without it the image gets `alt=""`, which
  marks it as decorative.
- Write a dash as an em dash, with a space on each side, never as a
  spaced hyphen. In Markdown text, write it as `---`, which Hugo renders
  as an em dash. In front matter, where Hugo does not convert it, write
  the em dash itself (`—`).

## To-do List and Change Log

- `TODO.md` holds the open work on the site as a numbered list, ordered
  by urgency, most urgent first.
  - New pages and posts that Robin is to write go in a separate numbered
    list under the heading "Writings", at the end of the file. Leave
    those to Robin.
  - Add a new item where its urgency places it, and renumber the items
    after it. Re-order the list when priorities change.
  - Give each item a bold title, followed by sub-items with the details:
    the files concerned, what is wrong and what to do.
  - Refer to other items by title, not by number, because numbers change.
- When an item is completed, remove it from `TODO.md` and add an entry
  for it to `CHANGELOG.md`, in the same commit as the change itself.
  - Entries go under a heading for the date of the commit
    (`## YYYY-MM-DD`), newest first, both among the headings and within
    each heading.
  - Write each entry in the past tense: what changed, why, and anything a
    later reader should know, such as decisions taken and alternatives
    rejected.
  - When only part of an item is completed, record that part in
    `CHANGELOG.md` and leave the rest of the item in `TODO.md`.
- `CHANGELOG.md` is long. To add an entry, read only the first 60 lines or
  so; search the rest when you need the history of something.
