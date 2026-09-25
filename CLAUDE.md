# ad-writer-light Squad

> Vertical solo ad-writing squad. 6 commands (3 single + 3 batch). Every command runs one or more vertical solo pipelines, each at standalone depth. Batches are N independent vertical runs (NOT a horizontal pipeline). No isolated revisions of pipeline output, no rebuilds. On-demand exceptions: `*review` (mentorship review of an ad the user pastes) and `*micro-lead` (turns a winning ad into a VSL micro lead). Neither is ever a pipeline layer.

## Quick Reference

- **Entry point:** @ad-writer-light-chief (orchestrator)
- **SOLO-GENERATE:** `*solo-generate {niche}` — 1 ad (Invisible Structure, modeled on 3 anchor references drawn at random from the pool) + all 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Output: `output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md`
- **SOLO-TRANSMUTE:** `*solo-transmute {niche} [{ref_index}]` — 1 ad transmuted against reference #{ref_index} (**default: RANDOM** reference drawn with a shell RNG from the whole pool; pass an explicit integer to override) + all 7 layers. Output: `output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md`
- **SOLO-SEXY:** `*solo-sexy {niche}` — 1 sexy ad (1 Power Combo drawn at random from the brief + 1 random anchor reference) + all 7 layers. Hook/body/cta/upgrade DO run on sexy output here, gated by SEXY PRESERVATION RULES (see Trade-off section). Output: `output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md`
- **SOLO-GENERATE-BATCH:** `*solo-generate-batch {niche} {count}` — N independent vertical solo-generate runs (count 1-30). Each iteration gets 3 anchor references dealt from a shuffled deck of the whole pool + a lead brain dealt from a shuffled brain bank; opening hook wording differs per iteration. Each ad gets all 7 layers at standalone depth. Output folder: `output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-gen.md` + `SUMMARY.md`.
- **SOLO-TRANSMUTE-BATCH:** `*solo-transmute-batch {niche} {count}` — N independent vertical solo-transmute runs (count 1-30). Iteration K maps to `deck[K]` — a reference dealt from a shell-shuffled deck of the WHOLE pool (no repeats until every ref is used). Each ad gets all 7 layers. Output folder: `output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-tmt{NN}.md` + `SUMMARY.md`.
- **SOLO-SEXY-BATCH:** `*solo-sexy-batch {niche} {count}` — N independent vertical solo-sexy runs (count 1-30). Sexy Canvas decode runs at most ONCE for the whole batch. Each iteration uses 1 unique Power Combo (winning → absent → synthesized, shuffled inside each tier) + 1 anchor reference dealt from a shuffled deck; all 7 layers per iteration with SEXY PRESERVATION RULES + Combo Coherence /10 re-eval. Format B with 4 hooks per ad. Output folder: `output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/` with N × `ad-NN-sexy.md` + `SUMMARY.md`.
- **REVIEW (on-demand):** `*review [{niche}]` + pasted ad — delegated to @ad-mentor. Mentorship-style review (psychology vs. communication, saturation / "two guys on a motorcycle", New Idea, hooks, connectors) + rewritten ad in Format B. Feedback in PT-BR, rewritten copy in English. Never runs inside `*solo-*` or `*-batch`. Output: `output/{niche}/review-{YYYYMMDD-HHmm}/review.md` (no niche: `output/_reviews/`).
- **MICRO LEAD (on-demand):** `*micro-lead [{niche}] [{ref_index} | {path}]` or pasted ad (+ optional VSL lead after `LEAD:`, extra proof after `PROVAS:`). Delegated to @micro-lead-writer. Expands a winning ad (proof, visual scenes, psychology, loops) to 1.5x-2.5x its length as the opening block of a VSL (micro lead → lead → VSL). Retention-first: master loop (the mechanism "how") stays open and is handed to the lead/VSL; CTA is a **continuation CTA** (keep watching), never a button. Output: 4 hooks + Body + Bridge CTA + Loop Ledger + Retention Scorecard /50 in `output/{niche}/micro-lead-{YYYYMMDD-HHmm}/micro-lead.md` (no niche: `output/_micro-leads/`).
- **Utilities:** `*niches` (list niches in input/) · `*help` (show this menu)
- **Mode:** YOLO after niche and count are confirmed — zero user interaction during execution
- **Niche-agnostic:** Works with ANY niche. Everything is organized by niche folder.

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

