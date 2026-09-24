# run-solo-transmute-pipeline

Vertical pipeline. Transmutes ONE ad one-to-one against a chosen reference (default: RANDOM reference from the niche pool) and walks it through ALL 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth. Always YOLO. Always all 7 layers. No flags except optional `{ref_index}` (overrides the random pick).

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES phases. It does NOT implement layer logic.**

Every generation and revision phase MUST load the corresponding standalone task **IN FULL** and execute it exactly as if the user had typed the standalone command directly against the single working ad. The embedded phase descriptions are ORCHESTRATION CUES (source selection, layer order), NOT replacements for the standalone task specs.

### Hard rules (non-negotiable)

1. **Load in full.** When executing a phase, the orchestrator MUST read the full standalone task file and apply every rule, gate, checklist item, scoring dimension, formatting constraint, output constraint, fatal-error check, compliance check, quality gate, and example from that file.
2. **Standalone wins every conflict.**
3. **Same quality bar.** Each phase must satisfy the SAME quality gates and score thresholds as running the standalone command.
4. **Same output rules.** All CAPS-marking (triggers), Format A/B rules (hooks), voiceover rules, zero-standalone-digit rules, zero em-dash rules, mechanism-name-from-reference rules apply IN FULL.
5. **No compression.** There is only ONE ad.

### Phase → Standalone task mapping

