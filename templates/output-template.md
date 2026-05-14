# Ad Copies Output Template

## Format Specification

The output file follows this exact structure. The ad-writer must generate content matching this format.
**All ad copy is English (US) only. No PT-BR. No bilingual dual-column format.**
Mechanism names come FROM the input reference ads -- reuse the exact names, never invent new ones. If the reference is PT-BR, translate literally to English (e.g., "truque caseiro" → "homemade trick"; "receita de canela" → "cinnamon recipe").

---

```markdown
# Ad Copies -- Generated {YYYY-MM-DD HH:mm}

**Source:** {Number} reference ads analyzed from {market/niche description}
**Pipeline:** Invisible Structure 8-Layer Analysis
**Brains Active:** {List of copywriter brains used across all 10 ads}
**Language:** English (US) only
**Format:** Format A (HOOK / BODY / CTA labels)

---

### Ad 1: {Descriptive Title}

**Brain Fusion:** {2-3 primary copywriter brains channeled}
**Target Awareness:** {Level: Most Aware / Product Aware / Solution Aware / Problem Aware / Unaware}
**Sophistication Stage:** {1-5}
**Hook Pattern:** {Pattern name from catalog}
**Emotional Engine:** {Engine name: fear-to-hope / curiosity-to-revelation / etc.}
**Framework:** {PAS / AIDA / BAB / RMBC / etc.}
**Mechanism:** {Mechanism name -- FROM the input reference ads, translated literally to English if reference was PT-BR}

---

**HOOK:**

{Hook text in US English. 1-3 sentences. Niche power words in the first 1-2 sentences. Voiceover-ready.}

**BODY:**

{Body text in US English. Whatever length the ad needs. Mechanism name from the input references. Conversational US English tone.}

**CTA:**

{CTA text in US English. Crystal clear action. Default button label: "Learn More".}

---

**Scorecard:**

| Dimension | Score | Justification |
|-----------|-------|---------------|
| Hook | X/10 | {1-sentence explanation} |
| Credibility | X/10 | {1-sentence explanation} |
| CTA | X/10 | {1-sentence explanation} |
| Originality | X/10 | {1-sentence explanation} |
| **Total** | **XX/40** | |

---

### Ad 2: {Descriptive Title}
{... same format ...}

---

{Repeat for Ads 3-10}

---

## Aggregate Scorecard

| Dimension | Average | Best Ad | Worst Ad |
|-----------|---------|---------|----------|
| Hook | X.X/10 | Ad {N} (X/10) | Ad {N} (X/10) |
| Credibility | X.X/10 | Ad {N} (X/10) | Ad {N} (X/10) |
| CTA | X.X/10 | Ad {N} (X/10) | Ad {N} (X/10) |
| Originality | X.X/10 | Ad {N} (X/10) | Ad {N} (X/10) |
| **Overall** | **X.X/10** | | |

## Top 3 Ads (by Total Score)

| Rank | Ad | Title | Score | Why It Wins |
|------|----|-------|-------|-------------|
| 1 | Ad {N} | {Title} | XX/40 | {1-sentence reason} |
| 2 | Ad {N} | {Title} | XX/40 | {1-sentence reason} |
| 3 | Ad {N} | {Title} | XX/40 | {1-sentence reason} |

## Pattern Distribution

| Pattern Used | Ads Using It |
|-------------|-------------|
| {Hook Pattern 1} | Ad {N}, Ad {N} |
| {Hook Pattern 2} | Ad {N} |
| ... | ... |

## Generation Notes

- Total words generated: {sum}
- Average words per ad: {average}
- Awareness levels covered: {list}
- Unique hook patterns used: {count}/10
- Brain combinations used: {count} unique combinations
- Mechanism names used: {list -- from input references, translated to English if reference was PT-BR}
```

---

## Adaptive Hook Format

The ad structure has 2 valid formats depending on whether the hook layer has run.
ALL layers MUST detect which format the ad uses and PRESERVE it.
**Both formats are English-only. No PT-BR versions anywhere.**

### Format A: Standard (before the hook layer runs)

