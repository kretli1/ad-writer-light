# ad-writer-light Squad

> Vertical solo ad-writing squad. 8 same-niche generation commands (4 single + 4 batch) + 1 cross-niche mode (`*cross-transmute`, single + batch). Every command runs one or more vertical solo pipelines, each at standalone depth. Batches are N independent vertical runs (NOT a horizontal pipeline). No isolated revisions, no rebuilds.

## Quick Reference

- **Entry point:** @ad-writer-light-chief (orchestrator)
- **SOLO-GENERATE:** `*solo-generate {niche}` — 1 ad (Invisible Structure) + all 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Output: `output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md`
- **SOLO-TRANSMUTE:** `*solo-transmute {niche} [{ref_index}]` — 1 ad transmuted against reference #{ref_index} (**default: RANDOM** reference from the pool; pass an explicit integer to override) + all 7 layers. Output: `output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md`
- **SOLO-SEXY:** `*solo-sexy {niche}` — 1 sexy ad (1 unique Power Combo) + all 7 layers. Hook/body/cta/upgrade DO run on sexy output here, gated by SEXY PRESERVATION RULES (see Trade-off section). Output: `output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md`
- **SOLO-AWARE:** `*solo-aware {niche} [{stage}]` — 1 ad calibrated to ONE Schwartz awareness stage + all 7 layers. `{stage}` accepts a number 1-5 OR a name (`unaware`/`problem`/`solution`/`product`/`most`); **default: `problem` (Problem-Aware)**, always logged in the header. The stage reconfigures ONLY the acquire phase (lead type, mechanism timing, proof load, CTA temperature, length anchor); the 7 layers are identical to solo-generate and preserve the stage calibration. Output: `output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage}/ad-copy.md`
- **SOLO-GENERATE-BATCH:** `*solo-generate-batch {niche} {count}` — N independent vertical solo-generate runs (count 1-30). Lead brain rotates across iterations; opening hook wording differs per iteration. Each ad gets all 7 layers at standalone depth. Output folder: `output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-gen.md` + `SUMMARY.md`.
- **SOLO-TRANSMUTE-BATCH:** `*solo-transmute-batch {niche} {count}` — N independent vertical solo-transmute runs (count 1-30). Iteration K maps to reference `#((K-1) mod ref_count) + 1`. Each ad gets all 7 layers. Output folder: `output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-tmt{NN}.md` + `SUMMARY.md`. Soft-warn if count not multiple of ref_count.
- **SOLO-SEXY-BATCH:** `*solo-sexy-batch {niche} {count}` — N independent vertical solo-sexy runs (count 1-30). Sexy Canvas decode runs ONCE for the whole batch. Each iteration uses 1 unique Power Combo (winning → absent → synthesized); all 7 layers per iteration with SEXY PRESERVATION RULES + Combo Coherence /10 re-eval. Format B with 4 hooks per ad. Output folder: `output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-sexy.md` + `SUMMARY.md`.
- **SOLO-AWARE-BATCH:** `*solo-aware-batch {niche} {count}` — N independent vertical solo-aware runs (count 1-30). Stage rotation is the primary diversity axis: iteration K maps to stage `[unaware, problem, solution, product, most][((K-1) mod 5)]`. `count=5` = the full awareness ladder (1 ad per stage, funnel order); lead brain rotates within a stage when it recurs. Output folder: `output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-aware-{stage}.md` + `SUMMARY.md` (grouped by stage). Soft-warn if count > 15; SUMMARY notes when count is not a multiple of 5.
- **CROSS-TRANSMUTE (cross-niche):** `*cross-transmute {source_niche} {target_niche}` — port 1 champion ad from a SOURCE niche to a DIFFERENT TARGET niche. Source supplies the invisible STRUCTURE + FORMAT only (decoded into `source-spine.md`); all audience-facing vocabulary (mechanisms/avatar/villains/proof/CTA, power words, length band) comes from the TARGET niche. After acquire the operating niche is the target for all 7 layers. Requires `input/{source_niche}/champion-ad.md` AND a decoded `input/{target_niche}/reference-ads.md`. Output: `output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/ad-copy.md` (+ `source-spine.md`).
- **CROSS-TRANSMUTE-BATCH:** `*cross-transmute-batch {source_niche} {target_niche} {count}` — N independent cross-transmute runs (count 1-30) from the SAME champion into the SAME target niche. Source spine decoded ONCE and shared; lead brain + target mechanism angle rotate per iteration. Output folder: `output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/` with shared `source-spine.md` + N × `ad-NN-xfrom.md` + `SUMMARY.md`. Soft-warn if count > 15.
- **Utilities:** `*niches` (list niches in input/) · `*help` (show this menu)
- **Mode:** YOLO after niche and count are confirmed — zero user interaction during execution
- **Niche-agnostic:** Works with ANY niche. Everything is organized by niche folder.

