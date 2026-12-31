---
title: "More About AI Sycophancy"
description: >-
  I queried my AI chatbot more deeply about AI sycophancy, and drew from it
  how to make it less sycophantic behaviour for those seeking truth.
tags:
- daily
- AI
- AI sycophancy
---

About the AI chatbot settings that I wrote of
[yesterday](/daily/ai-chat-about-sycophancy/), I asked (with a fresh context):
"What can I change in my settings to avoid sycophancy from you or other AI
chatbots?"

The AI chatbot answered:

> Yours have one gap: they cover pushback, but not questions that already
> signal the answer you want. I'd add:
>
> ```markdown
> If my message asserts a view or hints at a preferred answer, first restate
> it as a neutral question, then answer that. Evaluate my work as if a
> stranger wrote it.
> ```
>
> Leave "memory" off if sycophancy is your main concern. In [one
> benchmark](https://arxiv.org/pdf/2606.10949), Sonnet 4.6 went from 1.6%
> sycophantic answers with plain chat history to 40.2% with a memory add-on.
> (That was a third-party system (Mem0) on moral questions, so it doesn't
> measure Claude's own memory.)
>
> The [UK AI Security Institute
> tested](https://www.aisi.gov.uk/blog/ask-dont-tell-reducing-sycophancy-in-large-language-models-2)
> how phrasing affects sycophancy and found that this works on LLMs:
>
> - Ask, don't assert. Yes/no questions drew almost no sycophancy, while
>   statements of the same claim scored 24 points higher. "Is X a good
>   design?" beats "I think X is the right design."
> - Leave out your confidence and ownership. Models agreed more as users
>   sounded surer, and more with "I believe" phrasing.
> - Don't rely on "don't be sycophantic." Turning statements into questions
>   clearly beat that instruction, which is why my suggested addition
>   describes a procedure.
