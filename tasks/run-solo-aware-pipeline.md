# run-solo-aware-pipeline

Vertical pipeline. Generates ONE ad calibrated to a single Schwartz awareness stage and walks it through ALL 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Always YOLO. Always all 7 layers. No flags. The awareness stage is the ONLY thing that differs from solo-generate — it reconfigures the acquire phase (lead type, mechanism timing, proof load, CTA temperature, natural length). The 7 layers are identical.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES phases. It does NOT implement layer logic.**

Every generation and revision phase MUST load the corresponding standalone task **IN FULL** and execute it exactly as if the user had typed the standalone command directly against the single working ad. The embedded phase descriptions in the YAML block below are ORCHESTRATION CUES (source selection, awareness stage, layer order), NOT replacements for the standalone task specs.

The entire philosophy of this squad ("vertical, max quality, every layer at standalone depth") depends on this protocol being honored absolutely. There is NO compression budget here, because there is only ONE ad.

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
| Acquire (1 ad, stage-calibrated) | `tasks/generate-aware-ads.md` |
| Hook layer                 | `tasks/revise-hook.md` |
| Body layer                 | `tasks/revise-body.md` |
| CTA layer                  | `tasks/revise-cta.md` |
| Upgrade layer              | `tasks/upgrade-ads.md` |
| Pictures layer             | `tasks/multiply-pictures.md` |
| Loops layer                | `tasks/inject-loops.md` |
| Triggers layer             | `tasks/revise-triggers.md` |

---

## AWARENESS STAGE RESOLUTION (applies to Phase 0)

The `{stage}` argument is OPTIONAL. Resolve it to one canonical slug before acquire:

| Input (any of) | Canonical stage | Slug |
|----------------|-----------------|------|
| `1`, `unaware` | Unaware | `unaware` |
| `2`, `problem`, `problem-aware` | Problem-Aware | `problem` |
| `3`, `solution`, `solution-aware` | Solution-Aware | `solution` |
| `4`, `product`, `product-aware` | Product-Aware | `product` |
| `5`, `most`, `most-aware` | Most-Aware | `most` |

**Default when `{stage}` is omitted: `problem` (Problem-Aware)** — the workhorse of cold paid traffic. The resolved stage MUST be logged in the run header and the working-file header so the user always sees which stage was used (mirrors how *solo-transmute logs the chosen reference index).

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

> Stage note: the awareness stage BIASES the length anchor (unaware → long/narrative reference; most-aware → short reference), but the band stays +/- 20% of whatever anchor the acquire phase locked. See `awareness_stage_playbook.natural_length` in `tasks/generate-aware-ads.md`.

---