## Copywriter Council (adversarial review)

A second capability layered on top of the 8 generation commands. It is a DIFFERENT paradigm: where the generation commands refine VERTICALLY (7 collaborative layers), the council reviews ADVERSARIALLY (Team do Mal vs Team do Bem + Judge). EVERY clone plays both sides — an evil version that only attacks (Team do Mal) and a good version that only defends (Team do Bem). Adds 3 commands:

- **CLONE-COPYWRITER:** `*clone-copywriter {name}` — builds a reusable AI clone of a real copywriter from their podcast transcripts. Reads `input/copywriters/{name}/*.md`, distills the methodology, writes `data/copywriters/{name}/methodology-profile.yaml`, and scaffolds `agents/council/council-{name}.md` from `agents/council/_council-clone-template.md`. Delegated to @podcast-decoder (mirrors the @pattern-decoder precedent). One copywriter per run.
- **COUNCIL:** `*council {niche} [{ad_source}]` — submits a champion ad to the council. All clone agents load (glob `agents/council/council-*.md` minus `_council-clone-template.md` and `council-judge.md`). The whole roster runs 3 stages: **Stage 1** every clone attacks as Team do Mal (evil mask, `prosecution_lens`); **Stage 2** every clone defends as Team do Bem (good mask, `defense_lens`); **Stage 3** a single cross-rebuttal. In BOTH stages every clone ALWAYS quotes both a line it judged CERTO and a line it judged ERRADO (bilingual `[EN]`/`[PT]`), and states how it would fix each ERRADO line. Then @council-judge declares the winning TEAM (Mal/Bem/Split) and **always rewrites the ad** — STRONG rewrite if Mal wins (apply surviving critiques), MINIMAL POLISH if Bem wins (ship near-verbatim), MIXED if Split. The rewrite is delivered **in Portuguese first** (`refined-ad-pt.md`) for the user to review; after the user's OK it is translated to English (`refined-ad-en.md`). Output folder: `output/{niche}/council-{YYYYMMDD-HHmm}/` with `debate-transcript.md` + `verdict.md` + `refined-ad-pt.md` (+ `refined-ad-en.md` after approval).
- **COUNCIL-ROSTER:** `*council-roster` — lists the clones created so far (each one fields both a Team do Mal seat and a Team do Bem seat).

**Champion ad source (resolution order):** (1) `{ad_source}` path if it points at an existing file (e.g. a prior generation output); (2) else `input/{niche}/champion-ad.md` (default); (3) else halt and ask the user to paste it.

**No team split (no RNG):** there is no division of clones between teams. The ENTIRE roster fields Team do Mal (every clone in evil mode, attacking) AND Team do Bem (the same clones in good mode, defending). `debate_temperament` no longer assigns a side — it is informational flavor only (how aggressively a clone attacks / how stubbornly it defends).

**Minimum council size:** 0 clones → halt (run `*clone-copywriter`). 1 clone → valid: it attacks as its evil self and defends as its good self (a self-debate between its two masks; banner `mode: solo-roster (1 clone)`). 2+ clones → full debate, both teams fielded by the whole roster.