Every ad carries three uppercase structural labels: `**HOOK:**`, `**BODY:**`, `**CTA:**`. The text under each label is English US ad copy.

```markdown
**HOOK:**

{hook text}

**BODY:**

{body text}

**CTA:**

{cta text}
```

Used by: the acquire phase of `*solo-generate` and `*solo-transmute` (before the hook layer runs).

### Format B: Multi-Hook (after the hook layer)

The ad text is split into labeled sections: 4 hooks (1 primary + 3 alternatives) + body + CTA.

```markdown
**Primary Hook (Revised):**
{enhanced primary hook text}

**Alternative Hook A:**
{alternative hook A text}

**Alternative Hook B:**
{alternative hook B text}

**Alternative Hook C:**
{alternative hook C text}

**Body:**
{body text}

**CTA:**
{CTA text}
```

For `*solo-sexy`, the primary label is `**Primary Hook (Sexy):**` instead of `**Primary Hook (Revised):**`. All other labels are identical.

Used by: any output after the hook layer has run. `*solo-sexy` starts in Format B from the acquire phase onward.

### Rules for ALL layers

1. **Only the hook layer changes hook COUNT.** It transforms Format A (1 hook) into Format B (4 hooks).
2. **All other layers (body, cta, upgrade, pictures, loops, triggers) may alter the TEXT of all existing hooks, but NEVER change the COUNT.**
   - If the ad has 4 hooks: apply textual changes to ALL 4 hooks + body + CTA.
   - If the ad has 1 hook: apply textual changes to that 1 hook + body + CTA.
3. **Detection rule:** If the ad contains `**Primary Hook (...):**` markers, it is Format B. Otherwise it is Format A.
4. **Output rule:** The output format MUST match the input format. Never drop hooks. Never add hooks (unless you are the hook layer).
5. **No Portuguese labels anywhere.** All structural labels are English-only.

---

## Key Rules

1. **English-only output is mandatory.** Every ad is written in US English. There is no PT-BR version, no bilingual dual column, no "Portuguese first".
2. **Structural labels are mandatory on every ad.** Format A uses `**HOOK:**` / `**BODY:**` / `**CTA:**` (uppercase). Format B uses `**Primary Hook (Revised|Sexy):**` / `**Alternative Hook A/B/C:**` / `**Body:**` / `**CTA:**` (mixed case).
3. **Mechanism names come FROM the input reference ads.** If references say "pancreas parasite", "seven second bedtime trick", "cinnamon recipe" — use those exact names. If the reference is PT-BR ("parasita do pâncreas", "truque caseiro", "receita de canela"), translate literally to English — never invent new names.
4. **Power words in the hook.** Niche-specific power words (extracted from references during decode, translated literally if reference was PT-BR) must appear in the first 1-2 sentences of every hook.
5. **Scorecards are per-ad.** One scorecard per ad, four dimensions (Hook, Credibility, CTA, Originality), 1-10 each.

---

## Validation Checklist (for @ad-writer-light-chief)

Before delivery, verify:
- [ ] Exactly 10 ads present
- [ ] Each ad is English-only (no PT-BR text anywhere in the ad copy)
- [ ] Each ad has the three uppercase labels `**HOOK:**`, `**BODY:**`, `**CTA:**` (Format A) OR the Format B labels if the hook layer has been applied
- [ ] All mechanism names trace back to the reference ads (translated literally if reference was PT-BR)
- [ ] Power words appear in the first 1-2 sentences of every hook
- [ ] No two ads share the same opening sentence
- [ ] Each ad has hook + body + CTA (via the labels)
- [ ] No ad >40% similar to any reference ad
- [ ] No placeholder text or meta-commentary in ad bodies
- [ ] ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy (all other numbers spelled out as words)
- [ ] ZERO em dashes in ad copy (periods or commas only)
- [ ] No Portuguese labels anywhere (Hook Original, Hook Alternativo, Corpo, etc.)
- [ ] All scorecards complete (4 dimensions each)
- [ ] Aggregate scorecard calculated
- [ ] Top 3 identified
