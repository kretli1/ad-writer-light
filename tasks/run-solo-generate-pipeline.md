# run-solo-generate-pipeline

Vertical pipeline. Generates ONE ad from synthesis brief and walks it through ALL 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Always YOLO. Always all 7 layers. No flags.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES phases. It does NOT implement layer logic.**

Every generation and revision phase MUST load the corresponding standalone task **IN FULL** and execute it exactly as if the user had typed the standalone command directly against the single working ad. The embedded phase descriptions in the YAML block below are ORCHESTRATION CUES (source selection, layer order), NOT replacements for the standalone task specs.

The entire philosophy of this squad ("3 commands, max quality vertical, every layer at standalone depth") depends on this protocol being honored absolutely. There is NO compression budget here, because there is only ONE ad.

### Hard rules (non-negotiable)

1. **Load in full.** When executing a phase, the orchestrator MUST read the full standalone task file (not just its summary in this pipeline) and apply every rule, gate, checklist item, scoring dimension, formatting constraint, output constraint, fatal-error check, compliance check, quality gate, and example from that file.

2. **Standalone wins every conflict.** If any embedded description, summary, or phase note in THIS pipeline file contradicts, omits, or lags behind a rule from the standalone task, the standalone task WINS.

3. **Same quality bar.** Each phase must satisfy the SAME quality gates, score thresholds, and output constraints as running the standalone command. Per-ad attention is total.

4. **Same output rules.** All CAPS-marking rules (triggers), Format A/B rules (hooks), voiceover rules, zero-standalone-digit rules, zero em-dash rules, mechanism-name-from-reference rules, mandatory structural labels, and every other output constraint from the standalone task apply IN FULL — including audit markers visible in the final output.

5. **No compression.** Light is VERTICAL. There is only 1 ad. Any compression defeats the entire reason this pipeline exists.

### Phase → Standalone task mapping

| Phase in this pipeline | Standalone task to load in full |
|------------------------|----------------------------------|
| Pattern decode (if needed) | `tasks/decode-patterns.md` |
| Acquire (1 ad)             | `tasks/generate-ads.md` (modified for 1 ad) |
| Hook layer                 | `tasks/revise-hook.md` |
| Body layer                 | `tasks/revise-body.md` |
| CTA layer                  | `tasks/revise-cta.md` |
| Upgrade layer              | `tasks/upgrade-ads.md` |
| Pictures layer             | `tasks/multiply-pictures.md` |
| Loops layer                | `tasks/inject-loops.md` |
| Triggers layer             | `tasks/revise-triggers.md` |

---

## LENGTH PARITY LAW (applies to EVERY layer phase)

**The acquired ad sets the length. Every subsequent layer must preserve it within +/- 20%.**

Without a length gate, 7 sequential layers compound growth and the final ad ends up 2-3x the reference length. That is a BUG, not a feature.

### Hard rules

1. **Baseline locked at acquire phase.** The `reference_target_word_count` stored in Phase 1 is the anchor. Never changes mid-pipeline.
2. **Per-layer budget: +/- 20% of `reference_target_word_count`.** Working file must stay inside `[0.80 × target, 1.20 × target]` after every layer.
3. **Compress as you strengthen.** When a layer adds content, the layer MUST compensate by tightening weaker sentences elsewhere.
4. **Strong means TIGHT, not LONG.**
5. **Per-layer growth cap: +10% over incoming working file.** No greedy layer eats all the slack.
6. **Pictures and loops are the highest-risk layers.** Apply compression discipline especially hard there.
7. **FINAL-GATE enforces the band.** Phase 9 checks `final_word_count ∈ [0.80 × target, 1.20 × target]`. If it fails, retry the layer with the largest single-layer growth delta.

---