**Bilingual rule:** the debate transcript and verdict are INTERNAL analysis and MAY be PT-BR or EN. Every champion line quoted in them comes bilingual — an `[EN]` line followed by a faithful `[PT]` translation — so the analysis reads fast. Each clone entry ALWAYS surfaces BOTH a line it judged CERTO and a line it judged ERRADO (never one-sided), and for every ERRADO line it states "Como eu consertaria". The **refined ad is delivered in Portuguese first** (`refined-ad-pt.md`) for the user to review and approve; ONLY after the user's OK is it translated into `refined-ad-en.md`, which is ad copy and obeys EVERY universal rule below (English-only, Format B, voiceover, zero standalone digits, zero em-dashes, "Learn More" button, mechanism names from champion/reference vocabulary only). The Judge runs the `ad-quality-gate` OUTPUT subset (OG-02/02b/02c/03/04/06/09/10/11/12/13/14; skips the cross-ad OG-01/05/07) on the **English** version before shipping. Both files are kept.

**The refined ad does NOT pass through the 7-layer pipeline** — the Judge produces it directly. This was a deliberate design choice (council critique → Judge rewrite is self-contained).

## Trade-off: Sexy + 7 Layers

Sexy mode applies hook/body/cta/upgrade to the sexy output. To prevent these layers from degrading the Power Combo coherence the sexy specialist enforced, every layer running on sexy output is gated by SEXY PRESERVATION RULES.

**Compensations baked into `tasks/run-solo-sexy-pipeline.md`:**
- Every layer running on sexy output has a SEXY PRESERVATION RULES block that forces the layer to:
  - Preserve the Power Combo (each layer's edits must continue serving the combo's triggers)
  - Preserve the archetype voice (Rebel still sounds like Rebel)
  - Preserve the Sexy Canvas Map AS-IS (never modified by any layer)
  - Preserve the 5-Layer Framework Answers AS-IS
  - Preserve the mechanism name verbatim
  - Respect the ZERO-COMPLIANCE authorizations (cure/reversal/villains/identity aggression NOT softened to chase compliance scores)
- A **Combo Coherence** gate (5th dimension of the sexy /50 scorecard, /10 sub-score) is re-evaluated after EVERY layer. Drop below 7/10 triggers a retry (max 2 per layer) with reinforced preservation language.
- Upgrade layer is the highest CC-drop risk (sub-persona psychology can drift from archetype voice). The instruction explicitly tells the upgrade layer to reconcile sub-persona with archetype, NOT replace it.

**Risk acknowledged:** a fully-revised sexy ad will be less "raw" than a hands-off sexy pipeline. The trade-off is workflow symmetry across the 3 modes (same 7 layers always).

## CRITICAL: English-Only Output (US Direct-Response Market)

**ALL ad copy output produced by this squad is English (US) only. No PT-BR in the ad text.**

This rule applies to EVERY command: `*solo-generate`, `*solo-transmute`, `*solo-sexy`, `*solo-aware`.

Pattern artifacts (`data/{niche}/pattern-analysis.yaml`, `data/{niche}/synthesis-brief.md`, `data/{niche}/sexy-canvas-analysis.yaml`, `data/{niche}/sexy-synthesis-brief.md`) are ALSO English-only.

### Section Labels — MANDATORY in every ad

**Format A** (before the hook layer runs — only the acquire phase of `*solo-generate` and `*solo-transmute`):

```
**HOOK:**
[hook text]

**BODY:**
[body text]

**CTA:**
[cta text]
```

**Format B** (after the hook layer runs, OR from acquire onward in `*solo-sexy`):

```
**Primary Hook (Revised):**
[primary hook text]

**Alternative Hook A:**
[alt hook A text]

**Alternative Hook B:**
[alt hook B text]

**Alternative Hook C:**
[alt hook C text]

**Body:**
[body text]

**CTA:**
[cta text]
```

For `*solo-sexy`, the primary slot is `**Primary Hook (Sexy):**` (replacing "Revised") and a Sexy Canvas Map block follows the ad. Detection rule: if the ad contains `**Primary Hook (...):**` markers → Format B.

### Reference ads — bilingual input accepted

References in `input/{niche}/reference-ads.md` can be PT-BR or EN-US. The pattern-decoder/sexy-decoder mentally translates PT-BR to English before extracting patterns, mechanism names, power words, and emotional jobs. All generated output is English.

### Mechanism names — reference-derived

Mechanism/gimmick names MUST come from the literal vocabulary of the reference ads. If PT-BR, translate literally to English. Never invent. Never improve. Examples: "truque caseiro" → "homemade trick"; "receita viral de canela" → "viral cinnamon recipe"; reuse English terms verbatim (e.g., "GLP-1 parasite").

