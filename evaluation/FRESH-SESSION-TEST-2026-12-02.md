# First fresh-session end-to-end test (2026-12-02)

Question: does a fresh agent session, with no context beyond its catalog, load the kilroy-anti-slop skill and produce a compliant post with it?

Method: a new subagent session received only the task prompt (load the skill, write one post from a fact sheet about the TabPFN-4 release, fit 280 characters with the link, run the advisory linter). The fact sheet contained numbers and one honesty caveat. The session had none of this conversation's context.

Result: PASS.

- Skill load: confirmed via the skill tool in the fresh session.
- The post followed the formula: plain statement of the release, exact numbers (10 million rows, 10x, the 1M-row ceiling), the sourced honesty caveat (benchmarks self-reported on one seed), and a genuine first-person reaction ("I'll wait for independent runs") instead of hype.
- Bans: none of the eight patterns present (checked line by line; the advisory linter also returned zero flags).
- Mechanics: 255 characters of body plus the 23-character link = 279, inside X's 280 limit.
- Fidelity: no claims outside the fact sheet; the 500-column detail was omitted rather than compressed into vagueness.

Minor note for the record: the human-stakes beat is thin in a vendor-release post; the reaction carries it. The protocol's full blind-rating test remains the real measurement; this test establishes that the skill loads and applies correctly in a fresh session.