```yaml
task:
  id: run-solo-generate-pipeline
  name: "Solo Generate Pipeline (Vertical Single-Ad Max Quality)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-generate {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    This is a VERTICAL pipeline. It takes ONE ad freshly generated from the
    synthesis brief and walks it through all 7 layers at MAXIMUM depth per
    layer. Source mode is HARDCODED to `generate` — no flags accepted. Layers
    are HARDCODED to all 7 in fullsend order — no subset accepted. Mode is
    HARDCODED to YOLO — no pauses. This pipeline trades flexibility for
    minimal surface area.

    GOLDEN RULE: every phase in this pipeline MUST treat the layer task as if
    the user had just typed `*{layer} {niche}` standalone. Full task spec
    load. Full depth. Zero compression. Zero rushing.

  niche_handling: |
    - If {niche} is provided (e.g., *solo-generate diabetes), proceed immediately.
    - If {niche} is NOT provided, list available niches from input/ subfolders and ASK.
    - If niche folder doesn't exist, ask user to create input/{niche}/reference-ads.md first.
    - Once niche is confirmed, go full YOLO. No more questions.

  hardcoded:
    source: "generate"
    layers: "hook,body,cta,upgrade,pictures,loops,triggers"
    layer_order: "hook → body → cta → upgrade → pictures → loops → triggers"
    pause: false

  dependencies:
    - data/reference-sampling-protocol.md
    - tasks/decode-patterns.md
    - tasks/generate-ads.md
    - tasks/revise-hook.md
    - tasks/revise-body.md
    - tasks/revise-cta.md
    - tasks/upgrade-ads.md
    - tasks/multiply-pictures.md
    - tasks/inject-loops.md
    - tasks/revise-triggers.md
    - checklists/ad-quality-gate.md
    - agents/ad-psychologist.md

  inputs:
    reference_ads:
      file: "input/{niche}/reference-ads.md"
      required: true
    pattern_analysis:
      file: "data/{niche}/pattern-analysis.yaml"
      required: true
      auto_create: true
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: true
      auto_create: true

  outputs:
    run_folder:
      path: "output/{niche}/solo-generate-{YYYYMMDD-HHmm}/"
      description: "Each *solo-generate run creates its own dedicated folder."
    final_ad:
      file: "output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md"
      description: "The single refined ad with full scorecard trail per layer."
    working_file:
      file: "output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy-working.md"
      description: "Temporary working file. Renamed to ad-copy.md at delivery."

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Input Validation"
    agent: ad-writer-light-chief
    gate: INPUT-GATE
    actions:
      - action: validate
        instruction: |
          - input/{niche}/reference-ads.md must exist with 10+ ads, 50+ words each
          - DECODE FRESHNESS (data/reference-sampling-protocol.md Rule 5):
            if data/{niche}/pattern-analysis.yaml or synthesis-brief.md is
            missing, has no source_fingerprint, or its sha256 differs from the
            current input/{niche}/reference-ads.md, RUN tasks/decode-patterns.md
            first (load it in full). Skip this check when invoked from a batch
            (the batch already ran it once in its Phase 0).
      - action: draw_anchor_refs
        instruction: |
          Resolve the 3 ANCHOR REFERENCES for this ad (1 primary + 2 support):
          - If invoked from *solo-generate-batch with `pre_assigned_refs` ->
            use them directly, do NOT re-draw (`ref_selection_mode = "batch-deck"`).
          - Otherwise -> run the deck-draw SHELL command from
            data/reference-sampling-protocol.md (Rule 2) and take the first 3
            cards: primary = deck[1], support = deck[2], deck[3]
            (`ref_selection_mode = "random"`, or `"llm-fallback"` if no shell).
          Never choose anchors by file order and never pick them "mentally".
          Store: anchor_primary_ref, anchor_support_refs, ref_selection_mode
      - action: log
        message: "INPUT-GATE PASSED. Source: generate. Anchors: #{anchor_primary_ref} (primary) + #{anchor_support_refs} (support) ({ref_selection_mode}). Layers: all 7 in fullsend order."

  # ══════════════════════════════════════════════════════
  # PHASE 1: ACQUIRE THE ONE AD (GENERATE 1)
  # ══════════════════════════════════════════════════════
  - id: acquire-ad-generate
    name: "Acquire The One Ad (fresh generate)"
    agent: ad-writer
    task: "tasks/generate-ads.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-writer with tasks/generate-ads.md loaded IN FULL, BUT
          execute it for EXACTLY 1 AD (not 10):
          - Use synthesis-brief.md as the niche-wide context (built from the WHOLE pool)
          - ANCHOR REFERENCES (drawn in Phase 0 — this is what makes every
            generate run model a different slice of the repertoire):
            * Primary anchor (ref #{anchor_primary_ref}): read it in full. It sets
              the structural skeleton (hook type, story arc, proof placement)
              and the length target. The new ad follows its architecture with
              100% new wording — never copy sentences.
            * Support anchors (refs #{anchor_support_refs}): read in full. Borrow
              tone, vocabulary, power words and mechanism framing.
          - Lead brain: if invoked from a batch with `pre_assigned_brain`, use it.
            Otherwise shuffle the brain bank with the shell shuffle command
            (data/reference-sampling-protocol.md Rule 2) and take the first.
          - Format A output (`**HOOK:**` / `**BODY:**` / `**CTA:**`)
          - English (US) only
          - Mechanism name from references (translated if PT-BR)
          - Power words in first 1-2 sentences of hook
          - Full scorecard (Hook/Credibility/CTA/Originality)
          - LENGTH PARITY: the target is the word count of the PRIMARY ANCHOR
            (ref #{anchor_primary_ref}). Stay inside the +/- 20% band.
          Store: acquired_word_count
          Store: reference_target_word_count

      - action: write_working_file
        instruction: |
          Create the run folder: output/{niche}/solo-generate-{YYYYMMDD-HHmm}/
          Write the acquired ad to: output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy-working.md

          EXCEPTION: if this solo run was invoked from *solo-generate-batch with
          an `output_override` (which points to a file inside the batch folder,
          e.g., output/{niche}/solo-generate-batch-{ts}/ad-{NN}-gen.md), SKIP
          folder creation and write the working file directly to the overridden
          path. The batch orchestrator created the batch folder ONCE for the
          whole run.

          Header format:
          ```
          # Solo Generate Pipeline Working File
          - Niche: {niche}
          - Source: generate
          - Reference(s): #{anchor_primary_ref} (primary) + #{anchor_support_refs} (support) (selection: {ref_selection_mode})
          - Layers queued: hook,body,cta,upgrade,pictures,loops,triggers (ALL 7, FIXED)
          - Timestamp: {YYYYMMDD-HHmm}
          - Reference target word count: {reference_target_word_count}
          - Length band: [{0.80 × target}, {1.20 × target}] (+/- 20%)
          - Acquired word count: {acquired_word_count}

          ## Layer Progress
          | Layer | Status | Score | Word Count | Growth vs Previous | In Band? |
          |---|---|---|---|---|---|
          | (acquire) | done | — | {acquired_word_count} | — | {yes/no} |

          ## Current Ad State
          {the ad text in Format A}
          ```

      - action: log
        message: "AD ACQUIRED. Starting vertical pipeline (7 layers)."

  # ══════════════════════════════════════════════════════
  # PHASE 2: HOOK LAYER
  # ══════════════════════════════════════════════════════
  - id: hook-layer
    name: "Hook Revision (Conversion Alchemist™)"
    agent: hook-specialist
    task: "tasks/revise-hook.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @hook-specialist. Load tasks/revise-hook.md IN FULL and
          apply every step to THE ONE AD with zero compression. SAME depth as
          running `*hook` as a standalone layer.

          Process the single ad through:
          1. Isolate hook (first 1-3 sentences)
          2. Classify by Master Type AND Angle (27 validated angles)
          3. Audit 4-component anatomy (Trigger Word + Specificity + Mechanism + Benefit/Alert)
          4. Check 5 simultaneous functions
          5. Check 20 fatal errors + tone + hook→body coherence
          6. Score original hook (0-100, 8 dimensions)
          7. Strengthen with surgical edits
          8. Build 3 alternatives covering 3+ different master types
          9. Score all 4 (primary + 3 alternatives), all must be >= 75/100
          10. Output in FORMAT B (this is the ONLY layer that changes hook count)

          Format B labels (exact):
          - **Primary Hook (Revised):**
          - **Alternative Hook A:**
          - **Alternative Hook B:**
          - **Alternative Hook C:**
          - **Body:**
          - **CTA:**

          Preservation: body UNTOUCHED, CTA UNTOUCHED, mechanism names UNCHANGED,
          English-only, ZERO standalone digits, ZERO em dashes.

      - action: update_working_file
        instruction: |
          Overwrite working file with updated ad (now in Format B).
          Append Layer Progress row: | hook | done | {score}/100 | {wc} | {growth} | {in_band} |
          Append "Layer Scorecards" section with the hook /100 scorecard.

      - action: log
        message: "HOOK LAYER COMPLETE. Primary hook score: {score}/100"

  # ══════════════════════════════════════════════════════
  # PHASE 3: BODY LAYER
  # ══════════════════════════════════════════════════════
  - id: body-layer
    name: "Body Revision (Conversion Alchemist™)"
    agent: body-specialist
    task: "tasks/revise-body.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @body-specialist. Load tasks/revise-body.md IN FULL.
          The ad is now in Format B (4 hooks). Revise ONLY the **Body:** section.
          All 4 hooks stay as-is. Hook COUNT preserved.

          Execute the full Body Revision process: 8-block anatomy, emotional
          progression (7 emotions in order), 18 fatal errors check, score >= 75/100
          (target >= 80). PASTOR or AIDA-AS framework. At least one advanced
          technique.

          Preservation: ALL HOOKS preserved (Format B = 4 hooks), CTA UNTOUCHED,
          mechanism names UNCHANGED, English-only, ZERO standalone digits, ZERO
          em dashes. LENGTH PARITY: stay inside +/- 20% band. Per-layer growth cap: +10%.

      - action: update_working_file
      - action: log
        message: "BODY LAYER COMPLETE. Body score: {score}/100"

  # ══════════════════════════════════════════════════════
  # PHASE 4: CTA LAYER
  # ══════════════════════════════════════════════════════
  - id: cta-layer
    name: "CTA Revision (Conversion Alchemist™)"
    agent: ad-writer-light-chief
    task: "tasks/revise-cta.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/revise-cta.md IN FULL. Revise ONLY the **CTA:** section.
          Hooks and body stay UNTOUCHED.

          Execute the full CTA Revision: 7-block anatomy, 15 fatal errors,
          score >= 80/100 target. Use one of the 7 advanced CTA techniques.
          Default button label "Learn More" — never invent labels, never
          reference button color/animation/shape/size.

          Preservation: ALL HOOKS preserved, body UNTOUCHED, mechanism names
          UNCHANGED, English-only, ZERO standalone digits, ZERO em dashes.
          LENGTH PARITY + per-layer growth cap.

      - action: update_working_file
      - action: log
        message: "CTA LAYER COMPLETE. CTA score: {score}/100"

  # ══════════════════════════════════════════════════════
  # PHASE 5: UPGRADE LAYER (Sub-Persona Psychology)
  # ══════════════════════════════════════════════════════
  - id: upgrade-layer
    name: "Upgrade (Psicologia de Ads)"
    agent: ad-psychologist
    task: "tasks/upgrade-ads.md"
    actions:
      - action: load_or_create_sub_personas
        instruction: |
          Check if data/{niche}/sub-personas.yaml exists.
          If not, create it from synthesis-brief.md using @ad-psychologist.

      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-psychologist. Load tasks/upgrade-ads.md IN FULL.

          1. Assign best-fit sub-persona
          2. Map Emotional Code (Ethos + Pathos + W/W/C)
          3. Enhance ALL hooks: mechanism-first → identity-first
          4. Enhance body: Won't Tell + Can't Tell layers
          5. Enhance Future Pace + CTA: identity restoration
          6. Score: Pathos Depth, Ethos Match, W/W/C Deployment, Sub-Persona Fit

          Preservation: Hook COUNT preserved, Format preserved, mechanism names
          UNCHANGED, all previous layers PRESERVED, LENGTH PARITY + per-layer
          growth cap.

      - action: update_working_file
      - action: log
        message: "UPGRADE LAYER COMPLETE. Sub-persona: {sub_persona}"

  # ══════════════════════════════════════════════════════
  # PHASE 6: PICTURES LAYER
  # ══════════════════════════════════════════════════════
  - id: pictures-layer
    name: "Pictures (Visual Scene Amplification)"
    agent: ad-writer-light-chief
    task: "tasks/multiply-pictures.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/multiply-pictures.md IN FULL.

          1. Extract every pain & benefit claim from ALL hooks + body + CTA
          2. Amplify each claim into vivid visual scene (3 axes: visual, social, visceral)
          3. Integrate amplified pictures inline across sections
          4. Score: Visual Concreteness, Emotional Punch, Social Proof Scenes, Language Grade

          Preservation: Hook COUNT preserved, Format preserved, sub-persona framing
          from Upgrade PRESERVED, mechanism names UNCHANGED, English-only, ZERO
          standalone digits, ZERO em dashes. LENGTH PARITY + per-layer growth cap
          (apply compression discipline especially hard here — pictures naturally
          expand).

      - action: update_working_file
      - action: log
        message: "PICTURES LAYER COMPLETE."

  # ══════════════════════════════════════════════════════
  # PHASE 7: LOOPS LAYER
  # ══════════════════════════════════════════════════════
  - id: loops-layer
    name: "Loops (Rhythm + Triplets + Inflections)"
    agent: ad-writer-light-chief
    task: "tasks/inject-loops.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/inject-loops.md IN FULL.

          1. Analyze current rhythm in ALL sections
          2. Inject rhythm variance (heartbeat pattern)
          3. Insert 2-4 momentum triplets distributed across sections
          4. Sprinkle 3-5 conversational inflections (MAX, across all sections)
          5. Add 2-3 transitions where flow breaks
          6. Read-aloud test
          7. Score: Rhythm Variance, Triplet Power, Conversational Flow, Forward Pull

          Preservation: Hook COUNT preserved, Format preserved, ALL previous
          layers PRESERVED, max 3-5 inflections total (authenticity over density),
          ZERO standalone digits, ZERO em dashes. LENGTH PARITY + per-layer
          growth cap (apply compression discipline especially hard here).

      - action: update_working_file
      - action: log
        message: "LOOPS LAYER COMPLETE."

  # ══════════════════════════════════════════════════════
  # PHASE 8: TRIGGERS LAYER
  # ══════════════════════════════════════════════════════
  - id: triggers-layer
    name: "Triggers (Conversion Alchemist™ Vocabulary)"
    agent: ad-writer-light-chief
    task: "tasks/revise-triggers.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/revise-triggers.md IN FULL.

          1. Scan every word/phrase against 18 trigger categories
          2. Map categories present in each section (Usage Map)
          3. Identify gaps and weak words
          4. Score original vocabulary (0-100)
          5. Inject/swap trigger words where gaps exist (max 3-5 per section,
             marked in CAPS LOCK for auditability)
          6. Validate: voice preserved, not over-triggered, seamless
          7. Score enhanced vocabulary

          Preservation: Hook COUNT preserved, Format preserved, ALL previous
          layers PRESERVED, voice/tone/rhythm preserved, mechanism names
          UNCHANGED, English-only, ZERO standalone digits, ZERO em dashes,
          MAX 3-5 swaps per section, CAPS LOCK on swaps. LENGTH PARITY +
          per-layer growth cap.

      - action: update_working_file
      - action: log
        message: "TRIGGERS LAYER COMPLETE."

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
          - "All 7 layers applied (check Layer Progress table)"
          - "All layer scores meet minimum thresholds"
          - "Mechanism names preserved throughout"
          - "Power words present in hook (first 1-2 sentences)"
          - "No placeholders, no meta-commentary"
          - "ZERO standalone numeric digits (medical acronyms exempt)"
          - "ZERO em dashes"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (no 'read/reading' references)"
          - "CTA uses default button label (Learn More) or none, no button color/animation/shape/size references"
          - "LENGTH PARITY: final_word_count within +/- 20% of reference_target_word_count"

        on_fail: |
          Report which checks failed.
          If LENGTH PARITY failed: identify the layer with the largest single-layer
          growth delta from Layer Progress, re-run ONLY that layer with explicit
          compression instruction, then re-check.
          For other failures: retry the specific layer. Max 2 retry cycles per
          layer. If still failing, deliver with gaps noted.

      - action: log
        message: "FINAL-GATE PASSED. Solo-generate pipeline complete."

  # ══════════════════════════════════════════════════════
  # PHASE 10: DELIVERY
  # ══════════════════════════════════════════════════════
  - id: delivery
    name: "Rename Working File + Deliver"
    agent: ad-writer-light-chief
    actions:
      - action: rename
        from: "output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy-working.md"
        to: "output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md"
        note: |
          EXCEPTION: if this solo run was invoked from *solo-generate-batch with
          an `output_override`, the working file already lives at the overridden
          path (e.g., output/{niche}/solo-generate-batch-{ts}/ad-{NN}-gen.md)
          and IS the final filename. SKIP the rename entirely. The batch
          orchestrator will produce the SUMMARY.md after all iterations complete.

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO-GENERATE PIPELINE COMPLETE
          ════════════════════════════════════════════════

          RUN FOLDER: output/{niche}/solo-generate-{YYYYMMDD-HHmm}/
          FINAL OUTPUT: output/{niche}/solo-generate-{YYYYMMDD-HHmm}/ad-copy.md

          PIPELINE TYPE: Vertical (single-ad max quality)
          SOURCE: generate (fresh from synthesis brief)
          LAYERS APPLIED: hook, body, cta, upgrade, pictures, loops, triggers

          LAYER SCORECARDS:
          | Layer      | Original | Revised | Delta |
          |------------|----------|---------|-------|
          | hook       | {orig}   | {rev}   | {d}   |
          | body       | {orig}   | {rev}   | {d}   |
          | cta        | {orig}   | {rev}   | {d}   |
          | upgrade    | {orig}   | {rev}   | {d}   |
          | pictures   | {orig}   | {rev}   | {d}   |
          | loops      | {orig}   | {rev}   | {d}   |
          | triggers   | {orig}   | {rev}   | {d}   |

          FINAL QUALITY: {final_composite_score}/100

          NEXT STEPS:
          - Read the file and decide if this ad is ready to deploy
          - Run *solo-generate again for another ad
          - Or run *solo-transmute / *solo-sexy for different generation modes

      - action: log
        message: "SOLO-GENERATE PIPELINE COMPLETE."
```