| Phase in this pipeline | Standalone task to load in full |
|------------------------|----------------------------------|
| Pattern decode (if needed) | `tasks/decode-patterns.md` |
| Acquire (transmute 1 ad)   | `tasks/transmute-ads.md` (modified for 1 ad against ref #N) |
| Hook layer                 | `tasks/revise-hook.md` |
| Body layer                 | `tasks/revise-body.md` |
| CTA layer                  | `tasks/revise-cta.md` |
| Upgrade layer              | `tasks/upgrade-ads.md` |
| Pictures layer             | `tasks/multiply-pictures.md` |
| Loops layer                | `tasks/inject-loops.md` |
| Triggers layer             | `tasks/revise-triggers.md` |

---

## LENGTH PARITY LAW (applies to EVERY layer phase)

**The reference ad sets the length. Every subsequent layer must preserve it within +/- 20%.**

This is the natural transmute rule: each transmuted ad tracks its reference's word count loosely (the reference format worked). The +/- 20% band is enforced from acquire through all 7 layers.

Hard rules same as `run-solo-generate-pipeline.md` (baseline locked at acquire, per-layer +/- 20%, per-layer growth cap +10%, FINAL-GATE enforces band, retries target the layer with largest growth delta).

---

```yaml
task:
  id: run-solo-transmute-pipeline
  name: "Solo Transmute Pipeline (Vertical Single-Ad Max Quality)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-transmute {niche} [{ref_index}]"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    This is a VERTICAL pipeline. It takes ONE ad transmuted one-to-one against
    a chosen reference and walks it through all 7 layers at MAXIMUM depth per
    layer. Source mode is HARDCODED to `transmute`. Layers are HARDCODED to
    all 7. Mode is HARDCODED to YOLO.

    Same emotional structure as the chosen reference, COMPLETELY different
    expression (vary every line's WORDS, keep every line's EMOTIONAL JOB).

    GOLDEN RULE: every phase MUST treat the layer task as if the user had typed
    `*{layer} {niche}` standalone. Full task spec load.
    Full depth. Zero compression.

  niche_handling: |
    - If {niche} is provided (e.g., *solo-transmute diabetes), proceed immediately.
    - If {niche} is NOT provided, list available niches from input/ subfolders and ASK.
    - If niche folder doesn't exist, ask user to create input/{niche}/reference-ads.md first.
    - Once niche is confirmed, go full YOLO. No more questions.

  arg_parsing:
    ref_index:
      type: integer
      required: false
      default: random
      description: |
        Which reference ad to transmute against (1-based). If not provided,
        the orchestrator DRAWS it with the shell RNG command from
        data/reference-sampling-protocol.md (Rule 2 — never a "mental" pick,
        which biases toward low numbers) AT RUNTIME, over the WHOLE pool — meaning two invocations with the same `*solo-transmute {niche}`
        command will (very likely) pick different references. This is by design:
        this squad uses random sampling as the default so consecutive runs
        cover the reference space organically. To force a specific reference,
        pass it explicitly: `*solo-transmute {niche} 7`. Must be in range
        [1, ref_count] where ref_count is the number of ads in
        input/{niche}/reference-ads.md.

  hardcoded:
    source: "transmute"
    layers: "hook,body,cta,upgrade,pictures,loops,triggers"
    layer_order: "hook → body → cta → upgrade → pictures → loops → triggers"
    pause: false

  dependencies:
    - data/reference-sampling-protocol.md
    - tasks/decode-patterns.md
    - tasks/transmute-ads.md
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
      path: "output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/"
      description: |
        Each *solo-transmute run creates its own dedicated folder. NN is the
        zero-padded ref_index (e.g., tmt03 for reference #3).
    final_ad:
      file: "output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md"
    working_file:
      file: "output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy-working.md"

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
          - {niche} (required)
          - {ref_index} (optional). RESOLUTION RULES:
            * If the user passed an integer → use it directly
              (`ref_selection_mode = "explicit"`).
            * If invoked from *solo-transmute-batch with a ref_index already
              dealt from the batch deck → use it directly, do NOT re-draw
              (`ref_selection_mode = "batch-deck"`).
            * If NOT provided (default case) → run the deck-draw SHELL command
              from data/reference-sampling-protocol.md (Rule 2). It prints
              `ref_count` (ALL ads in the file, no cap) and a shuffled `deck`.
              Take the first card as `ref_index` and mark
              `ref_selection_mode = "random"` (or `"llm-fallback"` if no shell
              was available).
            * Log the chosen ref_index AND the selection mode so the run header
              shows whether the reference was sorted or hand-picked.
      - action: validate
        instruction: |
          - input/{niche}/reference-ads.md must exist with 10+ ads, 50+ words each
          - resolved ref_index must be in range [1, ref_count]
          - DECODE FRESHNESS (data/reference-sampling-protocol.md Rule 5):
            if data/{niche}/pattern-analysis.yaml or synthesis-brief.md is
            missing, has no source_fingerprint, or its sha256 differs from the
            current input/{niche}/reference-ads.md, RUN tasks/decode-patterns.md
            first (load it in full). Skip this check when invoked from a batch
            (the batch already ran it once in its Phase 0).
      - action: log
        message: "INPUT-GATE PASSED. Source: transmute. Ref: #{ref_index} ({ref_selection_mode}). Layers: all 7 in fullsend order."

  # ══════════════════════════════════════════════════════
  # PHASE 1: ACQUIRE THE ONE AD (TRANSMUTE 1)
  # ══════════════════════════════════════════════════════
  - id: acquire-ad-transmute
    name: "Acquire The One Ad (transmute against ref #{ref_index})"
    agent: ad-writer
    task: "tasks/transmute-ads.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-writer with tasks/transmute-ads.md loaded IN FULL, BUT
          execute it for EXACTLY 1 AD (not 10):
          - Transmute one-to-one against reference #{ref_index} from input/{niche}/reference-ads.md
          - Same invisible structure as reference, COMPLETELY different expression
          - Each line of the transmuted ad makes the listener feel the SAME thing
            as the corresponding line of the reference, expressed differently
          - Same FORMAT as the reference (long narrative → long narrative, short UGC → short UGC)
          - Format A output (`**HOOK:**` / `**BODY:**` / `**CTA:**`)
          - English (US) only
          - Mechanism name from the reference (translated if PT-BR)
          - Power words in first 1-2 sentences of hook
          - Length similar to reference (+/- 20%)
          Store: acquired_word_count
          Store: reference_target_word_count (= reference #{ref_index} word count)

      - action: write_working_file
        instruction: |
          Create the run folder: output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/
          Write to: output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy-working.md

          EXCEPTION: if this solo run was invoked from *solo-transmute-batch with
          an `output_override` (which points to a file inside the batch folder,
          e.g., output/{niche}/solo-transmute-batch-{ts}/ad-{NN}-tmt{NN}.md), SKIP
          folder creation and write the working file directly to the overridden
          path. The batch orchestrator created the batch folder ONCE for the
          whole run.

          Header format:
          ```
          # Solo Transmute Pipeline Working File
          - Niche: {niche}
          - Source: transmute (ref #{ref_index}, selection: {ref_selection_mode})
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
        message: "AD ACQUIRED (transmute ref #{ref_index}). Starting vertical pipeline (7 layers)."

  # ══════════════════════════════════════════════════════
  # PHASES 2-8: SAME 7 LAYERS AS run-solo-generate-pipeline.md
  # ══════════════════════════════════════════════════════
  # The 7 layer phases (hook, body, cta, upgrade, pictures, loops, triggers)
  # are IDENTICAL to the corresponding phases in run-solo-generate-pipeline.md.
  # See that file for the full instructions. Each layer:
  #   - Loads its standalone task in full
  #   - Applies every rule with zero compression
  #   - Preserves all previous layers
  #   - Honors LENGTH PARITY (+/- 20% of reference_target_word_count)
  #   - Honors per-layer growth cap (+10%)
  #   - Updates the working file with the Layer Progress row and Layer Scorecards
  #
  # The only differences vs solo-generate are:
  #   - Source tag is tmt{NN} instead of gen
  #   - reference_target_word_count is the reference #{ref_index} word count
  #     (not the average across references)

  - id: hook-layer
    name: "Hook Revision (Conversion Alchemist™)"
    agent: hook-specialist
    task: "tasks/revise-hook.md"
    instruction: "Same as run-solo-generate-pipeline.md::hook-layer (load tasks/revise-hook.md IN FULL, all rules apply, output Format B)."

  - id: body-layer
    name: "Body Revision (Conversion Alchemist™)"
    agent: body-specialist
    task: "tasks/revise-body.md"
    instruction: "Same as run-solo-generate-pipeline.md::body-layer (load tasks/revise-body.md IN FULL, revise only **Body:**, hooks/CTA preserved)."

  - id: cta-layer
    name: "CTA Revision (Conversion Alchemist™)"
    agent: ad-writer-light-chief
    task: "tasks/revise-cta.md"
    instruction: "Same as run-solo-generate-pipeline.md::cta-layer (load tasks/revise-cta.md IN FULL, revise only **CTA:**, hooks/body preserved)."

  - id: upgrade-layer
    name: "Upgrade (Psicologia de Ads)"
    agent: ad-psychologist
    task: "tasks/upgrade-ads.md"
    instruction: "Same as run-solo-generate-pipeline.md::upgrade-layer (load tasks/upgrade-ads.md IN FULL, sub-persona psychology)."

  - id: pictures-layer
    name: "Pictures (Visual Scene Amplification)"
    agent: ad-writer-light-chief
    task: "tasks/multiply-pictures.md"
    instruction: "Same as run-solo-generate-pipeline.md::pictures-layer."

  - id: loops-layer
    name: "Loops (Rhythm + Triplets + Inflections)"
    agent: ad-writer-light-chief
    task: "tasks/inject-loops.md"
    instruction: "Same as run-solo-generate-pipeline.md::loops-layer."

  - id: triggers-layer
    name: "Triggers (Conversion Alchemist™ Vocabulary)"
    agent: ad-writer-light-chief
    task: "tasks/revise-triggers.md"
    instruction: "Same as run-solo-generate-pipeline.md::triggers-layer (CAPS LOCK marking on swaps)."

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
          - "Mechanism name from reference #{ref_index} preserved throughout"
          - "Power words present in hook"
          - "ZERO standalone numeric digits (medical acronyms exempt)"
          - "ZERO em dashes"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (no 'read/reading' references)"
          - "CTA uses default button label (Learn More) or none, no button color/animation/shape/size references"
          - "LENGTH PARITY: final_word_count within +/- 20% of reference #{ref_index} word count"

        on_fail: |
          Same retry logic as solo-generate-pipeline.

      - action: log
        message: "FINAL-GATE PASSED. Solo-transmute pipeline complete."

  # ══════════════════════════════════════════════════════
  # PHASE 10: DELIVERY
  # ══════════════════════════════════════════════════════
  - id: delivery
    name: "Rename Working File + Deliver"
    agent: ad-writer-light-chief
    actions:
      - action: rename
        from: "output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy-working.md"
        to: "output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md"
        note: |
          EXCEPTION: if this solo run was invoked from *solo-transmute-batch with
          an `output_override`, the working file already lives at the overridden
          path (e.g., output/{niche}/solo-transmute-batch-{ts}/ad-{NN}-tmt{NN}.md)
          and IS the final filename. SKIP the rename entirely. The batch
          orchestrator will produce the SUMMARY.md after all iterations complete.

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO-TRANSMUTE PIPELINE COMPLETE
          ════════════════════════════════════════════════

          RUN FOLDER: output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/
          FINAL OUTPUT: output/{niche}/solo-transmute-{YYYYMMDD-HHmm}-tmt{NN}/ad-copy.md

          PIPELINE TYPE: Vertical (single-ad max quality)
          SOURCE: transmute against reference #{ref_index}
          LAYERS APPLIED: hook, body, cta, upgrade, pictures, loops, triggers

          LAYER SCORECARDS: (full per-layer table)

          NEXT STEPS:
          - Read and decide deployment-readiness
          - Run *solo-transmute {niche} {next_ref_index} to transmute against another reference
          - Or run *solo-generate / *solo-sexy for different generation modes

      - action: log
        message: "SOLO-TRANSMUTE PIPELINE COMPLETE."
```
