---
title: "Do You Have The Button?"
description: >-
  A simple test shows whether your software project has a single button
  press build. Each step that fails it is an item for your to-do list.
draft: true
tags:
- daily
- build systems
---

I recently recommended that every software project have a
[single button press build](/daily/single-button-press-build/). Does yours?

Do not ask your developers. Their machines already work, and they have
forgotten what it took to get them that way. Test it instead.

1. Take a clean machine. A new virtual machine will do. So will the laptop
   of a developer who starts on Monday.
2. Clone the repository.
3. Look for the button. If you have to ask someone where it is, then it is
   not obvious enough.
4. Press it once.

Did you get a working build? If so, congratulations. You have the button.

If not, keep going until you do get one, and write down everything that you
had to do: each tool installed, each environment variable set, each question
asked of a colleague. Include the steps that seem too small to mention.

That list is the distance between you and the button. Each item on it is
something that every new developer must discover, and that can break on any
developer's machine at any time.

Now shorten the list. Automate one item, and then test again. When the list
is empty, you have the button.
