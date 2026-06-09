# run-cross-transmute-batch-pipeline

Batch wrapper for the vertical cross-transmute pipeline. Runs `*cross-transmute` N times — from the SAME source champion into the SAME target niche — to produce N distinct, fully-revised target-niche variations at max quality. The source champion is decoded into a source spine ONCE and shared across all iterations.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES N independent cross-transmute runs. It does NOT implement layer logic.**

Every iteration (1..N) MUST execute `tasks/run-cross-transmute-pipeline.md` **IN FULL** exactly as if the user had typed `*cross-transmute {source_niche} {target_niche}` standalone — which means run-cross-transmute-pipeline's own DELEGATION PROTOCOL applies transitively to every iteration, and every layer within every iteration loads its full standalone task.

### Hard rules (non-negotiable)

1. **Each iteration is a full cross-transmute run.** No iteration gets a "lighter" version. Every iteration reads `tasks/run-cross-transmute-pipeline.md` in full and honors its delegation protocol completely.

2. **Transitive delegation.** Because run-cross-transmute-pipeline.md delegates each layer to its standalone task, every layer of every iteration inherits the full standalone spec automatically. CAPS-marking, Format A/B, voiceover rules, quality gates, the CROSS-NICHE LAW — everything propagates.

3. **No cross-iteration compression.** Running N iterations does NOT permit shortcutting any of them. Budget accordingly. If budget runs out mid-batch, stop cleanly at the end of the last fully-completed iteration and report the partial delivery — do not degrade later iterations to fit.

4. **Iteration isolation.** Each iteration writes its own file and produces its own scorecard trail. No iteration reuses context from another beyond the shared source spine and the cross-batch diversity rules (brain rotation, opening-hook uniqueness, mechanism rotation).

5. **Standalone wins every conflict.** If any embedded description here or in run-cross-transmute-pipeline.md contradicts a rule from an underlying layer task, the layer task WINS.

### SOURCE SPINE IS DECODED ONCE

The source champion does not change across iterations, so its invisible structure does not either. The batch orchestrator decodes `input/{source_niche}/champion-ad.md` into `source-spine.md` ONCE (Phase 1) and places it at the batch-folder root. Every iteration reuses that shared spine and SKIPS its own decode-source-champion phase. What varies per iteration is the TARGET-side expression: lead brain, target mechanism angle, opening-hook wording.

### Delegation chain

```
*cross-transmute-batch  →  run-cross-transmute-batch-pipeline.md (this file)
                       →  decode source champion ONCE → source-spine.md (shared)
                       →  per iteration: run-cross-transmute-pipeline.md (loaded in full, decode-source SKIPPED)
                                         →  per layer: tasks/revise-{layer}.md (loaded in full)
```

Every level loads the next level IN FULL. Zero summarization.

---