This rule applies to EVERY command: `*solo-generate`, `*solo-transmute`, `*solo-sexy`.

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

### Reference sampling — random draw + auto re-decode (CRITICAL)

Full rules: `data/reference-sampling-protocol.md`. Summary:

- **Every mode draws references at random from the WHOLE pool** (all `## Ad` entries, no cap at 10). Never file order (1, 2, 3...), never a "mental" LLM pick — draws come from a shell RNG command (python / node / shuf).
- **Batches deal from a shuffled deck without replacement:** no ref repeats until every ref in the pool has been used. The drawn order is logged in Phase 0, in each ad's header and in `SUMMARY.md`.
- **Decode freshness:** decode artifacts store a `source_fingerprint` (ref_count + sha256 of `reference-ads.md`). Every run compares it; if the user added/edited ads, the decode re-runs automatically. The pool is a growing repertoire: 10 refs today, 20 tomorrow, and every run learns from all of them.
- **No positional bias in the decode:** all refs analyzed in a shuffled order with equal weight.

### Mechanism names — reference-derived

Mechanism/gimmick names MUST come from the literal vocabulary of the reference ads. If PT-BR, translate literally to English. Never invent. Never improve. Examples: "truque caseiro" → "homemade trick"; "receita viral de canela" → "viral cinnamon recipe"; reuse English terms verbatim (e.g., "GLP-1 parasite").

### Voiceover rule

All ad copy is spoken audio narration. Use "hear" / "listening" / "you hear" — NEVER "read" / "reading". `[[feedback_voiceover_narration]]`

## CRITICAL: Ad Copy Formatting Rules (applies to ALL generation and revision output)

- **STANDALONE NUMBERS must be spelled out as words.** "two hundred thirty" (NOT "230"), "eighty cents", "sixty-seven years old". Lab values: "A1C of six point one" (NOT "A1C of 6.1"). EXCEPTION — medical/scientific acronyms keep digits: GLP-1, SGLT-2, DPP-4, HbA1c, A1C, B12, type 2 diabetes, COVID-19. Rule: if the digit is part of a NAME (standardized, capitalized, hyphenated), keep it; if it's a VALUE someone reports (glucose reading, price, age, duration, percentage), spell it out.

- **ZERO EM DASHES (—) in ad copy.** Use periods, commas, or line breaks.

- **NEVER reference button color, animation, shape, position, or size.** Forbidden adjectives include any color (amarelo/yellow/blue/red/green/black/gold/orange/gray/purple/silver/pink), any animation (piscando/flashing/blinking/pulsing/glowing), any shape (round/square), any size (big/small). The actual button may not match. GOOD: "Tap the button below". GOOD: "Click the link below". BAD: "Tap the yellow button" / "Tap the flashing button".

- **`*micro-lead` exception:** micro leads live inside the VSL video, so their CTA is a continuation CTA (keep watching) with NO button, click, tap or link. The "Learn More" rules below apply to every other command.

- **NEVER invent custom button labels.** Default: **"Learn More"**. Other valid Meta button labels (only if the actual ad uses them): Sign Up, Shop Now, Book Now, Download, Get Offer, Get Quote, Contact Us, Subscribe, Send Message. Forbidden: "Watch Now", "Validate Now", "Get Recipe", "Athens Now", "Italian Ritual", etc. — all inventions.

- **NEVER invent mechanism names, gimmick names, place names, authority sources, or branded elements.** ALL named elements in ads must be DERIVED from the literal vocabulary of the input reference ads. The test: before writing any named element, ask "Does this exact word or phrase appear in the input reference ads?" If NO → use the actual reference vocabulary. This applies to body mechanisms, Hook Gimmick Names ([Modifier] + [Object] + [Action]), place names, authority sources (researchers, institutions, awards), and time anchors specific to a story.

These rules are NON-NEGOTIABLE and apply to ALL output from `*solo-generate`, `*solo-transmute`, `*solo-sexy`.

## CRITICAL: Adaptive Hook Format

