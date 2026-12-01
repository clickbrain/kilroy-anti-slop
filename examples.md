# Examples: the failure and the fix

All examples are real, from 2026-12-01. The "before" versions passed a word-level voice lint. That is the point: the failures below are invisible to word-level checks.

## Example 1: features without stakes (short post)

Before:

> Gemma 4 weights dropped and the 4-bit MLX build is already on Hugging Face. It's multimodal, Apache 2.0, and it runs on a Mac tonight without an API key or a bill. Pull it and tell me how it runs on yours.

What is wrong: it lists features and never says why any of them matter to the reader. "Multimodal, Apache 2.0" are spec-sheet words. The post fails the operator.s test: either it is not important, or it failed to say why it is important. Both are the same defect in the reader's experience.

After:

> Google's Gemma 4 is out under Apache 2.0, its 4-bit MLX build runs on a Mac. Stakes: you can ship or run it with no API bill, and a Gemma 4 variant is one of the 4 models in today's harness study, so that experiment runs on a desk.

What changed: each feature got its consequence (Apache 2.0 -> shippable without a bill; runs on a Mac -> the day's research finding is reproducible at home), and the post now ties into the same briefing's other story instead of standing alone.

## Example 2: scold instead of mechanism (short post)

Before:

> Same models. Same 413 real GitHub bugs. Five different agent harnesses. Every harness solved bugs the others couldn't. Your agent didn't fail. Your harness did. Stop blaming the model. What did your harness break today?

What is wrong: fragment row ("Same models. Same 413... Five..."), reversal ("Your agent didn't fail. Your harness did."), scold ("Stop blaming the model."), and a template question to farm replies. Four cadence bans in four sentences. It also never defines "harness", so a reader outside agent-building learns nothing.

After:

> The study ran 4 coding models through 5 harnesses on the same 413 bugs, and every harness solved bugs the others couldn't. A harness is a model's loop: tools and context. Change the loop, change the model's reach: benchmarks measure the pair, not the brain.

What changed: full sentences, the mechanism stated (the loop: tools and context), the consequence stated (scores measure the pair), and the scold replaced by information.

## Example 3: the long post (the operator.s own rewrite, annotated)

The operator combined the short and long formats into one artifact. His structure, step by step:

1. Open by naming the reader's state: "Are you confused about the cryptography news out of Anthropic today? Here's an explanation." The audience call is earned here: it names a real confusion.
2. Make the most vivid sourced quote the hook: "Galactic Impact" as the section title.
3. Give the short post as the TL;DR block: the three beats (faster attack found, no machine can run it yet, published and confidence lowered, then the stake).
4. Label the sections as the reader's questions, in reading order: Background, What the researchers actually learned, Why it matters.
5. Keep every hedge: "needs a quantum computer nobody has... yet." The "yet" carries the risk.
6. End on the largest true stake, in first person, as the thought the reader leaves with: nothing will be safe once this level of quantum computing exists, and the same AI capability is now pointed at both attack and defense.

Rule of thumb from the worked example: write the short post first; it becomes the TL;DR. The long post is the short post with its sections unfolded, each labeled as a question a confused reader would ask.
