---
title: "Single Button Press Build"
description: >-
  Anyone should be able to build your software with one obvious command -
  the "button". If they cannot, your team pays for it in change lead time.
tags:
- daily
- build systems
---

My best tip for designing a software build system is this: there should be a
"single button press build".

That is, the source repository should offer one obvious way to perform a
build. This is "the button". The button must be obvious to a developer. For
example, it could be an executable file called `build` in the root of the
project. Run it, and the software gets built.

If the build cannot proceed, perhaps because a dependency is missing, then
it should say so clearly, and say how to rectify the problem. Better yet, it
should rectify the problem itself, such as by downloading the dependency.

Without the button, the build is a list of steps in a README, or in the
memory of the one developer who knows how it works. Developers of every
experience level lose days to getting a build working. Maybe the CI machine
does it some other way. Every change takes longer to reach production, and
developer time is wasted.

This is difficult to achieve, because every non-automated build has many
undocumented assumptions about how to build, but it is worth doing.