```yaml
task:
  id: run-cross-transmute-batch-pipeline
  name: "Cross-Transmute Batch Pipeline (N × Vertical Single-Ad, Cross-Niche)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*cross-transmute-batch {source_niche} {target_niche} {count} [--layers=<list>]"
  execution_mode: yolo
  elicit: niches_only
  zero_questions: true

  philosophy: |
    Cross-transmute-batch is the max-quality way to port ONE proven champion ad
    from a source niche into MANY distinct variations for a target niche in one
    shot. Instead of running *cross-transmute repeatedly, it runs N INDEPENDENT
    vertical cross-transmute pipelines — each variation gets the full depth of a
    standalone command at every layer, all anchored to the SAME source emotional
    spine but each exploring a different target-side angle (different lead brain,
    different target mechanism emphasis, different opening hook).

    Cost: ~N × the cost of one *cross-transmute (which itself runs all 7 layers
    at standalone depth) PLUS one source decode. Benefit: a deployable arsenal of
    target-niche ads that all inherit the conversion structure of a single proven
    winner.

    Use when you have one champion in niche A and want a batch of native niche-B
    ads built on its DNA.

  niche_handling: |
    - Requires TWO niches + a count: {source_niche} {target_niche} {count}.
    - If a niche is missing, list niches and ASK. If count is missing/out of
      range, ASK.
    - {source_niche} must differ from {target_niche}.
    - {count} is REQUIRED. Range 1-30. Soft-warn if count > 15.
    - Once both niches + count confirmed, parse flags and go full YOLO.

  flag_parsing:
    count:
      required: true
      type: integer
      range: "1-30"
      warning_threshold: 15
      warning_message: |
        Cross-transmute-batch with {count} ads will consume significant budget.
        Each ad runs a full vertical pipeline (all 7 layers by default).
        Continuing in YOLO mode.
    layers:
      default: "hook,body,cta,upgrade,pictures,loops,triggers"
      description: "Comma-separated subset in fullsend order. Default is all 7."

  dependencies:
    - tasks/run-cross-transmute-pipeline.md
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
    target_reference_ads:
      file: "input/{target_niche}/reference-ads.md"
      required: true
    target_pattern_analysis:
      file: "data/{target_niche}/pattern-analysis.yaml"
      auto_create: true
    target_synthesis_brief:
      file: "data/{target_niche}/synthesis-brief.md"
      auto_create: true

  outputs:
    batch_folder:
      path: "output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/"
      description: |
        Created ONCE under the TARGET niche. Holds the shared source-spine.md,
        all iteration files, and SUMMARY.md.
    shared_source_spine:
      file: "output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/source-spine.md"
      description: "Decoded once; reused by every iteration."
    individual_files:
      pattern: "output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/ad-{NN}-xfrom.md"
      description: |
        One file per iteration. NN is the zero-padded iteration index (01, 02, ...).
        Each file is a complete cross-transmute output (Format B + per-layer
        scorecards + CROSS-NICHE MAPPING TABLE). The "xfrom" tag marks it as a
        cross-niche port.
    batch_summary:
      file: "output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/SUMMARY.md"

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION + BATCH PLANNING
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Batch Input Validation"
    agent: ad-writer-light-chief
    gate: BATCH-INPUT-GATE
    actions:
      - action: parse_flags
        instruction: |
          Parse command line:
          - {source_niche}, {target_niche} required positional args
          - {count} required positional arg (after the two niches)
          - --layers (default: all 7)
      - action: validate
        checks:
          - "source_niche != target_niche (else redirect to *solo-transmute-batch)"
          - "count is integer in range 1-30"
          - "input/{source_niche}/champion-ad.md exists and is non-empty (else HALT, ask user to paste it)"
          - "input/{target_niche}/reference-ads.md exists with 10+ ads, 50+ words each"
      - action: warn_thresholds
        instruction: "If count > 15: emit soft warning (continue in YOLO)."
      - action: ensure_target_decode_exists
        instruction: |
          If data/{target_niche}/pattern-analysis.yaml or synthesis-brief.md
          missing, run tasks/decode-patterns.md on the TARGET niche ONCE before
          the loop. Capture TARGET avg_reference_word_count (the length baseline
          for every iteration).
      - action: build_iteration_plan
        instruction: |
          Build an N-row iteration plan. Each row pre-assigns:
          - A DIFFERENT lead brain per iteration (cycle the brain bank; if
            count > brain_bank_size, allow repeats spaced apart).
          - A target mechanism angle to emphasize (rotate across the TARGET
            mechanism inventory from data/{target_niche}/pattern-analysis.yaml so
            variations do not all lean on the same target mechanism).

          ALL iterations share the same source spine and the same target niche.
          Source-tag is `xfrom` (cross-niche port). Store the plan:
          | Iter | Lead Brain  | Target Mechanism Angle | Source Tag |
          |------|-------------|------------------------|------------|
          | 01   | Halbert     | viral cinnamon recipe  | xfrom      |
          | 02   | Schwartz    | morning glucose ritual | xfrom      |
          | ...
      - action: log
        message: |
          BATCH-INPUT-GATE PASSED.
          Source niche: {source_niche} (champion-ad)
          Target niche: {target_niche}
          Count: {count}
          Layers per iteration: {layers}
          Iteration plan built: {count} rows
          Lead brains assigned: {brain_list}
          Target mechanism angles: {mechanism_list}

  # ══════════════════════════════════════════════════════
  # PHASE 1: DECODE SOURCE CHAMPION ONCE (SHARED SPINE)
  # ══════════════════════════════════════════════════════
  - id: decode-source-once
    name: "Decode Source Champion Into Shared Spine"
    agent: pattern-decoder
    task: "tasks/decode-patterns.md"
    actions:
      - action: create_batch_folder
        instruction: |
          Create the batch folder ONCE:
          output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/
          All iteration files, the shared spine, and the SUMMARY live here.
      - action: decode_single_ad
        instruction: |
          Run the decode-source-champion logic from run-cross-transmute-pipeline.md
          (Phase 1a) ONCE on input/{source_niche}/champion-ad.md. Write the spine to:
          {batch_folder}/source-spine.md
          This shared spine is the structural map for ALL {count} iterations.
      - action: log
        message: "SHARED SOURCE SPINE DECODED ({source_niche} champion). Reused across all {count} iterations."

  # ══════════════════════════════════════════════════════
  # PHASE 2: BATCH EXECUTION LOOP
  # ══════════════════════════════════════════════════════
  - id: batch-loop
    name: "Execute N Cross-Transmute Pipelines"
    agent: ad-writer-light-chief
    actions:
      - action: loop
        iterations: "{count}"
        instruction: |
          For iteration K in 1..count:

          1. Read iteration plan row K → lead brain + target mechanism angle.

          2. Invoke tasks/run-cross-transmute-pipeline.md with:
             - source_niche = {source_niche}
             - target_niche = {target_niche}
             - source_mode = cross-transmute (hardcoded)
             - layers = {layers}
             - pause = false (always YOLO in batch mode)
             - pre_assigned_brain = plan[K].lead_brain
             - pre_assigned_mechanism_angle = plan[K].target_mechanism_angle
             - shared_source_spine = {batch_folder}/source-spine.md  (SKIP the
               per-iteration decode-source-champion phase; reuse this file)
             - output_override = {batch_folder}/ad-{KK}-xfrom.md
               (KK is the zero-padded iteration index)

          When output_override + shared_source_spine are set, the nested cross
          pipeline MUST:
          - SKIP creation of its own cross-transmute-* folder
          - SKIP its own decode-source-champion phase (use the shared spine)
          - Write its working file AND final file to the overridden path
          - Skip the final rename step (file is already at its final name)

          3. Capture the final scorecard from the pipeline result.
          4. Append iteration summary to a running batch summary table.
          5. Move to next iteration.

          BATCH CROSS-AD DIVERSITY RULES (enforced between iterations):
          - No lead brain repeats within the batch (unless count > brain_bank_size).
          - No two iterations share the same opening hook wording.
          - Rotate the emphasized TARGET mechanism angle across iterations so the
            batch covers the target mechanism inventory, not one mechanism N times.
          - Each iteration is INDEPENDENT (shares only the source spine + target data).
      - action: log
        message: "BATCH LOOP COMPLETE. {count} cross-transmute pipelines executed."

  # ══════════════════════════════════════════════════════
  # PHASE 3: BATCH SUMMARY
  # ══════════════════════════════════════════════════════
  - id: batch-summary
    name: "Build Batch Summary File"
    agent: ad-writer-light-chief
    actions:
      - action: write_summary
        file: "{batch_folder}/SUMMARY.md"
        content: |
          # Cross-Transmute Batch Pipeline Summary

          - Source niche: {source_niche} (champion-ad)
          - Target niche: {target_niche}
          - Count: {count}
          - Source mode: cross-transmute
          - Shared source spine: source-spine.md
          - Layers per iteration: {layers}
          - Timestamp: {YYYYMMDD-HHmm}
          - Batch folder: output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/

          ## Iteration Index

          | # | Brain | Target Mechanism Angle | File | Hook | Body | CTA | Composite |
          |---|-------|------------------------|------|------|------|-----|-----------|
          | 01 | Halbert | viral cinnamon recipe | ad-01-xfrom.md | 88 | 90 | 89 | 89 |
          | 02 | Schwartz | morning glucose ritual | ad-02-xfrom.md | 86 | 91 | 90 | 89 |
          | ... |

          ## Aggregate Stats

          - Average hook score: {avg_hook}
          - Average body score: {avg_body}
          - Average CTA score: {avg_cta}
          - Average composite: {avg_composite}
          - Lead brains used: {brain_list}
          - Target mechanism angles covered: {mechanism_list}
          - Sub-personas used: {persona_list}

          ## Top 3 Ads by Composite Score

          1. {iter} — {score} — {file}
          2. {iter} — {score} — {file}
          3. {iter} — {score} — {file}
      - action: present
        content: |
          ════════════════════════════════════════════════
          CROSS-TRANSMUTE BATCH PIPELINE COMPLETE
          ════════════════════════════════════════════════

          DELIVERED: {count} {target_niche} ads ported from one {source_niche} champion

          BATCH FOLDER: output/{target_niche}/cross-transmute-batch-{YYYYMMDD-HHmm}-from-{source_niche}/

          FILES (inside the batch folder):
          - 1 × source-spine.md (shared structural map)
          - {count} × ad-NN-xfrom.md
          - 1 × SUMMARY.md (index)

          QUALITY MODE: Vertical cross-niche (each ad = full standalone depth per layer)
          SOURCE: {source_niche} champion → TARGET: {target_niche}

          AGGREGATE SCORES:
          - Avg hook: {avg_hook}/100
          - Avg body: {avg_body}/100
          - Avg CTA: {avg_cta}/100
          - Avg composite: {avg_composite}/100

          TOP 3: {top_3_list}

          NEXT STEPS:
          - Read SUMMARY.md to pick winners
          - Deploy top ads to the {target_niche} market
          - Port the same champion to another niche with *cross-transmute-batch {source_niche} {other_niche} {N}
      - action: log
        message: "CROSS-TRANSMUTE BATCH COMPLETE. {count} max-quality {target_niche} ads delivered."
```
