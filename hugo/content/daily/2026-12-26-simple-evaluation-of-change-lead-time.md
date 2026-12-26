---
title: "Simple Evaluation of Change Lead Time"
description: >-
  To find your team's minimum change lead time, make a trivial change
  yourself, and see how long it takes to reach production.
tags:
- daily
- DORA metrics
- deployment pipeline
---

If you are a software leader trying to improve your team's performance, then
have a look at your project's software delivery pipeline.

It makes sense to evaluate the [5 DORA metrics](/daily/the-challenge/). Start
with the change lead time.

Here's a good way to quickly assess the minimum change lead time.

Pick a trivially correct change that you can implement --- say, a wording
improvement on a web app. Make the merge request (pull request) yourself, and
see how long it takes for the change to end up in production.

You may be unpleasantly surprised at the impediments.

Does the software even
[build on your machine](/daily/do-you-have-the-button/)? Can you be sure that
the CI machine will succeed when it builds and tests your change?

Does the CI machine have failures? If yes, then your change is not the cause,
because it is (by construction) trivially correct. Either the tests are flaky,
or the main branch was already broken.

Does the merge request wait too long for a code review? Does a particular
(bottleneck) person have to perform the review? Does the review become a
[bikeshedding](https://en.wikipedia.org/wiki/Law_of_triviality) exercise about
your wording change? Do developers understand how to ensure the fast flow of
changes?

Does the change sit in a queue of unshipped features still not deployed to
production after being merged, waiting for some infrequent manual deployment?
Is there continuous deployment?

This exercise has been enormously effective for me in the past at illuminating
the impediments to value flow on software projects. It will give the *minimum*
possible change lead time. The *average* change lead time is bound to be
significantly more.
