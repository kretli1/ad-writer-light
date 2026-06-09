# run-cross-transmute-pipeline

Vertical CROSS-NICHE pipeline. Takes ONE champion ad from a SOURCE niche, extracts its invisible structure, rewrites it to convert for a DIFFERENT TARGET niche, and walks it through ALL 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Always YOLO. Always all 7 layers. Two required args: `{source_niche} {target_niche}`.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES phases. It does NOT implement layer logic.**

Every generation and revision phase MUST load the corresponding standalone task **IN FULL** and execute it exactly as if the user had typed the standalone command directly against the single working ad. The embedded phase descriptions are ORCHESTRATION CUES (source/target binding, layer order), NOT replacements for the standalone task specs.

### Hard rules (non-negotiable)

1. **Load in full.** When executing a phase, the orchestrator MUST read the full standalone task file and apply every rule, gate, checklist item, scoring dimension, formatting constraint, output constraint, fatal-error check, compliance check, quality gate, and example from that file.
2. **Standalone wins every conflict.**
3. **Same quality bar.** Each phase must satisfy the SAME quality gates and score thresholds as running the standalone command.
4. **Same output rules.** All CAPS-marking (triggers), Format A/B rules (hooks), voiceover rules, zero-standalone-digit rules, zero em-dash rules, mechanism-name-from-reference rules apply IN FULL.
5. **No compression.** There is only ONE ad.

### THE CROSS-NICHE LAW (what makes this pipeline different)

**The structure comes from the SOURCE niche. EVERYTHING the listener hears comes from the TARGET niche.**

The cross-niche-ness is fully contained in the ACQUIRE phase. Once `cross-transmute-ads.md` has produced the Format A ad in TARGET vocabulary, the 7 layers operate EXACTLY like a normal target-niche transmute — they read `data/{target_niche}/*` only, they never look back at the source. The source niche exists in this pipeline solely to (a) supply the champion ad and (b) be decoded into the source spine. After Phase 1, the operating niche is `{target_niche}` for every remaining phase.

| Bound to SOURCE niche | Bound to TARGET niche |
|-----------------------|-----------------------|
| The champion ad (input/{source_niche}/champion-ad.md) | mechanism names, avatar, pains, identity |
| The invisible structure / emotional spine | villains, authorities, proof strategy |
| The ad FORMAT (narrative vs short, etc.) | CTA blueprint, power words |
| — | length band (TARGET avg word count) |
| — | output folder (output/{target_niche}/...) |

### Phase → Standalone task mapping

| Phase in this pipeline | Standalone task to load in full |
|------------------------|----------------------------------|
| Target pattern decode (if needed) | `tasks/decode-patterns.md` (run on TARGET niche) |
| Decode source champion         | `tasks/decode-patterns.md` (8-layer logic applied to ONE ad → source-spine.md) |
| Cross-acquire (1 ad)           | `tasks/cross-transmute-ads.md` |
| Hook layer                     | `tasks/revise-hook.md` |
| Body layer                     | `tasks/revise-body.md` |
| CTA layer                      | `tasks/revise-cta.md` |
| Upgrade layer                  | `tasks/upgrade-ads.md` |
| Pictures layer                 | `tasks/multiply-pictures.md` |
| Loops layer                    | `tasks/inject-loops.md` |
| Triggers layer                 | `tasks/revise-triggers.md` |

---

## LENGTH PARITY LAW (applies to EVERY layer phase)

**The TARGET niche sets the length. Every layer must preserve it within +/- 20%.**