The ad output format varies depending on whether the hook layer has run. Both formats use English labels exclusively.

### Format A — Standard (acquire phase output only, before hook layer)
Every ad has `**HOOK:**` / `**BODY:**` / `**CTA:**` uppercase English labels.

Used by: acquire-ad-generate and acquire-ad-transmute phases ONLY (before hook layer runs).

### Format B — Multi-Hook (after hook layer, OR from acquire onward in sexy)
Ad is split into 4 hook slots + body + CTA, using the exact labels listed above. Used after the hook layer runs in `*solo-generate` and `*solo-transmute`. Used from acquire onward in `*solo-sexy` (sexy starts in Format B and stays Format B).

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
data/{niche}/pattern-analysis.yaml                                          # 8-layer decode (auto-created by *solo-generate / *solo-transmute and their batch variants; auto-refreshed when reference-ads.md changes)
data/{niche}/synthesis-brief.md                                             # Emotional blueprint (auto-created)
data/{niche}/sub-personas.yaml                                              # Sub-persona profiles (auto-created by upgrade layer)
data/{niche}/sexy-canvas-analysis.yaml                                      # 14-trigger map per ref + Power Combos (auto-created by *solo-sexy / *solo-sexy-batch)
data/{niche}/sexy-synthesis-brief.md                                        # Sexy generation brief (auto-created)
output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md                     # *solo-generate output (1 ad)
output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md            # *solo-transmute output (1 ad; NN = zero-padded ref_index)
output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md                         # *solo-sexy output (1 ad)
output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/ad-{NN}-gen.md           # *solo-generate-batch per-iteration files (N ads)
output/{niche}/solo-generate-batch-{YYYYMMDD-HHmm}/SUMMARY.md               # *solo-generate-batch index file
output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/ad-{NN}-tmt{NN}.md      # *solo-transmute-batch per-iteration files (N ads)
output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/SUMMARY.md              # *solo-transmute-batch index file
output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/ad-{NN}-sexy.md              # *solo-sexy-batch per-iteration files (N ads, 1 unique Power Combo each)
output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/SUMMARY.md                   # *solo-sexy-batch index file
output/{niche}/review-{YYYYMMDD-HHmm}/review.md                             # *review output (on-demand; no niche: output/_reviews/)
output/{niche}/micro-lead-{YYYYMMDD-HHmm}/micro-lead.md                     # *micro-lead output (on-demand; no niche: output/_micro-leads/)
```

Single runs create folders containing a single `ad-copy.md`. Batch runs create dedicated batch folders containing N per-iteration files + `SUMMARY.md`.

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

- **6 commands:** 3 single (`*solo-generate`, `*solo-transmute`, `*solo-sexy`) + 3 batch (`*solo-generate-batch`, `*solo-transmute-batch`, `*solo-sexy-batch`). Plus on-demand `*review` (@ad-mentor), `*micro-lead` (@micro-lead-writer) and utilities `*niches`, `*help`.
- **All commands run the same 7 layers vertically.** Singles run once on 1 ad; batches run N independent times (count 1-30), each iteration is a full vertical solo run at standalone depth.
- **YOLO after niche (and count, for batches) confirmed.** Zero questions during execution.
- **English-only output.** Format A/B labels mandatory. Voiceover rules. Zero standalone digits (medical acronyms exempt). Zero em-dashes. Default button "Learn More". Mechanism names from references.
- **Sexy mode:** applies hook/body/cta/upgrade with SEXY PRESERVATION RULES (preserves Power Combo coherence). Sexy-batch decode runs at most ONCE (only when missing/stale); each iteration uses 1 unique Power Combo (winning → absent → synthesized, shuffled inside each tier).
- **Batch isolation:** every iteration in a batch is an INDEPENDENT vertical solo run (no shared working file, no cross-iteration context dilution). Diversity rules enforced at batch level: lead brain rotation, opening hook uniqueness, mechanism rotation, combo uniqueness (sexy). Soft-warn if count > 15.
- **No rebuilds, no horizontal pipelines, no isolated revisions of pipeline output.** `*review` and `*micro-lead` are the only on-demand exceptions (they work on ads the user points to). This squad is solo-vertical only by design — batches are N verticals stacked, not a horizontal pipeline.