### Voiceover rule

All ad copy is spoken audio narration. Use "hear" / "listening" / "you hear" — NEVER "read" / "reading". `[[feedback_voiceover_narration]]`

## CRITICAL: Ad Copy Formatting Rules (applies to ALL generation and revision output)

- **STANDALONE NUMBERS must be spelled out as words.** "two hundred thirty" (NOT "230"), "eighty cents", "sixty-seven years old". Lab values: "A1C of six point one" (NOT "A1C of 6.1"). EXCEPTION — medical/scientific acronyms keep digits: GLP-1, SGLT-2, DPP-4, HbA1c, A1C, B12, type 2 diabetes, COVID-19. Rule: if the digit is part of a NAME (standardized, capitalized, hyphenated), keep it; if it's a VALUE someone reports (glucose reading, price, age, duration, percentage), spell it out.

- **ZERO EM DASHES (—) in ad copy.** Use periods, commas, or line breaks.

- **NEVER reference button color, animation, shape, position, or size.** Forbidden adjectives include any color (amarelo/yellow/blue/red/green/black/gold/orange/gray/purple/silver/pink), any animation (piscando/flashing/blinking/pulsing/glowing), any shape (round/square), any size (big/small). The actual button may not match. GOOD: "Tap the button below". GOOD: "Click the link below". BAD: "Tap the yellow button" / "Tap the flashing button".

- **NEVER invent custom button labels.** Default: **"Learn More"**. Other valid Meta button labels (only if the actual ad uses them): Sign Up, Shop Now, Book Now, Download, Get Offer, Get Quote, Contact Us, Subscribe, Send Message. Forbidden: "Watch Now", "Validate Now", "Get Recipe", "Athens Now", "Italian Ritual", etc. — all inventions.

- **NEVER invent mechanism names, gimmick names, place names, authority sources, or branded elements.** ALL named elements in ads must be DERIVED from the literal vocabulary of the input reference ads. The test: before writing any named element, ask "Does this exact word or phrase appear in the input reference ads?" If NO → use the actual reference vocabulary. This applies to body mechanisms, Hook Gimmick Names ([Modifier] + [Object] + [Action]), place names, authority sources (researchers, institutions, awards), and time anchors specific to a story.

- **EVERY scarcity/urgency claim MUST carry a credible, stated reason (a "why").** Any time the copy invokes scarcity or urgency (temporal deadline, limited quantity, censorship/removal, "act now", "closing soon", "last chance", "they keep taking this down"), it MUST be paired with a believable, clear, easy-to-explain reason the listener can grasp in one breath and find plausible. Examples: deadline → "the free access window closes when the advertorial comes down"; limited → "each batch is hand-made"; removal → "the platform flags the claim". A reason-less urgency/scarcity claim is FORBIDDEN — if you cannot articulate a credible why, delete the claim and fall back to consequence-of-inaction or curiosity urgency (both carry their own built-in reason). Enforced by gate OG-14. `[[feedback_justified_scarcity_urgency]]`

These rules are NON-NEGOTIABLE and apply to ALL output from `*solo-generate`, `*solo-transmute`, `*solo-sexy`, `*solo-aware`.

## CRITICAL: Adaptive Hook Format

The ad output format varies depending on whether the hook layer has run. Both formats use English labels exclusively.

### Format A — Standard (acquire phase output only, before hook layer)
Every ad has `**HOOK:**` / `**BODY:**` / `**CTA:**` uppercase English labels.

Used by: acquire-ad-generate and acquire-ad-transmute phases ONLY (before hook layer runs).

### Format B — Multi-Hook (after hook layer, OR from acquire onward in sexy)
Ad is split into 4 hook slots + body + CTA, using the exact labels listed above. Used after the hook layer runs in `*solo-generate`, `*solo-transmute`, and `*solo-aware`. Used from acquire onward in `*solo-sexy` (sexy starts in Format B and stays Format B).

