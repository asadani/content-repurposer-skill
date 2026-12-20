---
name: github-page-write
description: Draft a long-form article for GitHub Pages or another static blog. Use the author's HTML template when configured, or deliver portable Markdown.
---

# github-page-write

Draft a long-form article using the author's voice profile and the destination site's conventions.

## Step 1 — Load context (mandatory, in this order)

Resolve references from this SKILL.md. For `shared/` files, use the local `shared/` link when available, or read the same files under `../repurpose-all/shared/` in a copied installation. If neither location is present, install the complete bundle from the repository.

Read these files. Do not skip.

1. `shared/voice-rules.md`
2. `shared/voice-samples.md`
3. `shared/pet-peeves.md`
4. `shared/topic-modes.md`
5. `shared/platform-styles.md`

## Step 2 — Resolve the destination and output

1. Follow an explicit Markdown request. Otherwise, if the user or profile supplies a site and template, use that template and the site's article conventions.
2. Apply the Anuj preset below only when the request targets that site or the active voice profile selects it and the request leaves the destination open.
3. Without a usable template, save `github-page.md` with a title, dek, sections, and references. Include frontmatter only when the user or the site's guidance defines it. If delivering Markdown because the template could not be loaded, mention that in the handoff.

### Anuj's tech site preset

For `tech.anujsadani.in`, read the `asadani/asadani.github.io` checkout's `_template/article.html` and article guidance in `CLAUDE.md`. Use the workspace checkout or the project registry. Follow the current template for markup and asset paths. If the checkout is unavailable, retrieve those files from GitHub:

```bash
gh api repos/asadani/asadani.github.io/contents/CLAUDE.md -H 'Accept: application/vnd.github.raw+json'
gh api repos/asadani/asadani.github.io/contents/_template/article.html -H 'Accept: application/vnd.github.raw+json'
```

Preserve the site header, theme initialization script, nav toggle, toggle wiring, and stylesheet links. Use the template's CSS variables for theme-dependent colors. The intended site route is `<topic-slug>/index.html`.

## Step 3 — Pick slug

Use a supplied slug or derive one in kebab case. Use the same slug in the canonical URL, social metadata, and structured data. Keep the draft in the output directory below.

## Step 4 — Draft the post

Voice register: **measured engineer**, still opinionated. Long-form: target 8-12 min reading time (~1800-2800 words). Apply `topic-modes.md` to adjust register for the specific topic.

Apply the **github-page** row from `shared/platform-styles.md`: technical depth 5 (full code, internals, tables — the reader may run the code and arrived deliberately), headline aggressiveness 2 (plain, accurate, SEO-clear title — not a curiosity-gap), density 5 (the canonical, densest version of the argument). Honor the precedence rules in that file — `voice-rules.md`/`pet-peeves.md` are absolute, and topic mode can raise (never lower) substance.

For other destinations, use the sections and components appropriate to the topic and the site's conventions. The Anuj preset uses this structure:

1. **Hero block** — eyebrow label, H1 title, one-sentence deck, and article metadata using the actual publication date or a clearly identified draft date.
2. **Optional banner** — accent-bg card with a one-line thesis or context note.
3. **Numbered sections** (8-12 of them) — each begins with an uppercase section-label and a serif H2.
4. **Side-by-side or comparison table** when there's a dichotomy.
5. **Plain-english explainer card** for any concept a non-specialist might miss (`.plain-english`, numbered `.pe-num` circles).
6. **Callout** for warnings/asides (`.callout`, 3px accent left border).
7. **Code blocks** for technical content — use the documented dark code-block style with token classes (`.tok-key`, `.tok-val`, `.tok-cmt`, `.tok-str`).
8. **Closer section** — "The Frame to Leave On" / "The Short Version" / similar — 3-line distillation.
9. **Footer** — keep the template's site navigation and reference area.

**Apply all rules from `shared/voice-rules.md` and avoid every pattern in `shared/pet-peeves.md`** (full paths in Step 1). Cite real numbers. First-person. Code over diagrams when technical.

**Emoji:** follow the Emoji Control section in `shared/voice-rules.md`. Default level is `low` — long-form blog posts should rarely contain emoji. Override only if the user explicitly asks.

## Step 5 — Render when using a template

Fill the template's placeholders with real content. Generate canonical and structured metadata from the actual destination and known publication details. Escape HTML attribute values and serialize JSON-LD as valid JSON. Preserve the template's class names and asset references, including `/assets/article.css` for Anuj's site.

Remove unused template sections. Use the site's documented components for additional sections.

## Step 6 — Pre-delivery checks

1. Run the regex sweep from `shared/pet-peeves.md`. Any hit → rewrite the offending paragraph.
2. Confirm: no `—` (em-dash) joining clauses; no rule-of-three; first-person throughout.
3. Confirm: every quantitative claim has a number or is labeled anecdotal.
4. For HTML, verify that the document is complete, every placeholder is resolved, and the site's required assets are retained. If present, parse the JSON-LD and compare its values with the page metadata.
5. Confirm: style profile applied — depth 5 (full code/tables), a plain accurate title (not a curiosity-gap), and the densest long-form version, per the github-page row in `shared/platform-styles.md`.

## Step 7 — Save and deliver

Use the supplied output directory or `./drafts/<YYYY-MM-DD>-<topic-slug>/`. Save the article as `github-page.html` for a template-backed draft or `github-page.md` for Markdown.

If the default directory already exists, use the next available suffix (`-v2`, `-v3`, and so on).

**Print in chat:**

- The topic slug.
- Reading-time estimate.
- The full save path.
- Emoji level: `<none | low | medium | high>`.
- Intended site path and any preview dependency. Site-root assets such as `/assets/article.css` resolve when served from the blog checkout or deployed site.

Do not auto-commit to the blog repo.