```yaml
task:
  id: run-solo-aware-pipeline
  name: "Solo Aware Pipeline (Vertical Single-Ad, Awareness-Stage Calibrated)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-aware {niche} {stage}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    This is a VERTICAL pipeline. It takes ONE ad freshly generated from the
    synthesis brief AT A SPECIFIC SCHWARTZ AWARENESS STAGE and walks it through
    all 7 layers at MAXIMUM depth per layer. Source mode is HARDCODED to `aware`.
    Layers are HARDCODED to all 7 in fullsend order. Mode is HARDCODED to YOLO.
    The awareness stage is the acquisition leverage point — it changes the lead
    type, mechanism timing, proof load, CTA temperature, and natural length. The
    7 layers are identical to solo-generate.

    GOLDEN RULE: every phase in this pipeline MUST treat the layer task as if
    the user had just typed `*{layer} {niche}` standalone. Full task spec
    load. Full depth. Zero compression. Zero rushing.

  niche_handling: |
    - If {niche} is provided (e.g., *solo-aware diabetes 1), proceed immediately.
    - If {niche} is NOT provided, list available niches from input/ subfolders and ASK.
    - If niche folder doesn't exist, ask user to create input/{niche}/reference-ads.md first.
    - {stage} is OPTIONAL. Resolve per AWARENESS STAGE RESOLUTION above. Default
      = problem (Problem-Aware) when omitted. Always log the resolved stage.
    - Once niche is confirmed, go full YOLO. No more questions.

  hardcoded:
    source: "aware"
    layers: "hook,body,cta,upgrade,pictures,loops,triggers"
    layer_order: "hook → body → cta → upgrade → pictures → loops → triggers"
    pause: false

  dependencies:
    - tasks/decode-patterns.md
    - tasks/generate-aware-ads.md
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
    awareness_stage:
      type: "string | integer"
      required: false
      default: "problem"
      description: "Schwartz stage. Resolved to unaware|problem|solution|product|most."

  outputs:
    run_folder:
      path: "output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/"
      description: "Each *solo-aware run creates its own dedicated folder, tagged with the stage."
    final_ad:
      file: "output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/ad-copy.md"
      description: "The single refined ad with full scorecard trail per layer."
    working_file:
      file: "output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/ad-copy-working.md"
      description: "Temporary working file. Renamed to ad-copy.md at delivery."

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION + STAGE RESOLUTION
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Input Validation + Awareness Stage Resolution"
    agent: ad-writer-light-chief
    gate: INPUT-GATE
    actions:
      - action: resolve_stage
        instruction: |
          Resolve the {stage} argument per AWARENESS STAGE RESOLUTION:
          - Accept number 1-5 OR name. Normalize to one slug:
            unaware | problem | solution | product | most
          - If {stage} omitted, default to `problem` (Problem-Aware).
          - Store: awareness_stage (canonical), stage_slug.
      - action: validate
        instruction: |
          - input/{niche}/reference-ads.md must exist with 10+ ads, 50+ words each
          - If data/{niche}/pattern-analysis.yaml or synthesis-brief.md missing,
            RUN tasks/decode-patterns.md first (load it in full)
      - action: log
        message: "INPUT-GATE PASSED. Source: aware. Awareness stage: {awareness_stage} ({stage_slug}). Layers: all 7 in fullsend order."

  # ══════════════════════════════════════════════════════
  # PHASE 1: ACQUIRE THE ONE AD (STAGE-CALIBRATED GENERATE)
  # ══════════════════════════════════════════════════════
  - id: acquire-aware
    name: "Acquire The One Ad (awareness-stage generate)"
    agent: ad-writer
    task: "tasks/generate-aware-ads.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-writer with tasks/generate-aware-ads.md loaded IN FULL,
          for EXACTLY 1 AD at the resolved {awareness_stage}:
          - Pass awareness_stage = {awareness_stage} (slug). Honor its playbook row
            (lead type, mechanism entry, proof load, CTA temperature, natural length).
          - Use synthesis-brief.md as context
          - Pick 1 lead brain consistent with the stage (or pre_assigned_brain if batch)
          - Format A output (`**HOOK:**` / `**BODY:**` / `**CTA:**`)
          - English (US) only
          - Mechanism name from references (translated if PT-BR)
          - Power words in first 1-2 sentences of hook (unaware exception: by sentence 3)
          - Full scorecard (Hook/Credibility/CTA/Originality + Awareness Fit /10)
          - LENGTH PARITY: compute the reference length anchor BIASED to the stage's
            natural length (unaware → long/narrative ref; most → short ref; others →
            reference average). Use it as target. Stay inside +/- 20% band.
          Store: acquired_word_count
          Store: reference_target_word_count
          Store: awareness_fit_score

      - action: write_working_file
        instruction: |
          Create the run folder: output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/
          Write the acquired ad to: .../ad-copy-working.md

          EXCEPTION: if this solo run was invoked from *solo-aware-batch with an
          `output_override` (which points to a file inside the batch folder, e.g.,
          output/{niche}/solo-aware-batch-{ts}/ad-{NN}-aware-{stage_slug}.md), SKIP
          folder creation and write the working file directly to the overridden
          path. The batch orchestrator created the batch folder ONCE for the whole run.

          Header format:
          ```
          # Solo Aware Pipeline Working File
          - Niche: {niche}
          - Source: aware
          - Awareness stage: {awareness_stage} ({stage_slug})
          - Layers queued: hook,body,cta,upgrade,pictures,loops,triggers (ALL 7, FIXED)
          - Timestamp: {YYYYMMDD-HHmm}
          - Reference target word count: {reference_target_word_count}
          - Length band: [{0.80 × target}, {1.20 × target}] (+/- 20%)
          - Acquired word count: {acquired_word_count}
          - Awareness Fit (acquire): {awareness_fit_score}/10

          ## Layer Progress
          | Layer | Status | Score | Word Count | Growth vs Previous | In Band? |
          |---|---|---|---|---|---|
          | (acquire) | done | — | {acquired_word_count} | — | {yes/no} |

          ## Current Ad State
          {the ad text in Format A}
          ```

      - action: log
        message: "AD ACQUIRED at stage {awareness_stage}. Starting vertical pipeline (7 layers)."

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

          STAGE PRESERVATION: keep the awareness-stage calibration intact — all 4
          hooks must still suit a prospect AT {awareness_stage} (e.g., unaware hooks
          stay indirect/no-mechanism; most-aware hooks stay direct/offer-forward).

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

          STAGE PRESERVATION: keep the mechanism-entry timing and proof load that
          the {awareness_stage} calibration set (don't surface the mechanism early
          for an unaware ad, don't bury it for a solution-aware ad).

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

          STAGE PRESERVATION: keep the CTA at the {awareness_stage} temperature
          (soft/discovery for unaware, up to maximum/direct for most-aware). Any
          scarcity/urgency MUST carry a credible stated reason (OG-14).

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

          STAGE PRESERVATION: identity framing must not drag the mechanism earlier
          or later than the {awareness_stage} calibration intends.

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
          - "Awareness-stage calibration intact (lead type, mechanism timing, proof load, CTA temperature still match {awareness_stage})"
          - "Mechanism names preserved throughout"
          - "Power words present in hook (first 1-2 sentences; unaware exception: by sentence 3)"
          - "No placeholders, no meta-commentary"
          - "ZERO standalone numeric digits (medical acronyms exempt)"
          - "ZERO em dashes"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (no 'read/reading' references)"
          - "CTA uses default button label (Learn More) or none, no button color/animation/shape/size references"
          - "Any scarcity/urgency claim carries a credible stated reason (OG-14)"
          - "LENGTH PARITY: final_word_count within +/- 20% of reference_target_word_count"

        on_fail: |
          Report which checks failed.
          If LENGTH PARITY failed: identify the layer with the largest single-layer
          growth delta from Layer Progress, re-run ONLY that layer with explicit
          compression instruction, then re-check.
          For other failures: retry the specific layer. Max 2 retry cycles per
          layer. If still failing, deliver with gaps noted.

      - action: log
        message: "FINAL-GATE PASSED. Solo-aware pipeline complete."

  # ══════════════════════════════════════════════════════
  # PHASE 10: DELIVERY
  # ══════════════════════════════════════════════════════
  - id: delivery
    name: "Rename Working File + Deliver"
    agent: ad-writer-light-chief
    actions:
      - action: rename
        from: "output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/ad-copy-working.md"
        to: "output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/ad-copy.md"
        note: |
          EXCEPTION: if this solo run was invoked from *solo-aware-batch with an
          `output_override`, the working file already lives at the overridden path
          (e.g., output/{niche}/solo-aware-batch-{ts}/ad-{NN}-aware-{stage_slug}.md)
          and IS the final filename. SKIP the rename entirely. The batch
          orchestrator will produce the SUMMARY.md after all iterations complete.

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO-AWARE PIPELINE COMPLETE
          ════════════════════════════════════════════════

          RUN FOLDER: output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/
          FINAL OUTPUT: output/{niche}/solo-aware-{YYYYMMDD-HHmm}-{stage_slug}/ad-copy.md

          PIPELINE TYPE: Vertical (single-ad max quality)
          SOURCE: aware (fresh from synthesis brief, calibrated to a Schwartz stage)
          AWARENESS STAGE: {awareness_stage} ({stage_slug})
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

          AWARENESS FIT (acquire): {awareness_fit_score}/10
          FINAL QUALITY: {final_composite_score}/100

          NEXT STEPS:
          - Read the file and decide if this ad is ready to deploy
          - Run *solo-aware {niche} {another_stage} to cover a different funnel position
          - Or run *solo-aware-batch {niche} 5 for the full awareness ladder

      - action: log
        message: "SOLO-AWARE PIPELINE COMPLETE."
```