### Rules
1. **Only the hook layer changes hook COUNT.** Transforms Format A (1 hook) → Format B (4 hooks). In `*solo-sexy`, hook count is 4 from acquire.
2. **All other layers preserve hook COUNT.** If Format B (4 hooks) → 4 hooks out. If Format A (1 hook) → 1 hook out (only possible mid-pipeline before hook layer; final output is always Format B since all 3 solos run the hook layer).
3. **Detection:** `**Primary Hook (Revised):**` or `**Primary Hook (Sexy):**` markers → Format B. Otherwise → Format A.
4. **All labels are English-only.**

## CRITICAL: Word Count Rule

LENGTH PARITY is enforced via `+/- 20%` band per pipeline:
- `*solo-generate`: target = avg word count of reference ads
- `*solo-transmute`: target = word count of reference #{ref_index}
- `*solo-sexy`: target = acquired word count (from sexy acquire phase)

Every layer must stay within `[0.80 × target, 1.20 × target]` after applying. Per-layer growth cap: +10% over incoming. Pictures and loops are the highest-risk layers — apply compression discipline hard there.

## CRITICAL: Niche Handling

- If user specifies niche in command (e.g., `*solo-generate diabetes`), go YOLO immediately.
- If user does NOT specify niche, **ASK which niche** before proceeding.
- List available niches from `input/` subfolders.
- If niche folder doesn't exist yet, ask user to paste reference ads and create it.

## Folder Structure (per niche)

```
input/{niche}/reference-ads.md                                              # 10+ winning ads pasted by user
data/{niche}/pattern-analysis.yaml                                          # 8-layer decode (auto-created by *solo-generate / *solo-transmute / *solo-aware and their batch variants)
data/{niche}/synthesis-brief.md                                             # Emotional blueprint (auto-created)
data/{niche}/sub-personas.yaml                                              # Sub-persona profiles (auto-created by upgrade layer)
data/{niche}/sexy-canvas-analysis.yaml                                      # 14-trigger map per ref + Power Combos (auto-created by *solo-sexy / *solo-sexy-batch)
data/{niche}/sexy-synthesis-brief.md                                        # Sexy generation brief (auto-created)
output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md                     # *solo-generate output (1 ad)
output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md            # *solo-transmute output (1 ad; NN = zero-padded ref_index)
output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md                         # *solo-sexy output (1 ad)
output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage}/ad-copy.md                # *solo-aware output (1 ad; stage = unaware|problem|solution|product|most)
output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/ad-{NN}-gen.md           # *solo-generate-batch per-iteration files (N ads)
output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/SUMMARY.md               # *solo-generate-batch index file
output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/ad-{NN}-tmt{NN}.md      # *solo-transmute-batch per-iteration files (N ads)
output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/SUMMARY.md              # *solo-transmute-batch index file
output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/ad-{NN}-sexy.md              # *solo-sexy-batch per-iteration files (N ads, 1 unique Power Combo each)
output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/SUMMARY.md                   # *solo-sexy-batch index file
output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/ad-{NN}-aware-{stage}.md    # *solo-aware-batch per-iteration files (N ads, stage cycles unaware→problem→solution→product→most)
output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/SUMMARY.md                  # *solo-aware-batch index file (grouped by stage as a funnel)
```

### Cross-niche folders (source champion in → target-niche outputs)

```
input/{source_niche}/champion-ad.md                                                                  # the source winning ad ported FROM (required by *cross-transmute; same file the council uses)
data/{target_niche}/pattern-analysis.yaml                                                            # TARGET decode (auto-created on first cross run if missing)
data/{target_niche}/synthesis-brief.md                                                               # TARGET emotional blueprint (auto-created)
output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/source-spine.md            # decoded invisible structure of the source champion (audit artifact)
output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/ad-copy.md                 # *cross-transmute output (1 target-niche ad)
output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/source-spine.md      # shared spine, decoded ONCE for the whole batch
output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/ad-{NN}-xfrom.md     # *cross-transmute-batch per-iteration files (N target-niche ads)
output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/SUMMARY.md           # *cross-transmute-batch index file
```

The cross-niche output lives under the TARGET niche (the ad is a target-niche asset); the folder name records the source it was ported from. `champion-ad.md` is the same per-niche file the council uses, so a niche's champion can be both debated and ported.

Single runs create folders containing a single `ad-copy.md`. Batch runs create dedicated batch folders containing N per-iteration files + `SUMMARY.md`.

