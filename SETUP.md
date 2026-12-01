# Setup walkthrough (10 minutes)

The skill works standalone the moment it installs. Nothing below is required. Each optional upgrade makes it stronger, and each one is a copy-paste prompt you can hand to your agent.

## Step 1. Install and verify

Run the one-command install from the README, restart your agent sessions, and confirm the `kilroy-anti-slop` skill appears in the session's skill list. Then write or regenerate any short post and ask your agent to run the skill on it. If it comes back with full sentences, exact numbers, and no slogan endings, the chain is live.

## Step 2. Add a structure pass (optional)

The skill handles cadence and clarity. A second pass catches sentence structure: stacked ideas, hidden actors, passive voice, and the other tells cataloged in the ste80-humanizer skill.

Paste this prompt to your agent:

> Install the ste80-humanizer skill and add it to my writing chain. After kilroy-anti-slop runs on a post, run ste80-humanizer on the result. Report both passes.

ste80-humanizer is an external skill (MIT license). The kilroy-anti-slop skill runs fine without it.

## Step 3. Build a personal voice lint (optional)

A voice lint scores words the way your own writing uses them: your sentence lengths, your vocabulary, your punctuation habits. It is personal by design, because voice differs per person. Building one takes an agent about ten minutes.

Paste this prompt to your agent:

> Build my personal voice lint. Sample my last 50 public posts from \<my account or feed\>. Measure my recurring habits: sentence lengths, words I use and avoid, punctuation patterns, how I open and close. Write a lint script that flags any draft violating those habits, save it alongside my skills, and run it as the final pass after kilroy-anti-slop and ste80-humanizer on every public post.

## Step 4. Make delivery verifiable (optional)

For any important output, have the agent end its message with a claim table: each claim, the evidence behind it, and a status of verified, inferred, or unverified. Unverified rows must name what would settle them. The kilroy-anti-slop repository's origin deployment calls this the Verified for Brad block, and the analytical-forcing skill ships checker scripts for it.

Paste this prompt to your agent:

> Add a delivery gate to my writing chain: every important deliverable ends with a table of claims, evidence, and status. Statuses are VERIFIED, INFERRED, or UNVERIFIED. Every UNVERIFIED row names what would settle it.

## Step 5. Test yourself

Write one post about anything in your domain. Run `tools/cadence_lint.sh your-draft.md` and read the flags. Then read the draft aloud. Then ask a second agent to read it against the skill's ban list. Three passes, five minutes, and you will know whether the chain is doing its job.
