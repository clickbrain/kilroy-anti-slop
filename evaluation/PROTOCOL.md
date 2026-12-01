# Veracity protocol: testing the claims (pre-registered)

Status: **protocol registered 2026-12-01. No results yet.** The current evidence for the standard's effect is one human operator's verdicts across one working day, plus worked before/after pairs in `examples.md`. That is honest evidence of intent, not proof of effect. This protocol is how the claims become testable claims.

## The claim under test

Drafts produced through the kilroy-anti-slop chain (formula, bans, read-aloud, checklist) are judged by blind raters as (a) human-written rather than AI-generated and (b) clear on first read, significantly more often than unassisted drafts from the same base model on the same topics.

## Arms

- **A1 (control):** same model, plain prompt: "write an engaging post about \<topic\> for \<platform\>".
- **A2 (treatment):** same model, full chain: kilroy-anti-slop formula and bans, clarity rules, read-aloud pass, checklist.
- Corpus: 20 topics across domains (model releases, research papers, industry news, opinion), same platform target per pair, randomized presentation order, all labels stripped.

## Judges

- Primary: at least 3 human raters, blind to arm. Two questions per post: "Person at a keyboard, or AI-generated?" (binary) and "Did you understand what was learned and why it matters on one read?" (yes/no).
- Secondary: two model judges from different families, blind, reported separately. Model judges are known to be biased toward their own family's style; they scale the measurement, humans decide.

## Pre-registered adoption bars

- Adopt the standard as "tested": A2 judged-human rate at least 70% while A1 sits at or below 45%, and A2 first-read clarity at least 80% while A1 sits at or below 55%.
- Anything else is reported as a fail or a tie. A tie is a result, not a failure to launch.
- Falsification arm: raters also see posts the standard itself flagged as violations. If humans disagree with the flags at a high rate, the ban list overfires and gets narrowed. If humans flag slop the standard missed, the ban list gets widened. This measures the standard, not just the pipeline.

## Explicitly out of scope

Engagement (likes, replies, follows) is confounded by timing, audience, and topic. No engagement claim is made or implied until a live same-audience A/B is run. This protocol makes no engagement predictions.

## Seed corpus

The real before/after pairs from the founding failure are in `examples.md` (two short-post pairs and one worked long post). They double as calibration material for raters.