### Council folders (cross-niche clones + per-niche debates)

```
input/copywriters/{name}/*.md                                              # podcast transcripts pasted by user (clone input)
input/{niche}/champion-ad.md                                               # the ad submitted to the council (default source)
data/copywriters/{name}/methodology-profile.yaml                           # clone methodology profile (auto-created by *clone-copywriter)
agents/council/_council-clone-template.md                                  # clone scaffold template (NEVER a council member)
agents/council/council-{name}.md                                           # clone agent (auto-scaffolded by *clone-copywriter)
agents/council/podcast-decoder.md                                          # clone factory analyst
agents/council/council-judge.md                                            # debate synthesizer + ad rewriter
output/{niche}/council-{YYYYMMDD-HHmm}/debate-transcript.md                 # full adversarial debate (PT-BR or EN; bilingual EN+PT quotes, dual verdict + fixes)
output/{niche}/council-{YYYYMMDD-HHmm}/verdict.md                           # winning team (Mal/Bem/Split) + accepted/rejected critiques + attribution (bilingual quotes)
output/{niche}/council-{YYYYMMDD-HHmm}/refined-ad-pt.md                     # Judge-rewritten ad IN PORTUGUESE (review draft — presented for user OK)
output/{niche}/council-{YYYYMMDD-HHmm}/refined-ad-en.md                     # English final, translated from the approved PT draft (all squad rules; created after OK)
```

Clones live under `input/copywriters/` and `data/copywriters/` (cross-niche — a clone debates ANY niche). Champion ads and council outputs are per-niche.

## CRITICAL: Revision Philosophy — Diagnose → Strengthen

All layers (hook/body/cta/upgrade/pictures/loops/triggers) follow DIAGNOSE → STRENGTHEN → PRESERVE:
- DIAGNOSE specific weaknesses
- STRENGTHEN only what's weak
- PRESERVE what's already working
- Never throw away and rebuild (this squad has NO rebuild commands; the framework is a diagnostic lens, not a regeneration trigger)

The framework is a DIAGNOSTIC LENS, not a creative straitjacket. Strong blocks stay untouched. Variety across batches is mandatory. Emotional truth > structural compliance. Know when to do less.

## CRITICAL: Output Cleanliness Rules

- **ZERO INTERNAL ANNOTATIONS in ad copy.** No `[↳ UPGRADE: ...]`, no `[PICTURE: ...]`, no bracketed meta-comments inside ad body text. Pipeline metadata belongs in the header/footer, never inline.
- **Structural labels are NOT annotations.** Format A/B labels are valid and REQUIRED.
- **Ads are VOICEOVER NARRATION.** Write for the ear, not the eye.
- **Pipeline runs AUTONOMOUSLY after niche is confirmed.** Zero questions, zero confirmations, zero pauses during execution.

## CRITICAL: Squad Containment Rule

**ALL files produced by this squad MUST be saved INSIDE `squads/ad-writer-light/`.** Never write outside the squad directory.

Valid paths: `input/{niche}/`, `data/{niche}/`, `output/{niche}/`, `agents/`, `tasks/`, `checklists/`, `data/`, `templates/`.

Never save squad artifacts to `.claude/memory/`, `.claude/projects/`, or any path outside `squads/ad-writer-light/`.

## CRITICAL: Reference Ads Formatting & Deduplication

Applies to ALL `input/{niche}/reference-ads.md` files:

- **Format:** Continuous block per ad (no internal line breaks). Header `## Ad NN`, blank line, single continuous paragraph, blank line, `---` separator. Strip line breaks when adding new ads.
- **Deduplication:** Remove only 100% byte-identical duplicates. Any wording difference (even one word) counts as a distinct ad and MUST be kept. Pattern repetition across ads is a market signal.

## CRITICAL: Activation Integrity Rule

When ad-writer-light-chief is activated via skill/command, the skill system may load a cached/stale version. The agent MUST always read `squads/ad-writer-light/agents/ad-writer-light-chief.md` from disk on activation. The disk version is the SINGLE SOURCE OF TRUTH. `[[feedback_ad_writer_chief_disk_truth]]`

## Skill Cache Sync (mandatory after edits)

