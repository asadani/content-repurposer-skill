# content-repurposer-skill

[![License: Apache 2.0](https://img.shields.io/badge/license-Apache_2.0-blue?style=flat-square)](LICENSE) [![Claude Code](https://img.shields.io/badge/Claude_Code-D97757?style=flat-square&logo=anthropic&logoColor=white)](https://claude.com/claude-code) ![Status](https://img.shields.io/badge/status-active-success?style=flat-square)

**Drafts for:**

![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)
![X](https://img.shields.io/badge/X-000000?style=for-the-badge&logo=x&logoColor=white)
![Substack](https://img.shields.io/badge/Substack-FF6719?style=for-the-badge&logo=substack&logoColor=white)
![Medium](https://img.shields.io/badge/Medium-12100E?style=for-the-badge&logo=medium&logoColor=white)
![GitHub%20Pages](https://img.shields.io/badge/GitHub%20Pages-181717?style=for-the-badge&logo=github&logoColor=white)
![Newsletter](https://img.shields.io/badge/Newsletter-2C2D72?style=for-the-badge&logo=minutemailer&logoColor=white)

A set of Codex and Claude Code skills for drafting technical writing across six formats from a single topic — **in your voice**, not generic LLM marketing voice. Plus an orchestrator that produces all formats in one pass.

Given a topic, one skill drafts for one format. Pick the format you want; the skill loads a shared voice profile, classifies the topic, and writes. Or invoke `repurpose-all` to get every format at once. The default voice profile in this repo is calibrated to Anuj Sadani ([asadani.github.io](https://asadani.github.io/)) — a Principal SDE writing about AI engineering, security, and engineering leadership. The interesting part isn't his voice; it's the **mechanism** for capturing yours. See [Make This Yours](#make-this-yours).

## What you get

Six format skills, one orchestrator, one shared voice profile, no marketing fluff:

| Skill                 | Format                                                  | Length        | Register                       |
|-----------------------|---------------------------------------------------------|---------------|--------------------------------|
| `linkedin-write`      | LinkedIn post (defaults to medium)              | 500-2400 ch   | Sharp / contrarian             |
| `twitter-write`       | Post or thread on X (defaults to opinion) | ≤280 ch or 3-7 tweets | Sharpest / most compressed     |
| `substack-write`      | Substack post                                           | 600-1200 w    | Sharp / contrarian             |
| `newsletter-write`    | Newsletter issue (subject + preheader + body)           | 300-600 w     | Between sharp and measured     |
| `medium-write`        | Medium article                                          | 1500-3000 w   | Measured engineer              |
| `github-page-write`   | HTML article with a reader-controlled light/dark toggle    | 1800-2800 w   | Measured engineer, long-form   |
| `repurpose-all`       | **Orchestrator** — one topic, drafts across every format you select, in one pass | varies | Adapts per format              |

## Why this differs from other writing skills

Most LinkedIn writing skills are built for marketers.

This one is built for engineers who write.

Marketing-shaped skills come with the whole funnel attached: a viral-post database to copy from, profile optimizers, engagement analytics, employee advocacy modules, follower-graph segmentation. The substance is buried under wrapping.

I stripped the wrapping.

**What this does that others don't:**

- **Six formats, one voice.** LinkedIn, Twitter/X, Newsletter, GitHub Pages, Medium, Substack all read from the same `shared/voice-rules.md`. Edit one file, every skill picks up the change.
- **Your voice is a file, not a slider.** No tone presets. The unit of truth is `shared/voice-samples.md`, populated with your real openings verbatim. The model pattern-matches against them.
- **Pet peeves enforced with regex.** A blacklist runs against every draft before delivery: em-dashes as sentence joiners, rule-of-three triplets, marketing words like "unlock" or "supercharge", engagement-bait closers like "drop a comment". Hits get regenerated, not shipped.
- **No marketing surface area.** No profile optimizer. No engagement analytics. No "best time to post" calculator. No viral-post database of other people's content. If it doesn't help you write better in your own voice, it isn't in here.
- **Built to fork.** The five files in `shared/` are example data, not prescription. `Make This Yours` is its own section in this README.

What you give up: this won't help you go viral. It will help you sound like yourself across six formats without writing six times.

## Install

Clone wherever you keep your tools:

```bash
git clone https://github.com/asadani/content-repurposer-skill.git
cd content-repurposer-skill
./install.sh --codex    # ~/.agents/skills/
./install.sh --claude   # ~/.claude/skills/ (also the default)
```

The installer links the seven skills to this checkout so both agents can share one copy. Run either command or both. Pass a path to use a custom target, such as `./install.sh /custom/skills/dir`. Start a fresh session if the skills do not appear.

You can also install the complete bundle into a project with the skills CLI:

```bash
npx skills add asadani/content-repurposer-skill --skill '*'
```

Use the clone-and-link installer above when you want to edit and reuse one profile across projects.

## Use

In Codex, open `/skills` or type `$` and search for `repurpose-all`. Codex may display it as `content-repurposer:repurpose-all`. In Claude Code, use `/repurpose-all` for the linked skill or `/content-repurposer:repurpose-all` for the plugin skill.

**Single-format invocations:**

```
Use linkedin-write to draft a post about why agentic systems fail in production despite passing benchmarks.

Use twitter-write — topic: AI shrinkflation in frontier models.

Use github-page-write for a write-up on the recent litellm supply chain attack.

medium-write — topic: contextual retrieval is a chunk-level upgrade, not a retrieval strategy.
```

Specify a length or mode when it matters. LinkedIn defaults to medium and X defaults to opinion.

**Repurpose across formats in one pass:**

```
Use repurpose-all on this topic: why most teams ship agentic systems that pass evals but fail in production.
```

Name the formats you want in the request, or invoke the skill without a selection to draft all six. Medium includes both Markdown and paste-ready HTML. GitHub Pages gets a Markdown skeleton. Use `github-page-write` for styled HTML.

**Nothing is auto-posted or auto-committed in any workflow.**

### Where drafts are saved

By default, skills save the selected drafts in a per-topic directory under `./drafts/` in your current workspace. Path convention:

```
./drafts/<YYYY-MM-DD>-<topic-slug>/
  linkedin.md
  twitter.md
  newsletter.md
  medium.md
  medium.html
  substack.md
  github-page.html or github-page.md # when github-page-write runs
  github-page-skeleton.md            # only when repurpose-all runs
```

Re-running the same topic on the same day suffixes with `-v2`, `-v3` so older drafts are preserved. `drafts/` is in `.gitignore` — it never gets committed to the plugin repo.

**Push-readiness:**
- LinkedIn, X, newsletter, and Substack → copy from the corresponding Markdown file.
- Medium → open `medium.html` in a browser and copy the rendered article into the editor.
- GitHub Pages → copy `github-page.html` as `<your-blog-slug>/index.html` into your blog repo and commit. Serve the blog checkout to preview template assets such as `/assets/article.css`.

### Emoji control

Default emoji level is **`low`** — most drafts contain zero emoji. To change for a single invocation, just say so:

```
Use linkedin-write — topic: ai shrinkflation — use medium emoji
Use twitter-write — topic: contextual retrieval — no emoji
repurpose-all — topic: agent failures in production — high emoji
```

Levels: `none` (zero, ever), `low` (one if genuinely useful), `medium` (1-2 per piece, may serve as section markers), `high` (per-bullet decoration). Each format has its own ceiling — see `shared/voice-rules.md`. Twitter caps at 1 emoji per tweet even at `medium`; LinkedIn never uses emoji as bullet leads.

## Example

This illustrative `linkedin-write` draft uses the default medium length. The scenario and figures are fictional.

**You:**

> Use linkedin-write to draft a post about why agentic systems pass evals but fail in production.

**Skill returns:**

```
─── POST ───
Evals measure what you remembered to test. Production measures what you forgot.

I've watched three agentic systems this year ship with 90%+ eval scores
and fail roughly half of the cases their first-week users threw at them.
The systems weren't broken. The evals were.

What the evals didn't catch:
- users who paste 8KB of unstructured email and expect a structured answer
- tool calls that succeed but return a shape the agent doesn't know how to consume
- retries that pile context and shift the model's behavior at turn 7
  in ways turn 1 never sees

You can't out-eval this. You can't generate adversarial sets that resemble
what real users do, because real users don't behave adversarially. They
behave indifferently. Most prod failures aren't attacks. They're inputs
nobody on the team thought to fabricate.

What I'd do instead: assign one engineer per week to read 50 real
production traces. No tooling. No dashboard. Just read them. The patterns
you'll find are not patterns your eval generator will produce.

The eval suite tells you what passes. The traces tell you what failed
before you knew to test for it.

─── ALTERNATE HOOK 1 ───
Same agent. 95% eval pass. 40% production fail. The systems aren't broken.
The evals are.

─── ALTERNATE HOOK 2 ───
Three agentic systems shipped this year with green dashboards and red
user feedback. The dashboards weren't lying. They were just measuring
the wrong thing.

─── META ───
characters: 1247
hashtags: none
hook pattern used: dichotomy
```

A few things this demonstrates about how the skill behaves:

- **First person, owned opinion.** "I've watched...", "What I'd do instead..." — never "we should" or "engineers must."
- **Real numbers.** "90%+ eval scores," "three agentic systems this year," "50 real production traces" — not "significantly worse" or "much faster."
- **No engagement-bait closer.** Ends with a callback to the opening dichotomy, not "What do you think?"
- **No em-dash sentence joiners, no rule-of-three triplets, no marketing words.** The regex sweep in `shared/pet-peeves.md` runs against every draft before delivery.

Browse the [tech site](https://tech.anujsadani.in/) for examples of the bundled author profile and its site template.

## How it works

```mermaid
flowchart LR
    T([Topic]) --> S{Pick skill}
    S -->|one format| Single[linkedin-write<br/>twitter-write<br/>newsletter-write<br/>medium-write<br/>substack-write<br/>github-page-write]
    S -->|multiple formats| Orch[repurpose-all]

    Voice[("shared/<br/><b>voice-rules</b><br/><b>voice-samples</b><br/><b>pet-peeves</b><br/><b>topic-modes</b><br/><b>platform-styles</b>")]

    Single <--> Voice
    Orch <--> Voice

    Single --> Draft[Draft + regex sweep<br/>pet-peeves]
    Orch --> Draft

    Draft --> Chat[Chat output<br/>post + alt hooks + meta]
    Draft --> Files[("drafts/<br/>YYYY-MM-DD-slug/<br/>linkedin.md · twitter.md<br/>newsletter.md · medium.md · medium.html<br/>substack.md · GitHub page draft")]

    Files -. manual copy .-> Platforms([LinkedIn · X · Substack<br/>Medium · Newsletter · Blog])

    classDef voice fill:#FDF1EB,stroke:#C85C2D,stroke-width:2px,color:#1A1714
    classDef files fill:#FAF8F5,stroke:#DDD9D0,color:#1A1714
    classDef platform fill:#EAF1FA,stroke:#2563A8,color:#1A1714
    class Voice voice
    class Files files
    class Platforms platform
```

**The five shared files (the unit of truth):**

| File                       | Purpose                                                                 |
|----------------------------|-------------------------------------------------------------------------|
| `shared/voice-rules.md`    | Voice register, per-format dial, emoji control, encouraged patterns, identity context |
| `shared/voice-samples.md`  | Verbatim openings/closings from real posts — calibration anchors        |
| `shared/pet-peeves.md`     | Hard blacklist (forced engagement, em-dashes, marketing hype) + regex   |
| `shared/topic-modes.md`    | Topic → mode map (security / agents / leadership / cost-infra)          |
| `shared/platform-styles.md`| Per-platform style: audience, technical depth, headline aggressiveness, density + precedence |

Each skill's `SKILL.md` is short and points at these shared files. Tweak the shared files and every skill picks up the change immediately — no per-skill duplication.

The shared files live in [`skills/repurpose-all/shared/`](skills/repurpose-all/shared/). The checkout exposes the same files at `shared/` and through links in the format skills. Copied installs use the files in the installed `repurpose-all` skill.

## Make This Yours

This repository includes Anuj's profile as a worked example. Personalize a fork or a separate clone so its profile can evolve alongside your writing.

| Edit | What goes there |
|---|---|
| [`shared/voice-rules.md`](skills/repurpose-all/shared/voice-rules.md) | Your audience, tone, editorial rules, and optional blog destination. Start with the [blank profile](examples/voice-rules.md). |
| [`shared/voice-samples.md`](skills/repurpose-all/shared/voice-samples.md) | A few openings and closings you wrote. Use excerpts that show your cadence. |
| [`shared/pet-peeves.md`](skills/repurpose-all/shared/pet-peeves.md) | The phrases and patterns you avoid. Update the regex checks to reflect those preferences. |
| [`shared/topic-modes.md`](skills/repurpose-all/shared/topic-modes.md) | How your tone or structure changes by subject. Edit any references to those mode names in the format guides when renaming them. |
| [`shared/platform-styles.md`](skills/repurpose-all/shared/platform-styles.md) | How much background, technical detail, and structure your audience expects on each platform. Keep the platform keys and scales. |

For a static blog, specify the site and its HTML template or local article guidelines in your profile or request. The standalone blog skill saves Markdown when a template is unavailable.

Keep the skill folder names, matching `name` fields, and relative paths between skills together. When installing through a directory CLI, select all seven skills so the format guides and shared voice files are available. Keep drafting and publishing separate so authors can review their work before posting.

Install from your fork or clone and try a source you already know:

> Use repurpose-all on the attached article. Draft a short LinkedIn post and a newsletter. Use the author profile in this checkout.

Check that the two drafts reflect your voice and contain the same facts. Add a generator only if you routinely need to set up multiple profiles.

## Plugin manifest

The repo includes `.claude-plugin/plugin.json` for compatibility with Claude Code's plugin marketplace system. The simpler symlink-into-skills-dir install (above) bypasses the marketplace and works without registering the plugin anywhere.

## What's deliberately NOT in here

- **Auto-publish integrations.** No LinkedIn API, no Substack API, no Twitter API, no Publora. The skill drafts; you review and post manually. This is intentional — content posted on autopilot is content nobody reads twice.
- **Self-reference / backlink suggestions.** No "as I argued in my previous post" auto-injection.
- **LinkedIn-marketing tooling** (profile optimizer, thread monitor, engager analytics, employee advocacy programs). Those belong in a different tool aimed at marketers.

A note on `repurpose-all`: the orchestrator exists but is **not** the default workflow. Each format usually deserves its own attention, and cross-posting the same thing to all six is often the wrong call. Use the orchestrator when a topic is genuinely worth multiple platforms; use single-format skills the rest of the time.

If you want any of these, fork and add them.

## License

Apache 2.0. See [LICENSE](./LICENSE).

The `shared/voice-rules.md`, `shared/voice-samples.md`, and `shared/topic-modes.md` files in this repo encode Anuj Sadani's voice profile and are provided as an example. If you publish a fork, please replace these with your own voice before publishing or distributing.

## Credits

Built by [Anuj Sadani](https://asadani.github.io/). The mechanism distills lessons from a handful of LinkedIn-writer skills floating around in the Claude Code ecosystem — voice-rule structure, draft-then-approve flow — with the marketing-influencer surface area stripped off.
