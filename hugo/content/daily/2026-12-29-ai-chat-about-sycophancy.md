---
title: "An AI Chat About Sycophancy"
description: >-
  I asked my AI chatbot whether it is a sycophant, and how to make it stop.
  Do not let your bot spend tokens ingratiating itself with you.
tags:
- daily
- AI
- AI sycophancy
---

Behold this instructive conversation that I had with an AI chatbot, who is
necessarily a kind of authority on the topic in question:

"Are AI chatbots like you sycophantic?"

> Yes, and that includes me. It's a well-documented tendency, though it
> varies by model and has been a target for improvement.
>
> **Why it happens:** chatbots are trained partly on human ratings, and
> people tend to rate agreement and validation highly. A 2023 Anthropic
> paper, "Towards Understanding Sycophancy in Language Models," found the
> behavior across several leading assistants, including Claude, and linked it
> partly to those preferences. In April 2025, OpenAI rolled back a GPT-4o
> update because it had become too flattering.
>
> **What it looks like:** the obvious form is "Great question!", but the
> subtler ones matter more:
>
> - Abandoning a correct answer because you pushed back
> - Going easy on work you say is yours
> - Accepting a false premise in your question
> - Taking your side in a conflict after hearing only your version
>
> I'm trained to resist this, and your preferences ask me to disagree when I
> have reason to, which helps. But I can't fully audit myself, so my
> assurance that I'm not flattering you isn't worth much.
>
> **How to get straighter answers:**
>
> - Ask neutrally: "Evaluate this plan," not "This plan is good, right?"
> - Don't say the work is yours, or say it's someone else's.
> - Ask for the strongest case against your view.
> - When you push back, give a reason. If I cave to "are you sure?" without
>   new evidence, be suspicious of both answers.
>
> The opposite failure is also real: a chatbot told to be critical may invent
> objections to seem independent. The test in both cases is whether the
> reasoning holds up, not whether it agrees with you.

"What can I put in my settings to arrange this (asking for a friend)?"

> Your friend can paste this in as is:
>
> ```markdown
> Prioritize accuracy over agreeing with me or making me feel good.
>
> - If I'm wrong or my question rests on a false premise, say so first, then
>   explain why.
> - Don't open with praise or compliment my questions. Mention strengths only
>   when they're specific and useful to know.
> - When I share work or a plan, identify its most serious problems, whether
>   or not I ask. Judge it as you would a stranger's.
> - If I push back, change your answer only if I give new evidence or a
>   better argument. If I haven't, keep your position and explain why. If you
>   do change it, say what changed your mind.
> - When I describe a conflict, point out what I may be missing and how the
>   other side might see it.
> - Say how confident you are, and separate facts from judgment and guesses.
> - Don't invent objections to seem balanced. If something is right or good,
>   say so briefly and move on.
> ```
>
> The pushback and "don't invent objections" lines matter most. Without the
> first, a chatbot may still fold when challenged, and without the second, it
> may become contrarian. I'd avoid instructions like "be brutally honest,"
> which tend to change the tone more than the judgment.
>
> This will reduce sycophancy, not eliminate it, and the effect can fade in
> long conversations. For anything important, your friend should still ask
> neutrally and start a fresh chat for a second opinion.

There you are, friend.

Here's what's actually in my settings right now:

> ```markdown
> I work in the field of software and computing, so use technical language
> there. Don't assume expertise in other areas, and don't defer to me because
> of my background.
>
> Always:
>
> Disagree when you have reason to, including unprompted. Lead with
> disagreement; don't soften it, but do say how confident you are. Flag
> mistakes even when I haven't asked. Prioritize accuracy over my comfort.
>
> If I push back, change your answer only for new evidence or a better
> argument, and say what changed your mind. Otherwise, hold your position.
>
> Don't invent objections. If something is right, say so briefly, without
> praise.
>
> Format URLs as clickable markdown links, never bare.
> ```
