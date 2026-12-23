---
title: "Dev/CI Parity"
description: >-
  When developers and the CI machine build and test software differently,
  the team loses time to the discrepancies. Make the two the same.
tags:
- daily
- DevOps
- configuration
---

A common antipattern in structuring software delivery pipelines is to have the
developer build/test method differ from the CI machine's build/test method.

This is a lack of *dev/CI parity*.

Sooner or later, the points of difference between CI and the developer's
experience cause problems --- even the small ones.

- Developers can't reproduce, on their own machines, the problems that CI
  finds.
- CI fails on changes that worked on the developer's machine.
- The developers can't successfully run a build. Or the tests fail on their
  machines when they pass on the CI machine. Or vice versa.

Each time this happens, the team loses valuable development time trying to
explain the discrepancies.

The solution is to morph the developer build/test method to be more like the
CI build/test method, and to morph the CI build/test method to be more like
the developer build/test method, until each is as similar to the other as
possible. Do this aggressively. Once parity is reached, maintain it.

This way, dev/CI parity problems will not chip away at your team's productivity.
Without parity, change lead time suffers most. (The other
[DORA metrics](/daily/the-challenge/) will also be negatively affected.)

If you are a software leader trying to improve your team's performance, then
investigate dev/CI parity. Failing CI runs are a good place to start the
investigation. Why did they fail? Did the developer run a build/test before
pushing changes? If not, was it because a local pass does not predict a CI
pass?

As you investigate, you will likely be confronted with a problem in software
build systems: configuration. It is difficult to ensure that the developer
machine is configured as the CI machine is configured. Tomorrow: some tools
that can help.
