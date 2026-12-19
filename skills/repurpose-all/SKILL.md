---
name: repurpose-all
description: Adapt one topic, article, or draft for multiple formats using the shared author profile. Supports LinkedIn, X, newsletter, GitHub Pages, Medium, and Substack. Use a single-format skill for a single destination.
---

# repurpose-all

Use the user's source material as the basis for every selected format. If the request supplies only a topic, establish one thesis and verify any factual claims requiring research before drafting. Keep the thesis, evidence, and caveats consistent across formats.

Use the formats already named in the request. If the user explicitly invokes this skill without choosing formats, draft all six. Ask one concise question when the source or intended selection is genuinely ambiguous.

## Load the writing guidance

Resolve shared and per-skill references from this skill’s location. If an installer copied the skill without its sibling directories, use the source checkout for the format guides. If the checkout is unavailable, tell the user the full bundle is needed and point them to the repository installation instructions. Read the shared files once.

- [Voice rules](shared/voice-rules.md)
- [Writing samples](shared/voice-samples.md)
- [Pet peeves and regex checks](shared/pet-peeves.md)
- [Topic modes](shared/topic-modes.md)
- [Platform styles](shared/platform-styles.md)

Classify the topic once and apply each selected format's platform style. Read only the corresponding rows' linked guides. Use their drafting and format rules with the defaults and file names below. Apply any user-specified lengths or modes directly. The default emoji level is low. Honor any explicit override within each platform's ceiling.

| Format and guide | Default | File |
|---|---|---|
| [LinkedIn](../linkedin-write/SKILL.md) | Medium, about 1,300 characters, with two alternate hooks. Read the [hook formulas](../linkedin-write/references/hook-formulas.md). | `linkedin.md` |
| [X](../twitter-write/SKILL.md) | Opinion, preferably one post | `twitter.md` |
| [Newsletter](../newsletter-write/SKILL.md) | 300–600 words with subject and preheader | `newsletter.md` |
| [GitHub Pages](../github-page-write/SKILL.md) | Markdown skeleton with title, dek, sections, and a short closing. Use the standalone skill for styled HTML. The skeleton needs no site template fetch. | `github-page-skeleton.md` |
| [Medium](../medium-write/SKILL.md) | 1,500–3,000 words. Produce Markdown and semantic HTML from the same draft using the Medium guide. | `medium.md`, `medium.html` |
| [Substack](../substack-write/SKILL.md) | 600–1,200 words with subject, dek, and a pull quote | `substack.md` |

## Save and deliver

Run the pet-peeve checks on the draft prose. Confirm each format fits its audience and preserves the source facts, citations, and caveats. Verify the Medium files contain the same article if selected.

Use the requested output directory or create `./drafts/<YYYY-MM-DD>-<topic-slug>/` in the current workspace. If the default directory exists, use the next available suffix (`-v2`, `-v3`, and so on). Save only the selected formats. Link to the verified files in chat. Include a short selected draft inline when it helps the user copy or review it, and honor any explicit delivery instructions.

Drafting does not authorize posting, scheduling, or creating remote drafts.
