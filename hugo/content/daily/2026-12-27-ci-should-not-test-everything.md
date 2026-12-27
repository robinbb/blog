---
title: "CI Should Not Test Everything"
description: >-
  CI cannot prove that a change is correct, and trying makes it slow. Give it
  5 minutes, and run the more thorough tests elsewhere.
tags:
- daily
- build systems
- deployment pipeline
---

It is not the purpose of the CI machine to test that everything is correct.
Why? Because that is impossible.

Teams try anyway. A bug reaches production, so someone adds a test. Nobody
ever removes one. Each test is reasonable on its own, but together they make
every change wait, even a wording change.

The wait does more harm than it seems to. Developers start something else
while CI runs, and must then switch back. They batch their changes into bigger
merge requests, to wait less often. Bigger merge requests are harder to
review, and riskier to deploy.
[Change lead time](/daily/simple-evaluation-of-change-lead-time/) suffers.

Instead, set a limit: 5 minutes at most between when a commit is pushed and
when the developer gets feedback.

The limit forces a useful question: which tests are most likely to catch a
mistake in *this* change? Run those first. If they do not fit in 5 minutes,
make them faster, run them in parallel, or move some out.

The more thorough tests still matter. Run them in another automated pipeline,
after the merge or every night, and treat a failure there as urgent.

CI does not have to be complete. It has to be fast.