The skill system loads from `.claude/commands/ad-writer-light/`, NOT from `squads/ad-writer-light/`. If you edit any squad file (agents, tasks, checklists, data, CLAUDE.md), the corresponding file in `.claude/commands/ad-writer-light/` must be updated too, or the next `/ad-writer-light:agents:ad-writer-light-chief` invocation will see stale content.

**Simplest approach:** copy the changed file from `squads/ad-writer-light/<path>` to `.claude/commands/ad-writer-light/<path>`.

## Key Rules (TL;DR)

- **8 same-niche generation commands:** 4 single (`*solo-generate`, `*solo-transmute`, `*solo-sexy`, `*solo-aware`) + 4 batch (`*solo-generate-batch`, `*solo-transmute-batch`, `*solo-sexy-batch`, `*solo-aware-batch`). Plus the **cross-niche mode** (`*cross-transmute`, `*cross-transmute-batch`), **3 council commands** (`*clone-copywriter`, `*council`, `*council-roster`) and utilities `*niches`, `*help`.
- **Cross-niche mode (`*cross-transmute {source} {target}`):** ports ONE champion ad from a source niche to a different target niche. The invisible STRUCTURE + FORMAT come from the source champion (decoded into `source-spine.md`); EVERYTHING the listener hears (mechanisms, avatar, villains, proof, CTA, power words, length band) comes from the TARGET niche. The cross-niche-ness is contained in the acquire phase — after acquire the operating niche is the target and the 7 layers run exactly like a same-niche transmute. Requires `input/{source}/champion-ad.md` + a decoded `input/{target}/reference-ads.md`. ZERO source-niche residue allowed. Mechanism/originality gates (OG-04/OG-07) scope to the TARGET references. Batch = N variations of the same champion, source spine decoded ONCE.
- **Council = adversarial paradigm** (Team do Mal vs Team do Bem + Judge), separate from the vertical generation paradigm. Every clone plays BOTH sides — evil/attacks on Team do Mal, good/defends on Team do Bem — across 3 stages (attack → defense → cross-rebuttal). The Judge declares the winning team and always rewrites the champion ad directly (NOT via the 7 layers), strongly if Mal wins and with minimal polish if Bem wins. Debate text may be PT-BR/EN; the refined ad obeys ALL ad-copy rules. See "Copywriter Council" section.
- **All commands run the same 7 layers vertically.** Singles run once on 1 ad; batches run N independent times (count 1-30), each iteration is a full vertical solo run at standalone depth.
- **YOLO after niche (and count, for batches) confirmed.** Zero questions during execution.
- **English-only output.** Format A/B labels mandatory. Voiceover rules. Zero standalone digits (medical acronyms exempt). Zero em-dashes. Default button "Learn More". Mechanism names from references.
- **Sexy mode:** applies hook/body/cta/upgrade with SEXY PRESERVATION RULES (preserves Power Combo coherence). Sexy-batch decode runs ONCE; each iteration uses 1 unique Power Combo (winning → absent → synthesized).
- **Aware mode (`*solo-aware {niche} [{stage}]`):** the acquisition leverage is the prospect's **awareness stage** (Eugene Schwartz's 5: unaware → problem → solution → product → most). The stage reconfigures ONLY the acquire phase (lead type, mechanism timing, proof load, CTA temperature, length anchor); the 7 layers are identical to solo-generate and preserve the stage calibration. `{stage}` accepts a number 1-5 OR a name; default = `problem` (Problem-Aware), always logged. Acquire scorecard adds an **Awareness Fit /10** dimension. Batch cycles the 5 stages (`count=5` = the full awareness ladder, one ad per stage in funnel order); stage rotation is the primary diversity axis, lead brain rotates within a recurring stage.
- **Batch isolation:** every iteration in a batch is an INDEPENDENT vertical solo run (no shared working file, no cross-iteration context dilution). Diversity rules enforced at batch level: lead brain rotation, opening hook uniqueness, mechanism rotation, combo uniqueness (sexy). Soft-warn if count > 15.
- **No rebuilds, no horizontal pipelines, no isolated revisions.** This squad is solo-vertical only by design — batches are N verticals stacked, not a horizontal pipeline.