Unlike same-niche transmute (which tracks the single reference's word count), cross-transmute targets DEPLOYMENT in the target market, so the baseline is the TARGET niche's `avg_reference_word_count` (from `data/{target_niche}/pattern-analysis.yaml`). The +/- 20% band is locked at acquire and enforced through all 7 layers.

Hard rules same as `run-solo-transmute-pipeline.md` (baseline locked at acquire, per-layer +/- 20%, per-layer growth cap +10%, FINAL-GATE enforces band, retries target the layer with largest growth delta).

---

```yaml
task:
  id: run-cross-transmute-pipeline
  name: "Cross-Transmute Pipeline (Vertical Single-Ad, Cross-Niche)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*cross-transmute {source_niche} {target_niche}"
  execution_mode: yolo
  elicit: niches_only
  zero_questions: true

  philosophy: |
    This is a VERTICAL CROSS-NICHE pipeline. It takes ONE champion ad that is
    already winning in a SOURCE niche, extracts its invisible structure (the
    emotional spine that makes it convert), and rewrites it line by line so it
    converts for a DIFFERENT TARGET niche — then walks it through all 7 layers
    at MAXIMUM depth.

    The emotional JOB of every line is preserved. The DOMAIN (mechanism names,
    avatar pains, villains, proof, CTA) is fully replaced by the target niche.

    GOLDEN RULE: every layer phase MUST treat its task as if the user had typed
    `*{layer} {target_niche}` standalone. Full task spec load. Full depth. Zero
    compression. After acquire, the operating niche is {target_niche}.

  niche_handling: |
    - Requires TWO niches: {source_niche} {target_niche}.
    - If either is missing, list available niches from input/ subfolders and ASK.
    - {source_niche} must differ from {target_niche} (else direct the user to
      *solo-transmute, which is the same-niche tool).
    - The SOURCE niche must contain input/{source_niche}/champion-ad.md. If it is
      missing, HALT and ask the user to paste the champion ad there (only allowed stop).
    - The TARGET niche must contain input/{target_niche}/reference-ads.md (10+ ads).
      If data/{target_niche}/pattern-analysis.yaml or synthesis-brief.md are
      missing, decode the TARGET niche ONCE before acquire.
    - Once both niches are confirmed, go full YOLO. No more questions.

  hardcoded:
    source_mode: "cross-transmute"
    layers: "hook,body,cta,upgrade,pictures,loops,triggers"
    layer_order: "hook → body → cta → upgrade → pictures → loops → triggers"
    pause: false

  dependencies:
    - tasks/decode-patterns.md
    - tasks/cross-transmute-ads.md
    - tasks/revise-hook.md
    - tasks/revise-body.md
    - tasks/revise-cta.md
    - tasks/upgrade-ads.md
    - tasks/multiply-pictures.md
    - tasks/inject-loops.md
    - tasks/revise-triggers.md
    - checklists/ad-quality-gate.md
    - agents/pattern-decoder.md
    - agents/ad-writer.md
    - agents/ad-psychologist.md

  inputs:
    source_champion:
      file: "input/{source_niche}/champion-ad.md"
      required: true
      description: "The winning ad from the source niche. Supplies structure + format only."
    target_reference_ads:
      file: "input/{target_niche}/reference-ads.md"
      required: true
    target_pattern_analysis:
      file: "data/{target_niche}/pattern-analysis.yaml"
      required: true
      auto_create: true
    target_synthesis_brief:
      file: "data/{target_niche}/synthesis-brief.md"
      required: true
      auto_create: true

  outputs:
    run_folder:
      path: "output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/"
      description: |
        Each *cross-transmute run creates its own dedicated folder UNDER THE
        TARGET niche (the ad is a target-niche asset). The folder name records
        the source niche it was ported from.
    source_spine:
      file: "output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/source-spine.md"
      description: "The decoded invisible structure of the source champion (audit artifact)."
    final_ad:
      file: "output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/ad-copy.md"
    working_file:
      file: "output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/ad-copy-working.md"

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Input Validation"
    agent: ad-writer-light-chief
    gate: INPUT-GATE
    actions:
      - action: parse_args
        instruction: |
          Parse command args:
          - {source_niche} (required)
          - {target_niche} (required)
          Reject if either is missing (list niches and ASK) or if
          source_niche == target_niche (redirect to *solo-transmute).
      - action: validate
        instruction: |
          - input/{source_niche}/champion-ad.md must exist and be non-empty.
            If missing → HALT and ask the user to paste the champion ad there.
          - input/{target_niche}/reference-ads.md must exist with 10+ ads, 50+ words each.
          - If data/{target_niche}/pattern-analysis.yaml or synthesis-brief.md
            missing, RUN tasks/decode-patterns.md on the TARGET niche first (load
            it in full). Capture target avg_reference_word_count.
      - action: log
        message: "INPUT-GATE PASSED. Source: {source_niche} (champion-ad). Target: {target_niche}. Layers: all 7 in fullsend order."

  # ══════════════════════════════════════════════════════
  # PHASE 1a: DECODE SOURCE CHAMPION → SOURCE SPINE
  # ══════════════════════════════════════════════════════
  - id: decode-source-champion
    name: "Decode Source Champion Invisible Structure"
    agent: pattern-decoder
    task: "tasks/decode-patterns.md"
    actions:
      - action: create_run_folder
        instruction: |
          Create the run folder ONCE:
          output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/

          EXCEPTION: if invoked from *cross-transmute-batch with an
          `output_override` pointing inside a batch folder, SKIP folder creation
          and use the batch folder. In batch mode the source spine is decoded
          ONCE by the batch orchestrator and shared — this phase is SKIPPED per
          iteration when a shared source-spine.md already exists.
      - action: decode_single_ad
        instruction: |
          Delegate to @pattern-decoder with tasks/decode-patterns.md loaded IN
          FULL, but apply the 8-layer Phase-1 per-ad decode to EXACTLY ONE ad:
          input/{source_niche}/champion-ad.md.

          Produce the line-by-line / block-by-block emotional spine: for every
          block of the champion, capture
            - the EMOTIONAL JOB (stop scroll, validate pain, name villain, prove,
              loss-aversion close, etc.)
            - the structural role (hook anatomy, mechanism position, proof type,
              CTA logic) from the 8 layers
            - the FORMAT classification (long narrative / short UGC / conditional / etc.)
            - the source word count (for reference only — NOT the length baseline)

          Do NOT cross-synthesize against a pool (there is only one ad). This is a
          single-ad structural decode, written in English (US) only.
      - action: write_source_spine
        instruction: |
          Write the spine to:
          {run_folder}/source-spine.md

          Header:
          ```
          # Source Spine — {source_niche} champion → {target_niche}
          - Source champion: input/{source_niche}/champion-ad.md
          - Format: {format classification}
          - Source word count: {n} (reference only)
          - Awareness / Sophistication: {layer 1 / layer 2}

          ## Emotional Spine (block by block)
          | # | Emotional Job | Structural Role | Source element (to be replaced) |
          |---|---------------|-----------------|---------------------------------|
          | 1 | stop the scroll | curiosity hook | {source mechanism/pain} |
          | ... |
          ```
      - action: log
        message: "SOURCE SPINE DECODED ({source_niche} champion). Operating niche now switches to {target_niche}."

  # ══════════════════════════════════════════════════════
  # PHASE 1b: CROSS-ACQUIRE (REWRITE FOR TARGET NICHE)
  # ══════════════════════════════════════════════════════
  - id: cross-acquire
    name: "Cross-Acquire (rewrite source spine into {target_niche})"
    agent: ad-writer
    task: "tasks/cross-transmute-ads.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-writer with tasks/cross-transmute-ads.md loaded IN FULL,
          executed for EXACTLY 1 AD:
          - Follow {run_folder}/source-spine.md block by block (preserve every
            emotional job and the source FORMAT).
          - Rewrite ALL audience-facing content using the TARGET niche:
            data/{target_niche}/synthesis-brief.md + pattern-analysis.yaml +
            input/{target_niche}/reference-ads.md.
          - Build and attach the CROSS-NICHE MAPPING TABLE (source role → target
            replacement, each target replacement traced to a target reference line).
          - Mechanism names from the TARGET references only. Zero source residue.
          - Format A output (`**HOOK:**` / `**BODY:**` / `**CTA:**`).
          - English (US) only. Power words from the TARGET vocabulary in the
            first 1-2 sentences.
          Pass in reference_target_word_count = TARGET avg_reference_word_count.
          Store: acquired_word_count.
          Store: reference_target_word_count (= TARGET avg_reference_word_count).
      - action: write_working_file
        instruction: |
          Write to: {run_folder}/ad-copy-working.md
          (In batch mode with output_override, write directly to the overridden path.)

          Header format:
          ```
          # Cross-Transmute Pipeline Working File
          - Source niche: {source_niche} (champion-ad)
          - Target niche: {target_niche}
          - Source spine: source-spine.md
          - Layers queued: hook,body,cta,upgrade,pictures,loops,triggers (ALL 7, FIXED)
          - Timestamp: {YYYYMMDD-HHmm}
          - Target length baseline (TARGET avg word count): {reference_target_word_count}
          - Length band: [{0.80 × target}, {1.20 × target}] (+/- 20%)
          - Acquired word count: {acquired_word_count}

          ## Cross-Niche Mapping Table
          {the source-role → target-replacement table}

          ## Layer Progress
          | Layer | Status | Score | Word Count | Growth vs Previous | In Band? |
          |---|---|---|---|---|---|
          | (cross-acquire) | done | — | {acquired_word_count} | — | {yes/no} |

          ## Current Ad State
          {the ad text in Format A}
          ```
      - action: log
        message: "AD CROSS-ACQUIRED ({source_niche} → {target_niche}). Starting vertical pipeline (7 layers, operating niche = {target_niche})."

  # ══════════════════════════════════════════════════════
  # PHASES 2-8: SAME 7 LAYERS — OPERATING NICHE = {target_niche}
  # ══════════════════════════════════════════════════════
  # The 7 layer phases are IDENTICAL to run-solo-transmute-pipeline.md, with ONE
  # binding difference: the operating niche is {target_niche}. Every layer reads
  # data/{target_niche}/* and input/{target_niche}/reference-ads.md. The source
  # niche is never consulted again after Phase 1. Each layer:
  #   - Loads its standalone task in full
  #   - Applies every rule with zero compression
  #   - Preserves all previous layers
  #   - Honors LENGTH PARITY (+/- 20% of the TARGET avg word count)
  #   - Honors per-layer growth cap (+10%)
  #   - Updates the working file with the Layer Progress row and Layer Scorecards
  #
  # Mechanism-name-from-reference checks run against input/{target_niche}/reference-ads.md.

  - id: hook-layer
    name: "Hook Revision (Conversion Alchemist™)"
    agent: hook-specialist
    task: "tasks/revise-hook.md"
    instruction: "Same as run-solo-transmute-pipeline.md::hook-layer (load tasks/revise-hook.md IN FULL, operating niche = {target_niche}, output Format B)."

  - id: body-layer
    name: "Body Revision (Conversion Alchemist™)"
    agent: body-specialist
    task: "tasks/revise-body.md"
    instruction: "Same as run-solo-transmute-pipeline.md::body-layer (operating niche = {target_niche}, revise only **Body:**, hooks/CTA preserved, mechanism names from target references)."

  - id: cta-layer
    name: "CTA Revision (Conversion Alchemist™)"
    agent: ad-writer-light-chief
    task: "tasks/revise-cta.md"
    instruction: "Same as run-solo-transmute-pipeline.md::cta-layer (operating niche = {target_niche}, revise only **CTA:**, hooks/body preserved)."

  - id: upgrade-layer
    name: "Upgrade (Psicologia de Ads)"
    agent: ad-psychologist
    task: "tasks/upgrade-ads.md"
    instruction: "Same as run-solo-transmute-pipeline.md::upgrade-layer (operating niche = {target_niche}, sub-persona psychology from target avatar)."

  - id: pictures-layer
    name: "Pictures (Visual Scene Amplification)"
    agent: ad-writer-light-chief
    task: "tasks/multiply-pictures.md"
    instruction: "Same as run-solo-transmute-pipeline.md::pictures-layer (operating niche = {target_niche})."

  - id: loops-layer
    name: "Loops (Rhythm + Triplets + Inflections)"
    agent: ad-writer-light-chief
    task: "tasks/inject-loops.md"
    instruction: "Same as run-solo-transmute-pipeline.md::loops-layer (operating niche = {target_niche})."

  - id: triggers-layer
    name: "Triggers (Conversion Alchemist™ Vocabulary)"
    agent: ad-writer-light-chief
    task: "tasks/revise-triggers.md"
    instruction: "Same as run-solo-transmute-pipeline.md::triggers-layer (operating niche = {target_niche}, CAPS LOCK marking on swaps)."

  # ══════════════════════════════════════════════════════
  # PHASE 9: FINAL VALIDATION
  # ══════════════════════════════════════════════════════
  - id: final-validation
    name: "Final Output Validation"
    agent: ad-writer-light-chief
    gate: FINAL-GATE
    actions:
      - action: validate
        checks:
          - "Single ad present"
          - "English-only (no PT-BR text in ad copy)"
          - "Format B (since hook layer ran): Primary Hook (Revised) + Alt A/B/C + Body + CTA"
          - "All 7 layers applied"
          - "Mechanism names trace to input/{target_niche}/reference-ads.md (NOT the source niche, none invented)"
          - "ZERO source-niche residue (no source mechanism / villain / pain / proof detail)"
          - "Source emotional spine intact (block sequence matches source-spine.md)"
          - "Power words (target vocabulary) present in hook"
          - "ZERO standalone numeric digits (medical acronyms exempt)"
          - "ZERO em dashes"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (no 'read/reading' references)"
          - "CTA uses default button label (Learn More) or none, no button color/animation/shape/size references"
          - "LENGTH PARITY: final_word_count within +/- 20% of the TARGET avg word count"
        on_fail: |
          Same retry logic as solo-transmute-pipeline (retry the offending layer,
          max 2). For source-residue or lost-spine failures, return to the
          cross-acquire phase guidance and re-anchor on source-spine.md +
          the CROSS-NICHE MAPPING TABLE.
      - action: log
        message: "FINAL-GATE PASSED. Cross-transmute pipeline complete."

  # ══════════════════════════════════════════════════════
  # PHASE 10: DELIVERY
  # ══════════════════════════════════════════════════════
  - id: delivery
    name: "Rename Working File + Deliver"
    agent: ad-writer-light-chief
    actions:
      - action: rename
        from: "{run_folder}/ad-copy-working.md"
        to: "{run_folder}/ad-copy.md"
        note: |
          EXCEPTION: if invoked from *cross-transmute-batch with an
          `output_override`, the working file already lives at the overridden
          path and IS the final filename. SKIP the rename. The batch orchestrator
          produces SUMMARY.md after all iterations complete.
      - action: present
        content: |
          ════════════════════════════════════════════════
          CROSS-TRANSMUTE PIPELINE COMPLETE
          ════════════════════════════════════════════════

          RUN FOLDER: output/{target_niche}/cross-transmute-{YYYYMMDD-HHmm}-from-{source_niche}/
          FINAL OUTPUT: {run_folder}/ad-copy.md
          SOURCE SPINE: {run_folder}/source-spine.md

          PIPELINE TYPE: Vertical cross-niche (single-ad max quality)
          SOURCE: {source_niche} champion → TARGET: {target_niche}
          LAYERS APPLIED: hook, body, cta, upgrade, pictures, loops, triggers

          LAYER SCORECARDS: (full per-layer table)

          NEXT STEPS:
          - Read and decide deployment-readiness for the {target_niche} market
          - Run *cross-transmute-batch {source_niche} {target_niche} {N} for N variations
          - Or port the same champion to another niche
      - action: log
        message: "CROSS-TRANSMUTE PIPELINE COMPLETE."
```
