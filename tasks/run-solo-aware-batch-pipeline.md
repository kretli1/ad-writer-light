# run-solo-aware-batch-pipeline

Batch wrapper for the vertical solo-aware pipeline. Runs `*solo-aware` N times, CYCLING THROUGH the 5 Schwartz awareness stages, to produce N fully-revised ads at max quality. `count=5` produces the canonical awareness ladder (one ad per stage, in order).

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES N independent solo-aware runs. It does NOT implement layer logic.**

Every iteration (1..N) in this batch pipeline MUST execute `tasks/run-solo-aware-pipeline.md` **IN FULL** exactly as if the user had typed `*solo-aware {niche} {stage}` standalone — which means run-solo-aware-pipeline's own DELEGATION PROTOCOL applies transitively to every iteration, and every layer within every iteration loads its full standalone task.

### Hard rules (non-negotiable)

1. **Each iteration is a full solo-aware run.** No iteration gets a "lighter" version. Every iteration reads `tasks/run-solo-aware-pipeline.md` in full and honors its delegation protocol completely.

2. **Transitive delegation.** Because run-solo-aware-pipeline.md delegates each layer to its standalone task (tasks/revise-hook.md, tasks/revise-body.md, etc.), every layer of every iteration in this batch inherits the full standalone spec automatically. CAPS-marking, Format A/B, voiceover rules, quality gates — everything propagates.

3. **No cross-iteration compression.** Running N iterations does NOT give the orchestrator permission to shortcut any of them. Budget accordingly. If budget runs out mid-batch, stop cleanly at the end of the last fully-completed iteration and report the partial delivery — do not degrade later iterations to fit.

4. **Iteration isolation.** Each iteration writes its own file and produces its own scorecard trail. No iteration reuses context from another beyond the cross-batch diversity rules (stage rotation, lead brain rotation within a stage, opening-hook uniqueness).

5. **Standalone wins every conflict.** If any embedded description in THIS pipeline or in run-solo-aware-pipeline.md contradicts a rule from the underlying layer tasks (revise-hook.md, revise-body.md, etc.), the layer task WINS. No exceptions.

### Delegation chain

```
*solo-aware-batch  →  run-solo-aware-batch-pipeline.md (this file)
                  →  per iteration: run-solo-aware-pipeline.md (loaded in full)
                                    →  per layer: tasks/revise-{layer}.md (loaded in full)
```

Every level loads the next level IN FULL. Zero summarization.

### Why this protocol exists

Solo-aware-batch's value proposition is "the funnel covered end-to-end, each ad at standalone quality". If any link in the delegation chain is shortcut, the promise breaks. This protocol makes the chain enforceable end-to-end.

---

## STAGE ROTATION (the diversity axis — replaces generate-batch's brain rotation as primary)

Iteration K maps to a Schwartz stage by cycling the 5 stages in canonical order:

```
stage_for(K) = STAGES[((K - 1) mod 5)]
STAGES = [unaware, problem, solution, product, most]   # 1→unaware ... 5→most
```

- `count = 5` → the full ladder: exactly one ad per stage, in funnel order.
- `count = 10` → two ads per stage (still in cycling order).
- `count` not a multiple of 5 → some stages appear one extra time. This is allowed; note it in the SUMMARY (mirrors transmute-batch's reference-cycling soft note).

**Lead brain rotation is the SECONDARY axis:** when two iterations land on the same stage (count > 5), they MUST use different lead brains and different opening-hook wording so the two ads for that stage are not twins.

---

```yaml
task:
  id: run-solo-aware-batch-pipeline
  name: "Solo Aware Batch Pipeline (N × Vertical Single-Ad, Awareness Ladder)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-aware-batch {niche} {count} [--layers=<list>]"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    Solo-aware-batch is the max-quality way to cover MULTIPLE funnel positions in
    one shot. Instead of typing `*solo-aware {niche} {stage}` once per stage, it
    runs N INDEPENDENT vertical solo-aware pipelines, cycling the 5 Schwartz
    awareness stages — each ad gets the full depth of a standalone command at
    every layer.

    count=5 is the headline use: the complete awareness ladder (unaware →
    problem → solution → product → most), ready to wire into a funnel from cold
    traffic to retargeting.

    Cost: ~N × the cost of one *solo-aware (each runs all 7 layers at standalone
    depth). Benefit: every ad is treated as if it were the only ad in the world.
    No compression, no rushing, no cross-ad context dilution.

  niche_handling: |
    - If {niche} is provided, proceed immediately.
    - If {niche} is NOT provided, list available niches and ASK.
    - {count} is REQUIRED. Typical range: 5-15. count=5 = full ladder. Soft-warn if count > 15.
    - Once niche + count confirmed, parse flags and go full YOLO. Stages are
      assigned automatically by STAGE ROTATION — the user does NOT pick stages.

  flag_parsing:
    count:
      required: true
      type: integer
      range: "1-30"
      warning_threshold: 15
      warning_message: |
        Solo-aware-batch with {count} ads will consume significant budget.
        Each ad runs a full vertical pipeline (all 7 layers by default).
        Continuing in YOLO mode.

    layers:
      default: "hook,body,cta,upgrade,pictures,loops,triggers"
      description: "Same as solo-aware — comma-separated subset in fullsend order. Default is all 7."

  dependencies:
    - tasks/run-solo-aware-pipeline.md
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
      auto_create: true
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      auto_create: true

  outputs:
    batch_folder:
      path: "output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/"
      description: |
        Each *solo-aware-batch run creates its own dedicated folder.
        ALL iteration files and the SUMMARY live inside this single folder.
        Created ONCE at the start of the batch; reused across every iteration.
    individual_files:
      pattern: "output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/ad-{NN}-aware-{stage_slug}.md"
      description: |
        One file per iteration inside the batch folder. NN is zero-padded
        index (01, 02, ...); stage_slug is the iteration's Schwartz stage. Each
        file is self-contained — a complete solo-aware pipeline output (Format B
        + per-layer scorecards).
    batch_summary:
      file: "output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
      description: |
        Index file grouping all N ads BY STAGE (ladder view) with their scorecards
        and file paths. Lives at the root of the batch folder.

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
          - {count} is required positional arg (after niche)
          - --layers (default: all 7)

      - action: validate
        checks:
          - "count is integer in range 1-30"
          - "input/{niche}/reference-ads.md exists with 10+ ads, 50+ words each"

      - action: warn_thresholds
        instruction: |
          - If count > 15: emit soft warning (continue in YOLO)

      - action: ensure_decode_exists
        instruction: |
          If data/{niche}/pattern-analysis.yaml or data/{niche}/synthesis-brief.md
          missing, run tasks/decode-patterns.md once before starting the batch loop.
          This avoids running decode N times.

      - action: build_iteration_plan
        instruction: |
          Build an N-row iteration plan. STAGE ROTATION is the primary axis:
          row K → stage STAGES[((K-1) mod 5)] with STAGES = [unaware, problem,
          solution, product, most]. Then assign a lead brain consistent with that
          stage (see awareness_stage_playbook.lead_brains in generate-aware-ads.md);
          when a stage recurs (count > 5), pick a DIFFERENT lead brain than the
          previous occurrence of that stage.

          Store the plan as an in-memory iteration table:
          | Iter | Stage    | Stage Slug | Lead Brain | File                          |
          |------|----------|-----------|------------|-------------------------------|
          | 01   | Unaware  | unaware   | Collier    | ad-01-aware-unaware.md        |
          | 02   | Problem  | problem   | Schwartz   | ad-02-aware-problem.md        |
          | 03   | Solution | solution  | Georgi     | ad-03-aware-solution.md       |
          | 04   | Product  | product   | Kennedy    | ad-04-aware-product.md        |
          | 05   | Most     | most      | Halbert    | ad-05-aware-most.md           |
          | ...  |          |           |            |                               |

          If count is not a multiple of 5, record a flag for the SUMMARY note.

      - action: log
        message: |
          BATCH-INPUT-GATE PASSED.
          Niche: {niche}
          Count: {count}
          Layers per iteration: {layers}
          Iteration plan built: {count} rows
          Stage coverage: {stage_coverage}  (e.g., "unaware×1, problem×1, ... " )
          {ladder_note if count==5 else multiple_note}

  # ══════════════════════════════════════════════════════
  # PHASE 1: BATCH EXECUTION LOOP
  # ══════════════════════════════════════════════════════
  - id: batch-loop
    name: "Execute N Solo-Aware Pipelines"
    agent: ad-writer-light-chief
    actions:
      - action: create_batch_folder
        instruction: |
          Before starting the loop, create the batch folder ONCE:
          output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/

          All iteration files and the SUMMARY will live inside this single folder.
          This folder path is passed to every iteration as output_override so
          that nested solo-aware runs write directly here instead of creating
          their own solo-aware-* folders.

      - action: loop
        iterations: "{count}"
        instruction: |
          For iteration K in 1..count:

          1. Read iteration plan row K → get stage + stage_slug + lead brain

          2. Invoke tasks/run-solo-aware-pipeline.md with:
             - source = aware (hardcoded)
             - awareness_stage = plan[K].stage_slug
             - layers = {layers}
             - pause = false (always YOLO in batch mode)
             - pre_assigned_brain = plan[K].lead_brain
             - output_override = output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/ad-{KK}-aware-{stage_slug}.md
             (KK is the zero-padded iteration index)

          When output_override is set, the nested solo pipeline MUST:
          - SKIP creation of its own solo-aware-* folder
          - Write its working file AND its final file to the overridden path
          - Skip the final rename step (the file is already at its final name)

          3. Capture the final scorecard (incl. Awareness Fit) from the solo pipeline result

          4. Append iteration summary to a running batch summary table

          5. Move to next iteration

          BATCH CROSS-AD DIVERSITY RULES (enforced between iterations):
          - Stages follow STAGE ROTATION (the primary diversity axis)
          - When a stage recurs (count > 5), the two ads MUST use different lead
            brains and different opening-hook wording
          - No two iterations share the same opening hook wording
          - Each iteration reads the iteration plan fresh but is otherwise
            INDEPENDENT of previous iterations (no shared working file)

      - action: log
        message: "BATCH LOOP COMPLETE. {count} solo-aware pipelines executed across the awareness ladder."

  # ══════════════════════════════════════════════════════
  # PHASE 2: BATCH SUMMARY
  # ══════════════════════════════════════════════════════
  - id: batch-summary
    name: "Build Batch Summary File"
    agent: ad-writer-light-chief
    actions:
      - action: write_summary
        file: "output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
        content: |
          # Solo Aware Batch Pipeline Summary

          - Niche: {niche}
          - Count: {count}
          - Source mode: aware (Schwartz awareness ladder)
          - Layers per iteration: {layers}
          - Timestamp: {YYYYMMDD-HHmm}
          - Batch folder: output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/
          - {ladder_note: "count=5 → full awareness ladder" OR "count not a multiple of 5 → stages {x,y} appear one extra time"}

          ## Awareness Ladder (grouped by stage, funnel order)

          | Stage | # | Lead Brain | File | Hook | Body | CTA | Awareness Fit | Composite |
          |-------|---|------------|------|------|------|-----|---------------|-----------|
          | Unaware  | 01 | Collier  | ad-01-aware-unaware.md  | 87 | 90 | 85 | 9 | 88 |
          | Problem  | 02 | Schwartz | ad-02-aware-problem.md  | 88 | 89 | 88 | 9 | 88 |
          | Solution | 03 | Georgi   | ad-03-aware-solution.md | 86 | 91 | 89 | 8 | 89 |
          | Product  | 04 | Kennedy  | ad-04-aware-product.md  | 85 | 88 | 92 | 9 | 88 |
          | Most     | 05 | Halbert  | ad-05-aware-most.md     | 89 | 87 | 93 | 9 | 90 |
          | ... |

          ## Aggregate Stats

          - Average hook score: {avg_hook}
          - Average body score: {avg_body}
          - Average CTA score: {avg_cta}
          - Average Awareness Fit: {avg_awareness_fit}/10
          - Average composite: {avg_composite}
          - Stages covered: {stage_coverage}
          - Lead brains used: {brain_list}

          ## Top 3 Ads by Composite Score

          1. {iter} ({stage}) — {score} — {file}
          2. {iter} ({stage}) — {score} — {file}
          3. {iter} ({stage}) — {score} — {file}

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO AWARE BATCH PIPELINE COMPLETE
          ════════════════════════════════════════════════

          DELIVERED: {count} ads at max vertical quality (awareness-ladder mode)

          BATCH FOLDER: output/{niche}/solo-aware-batch-{YYYYMMDD-HHmm}/

          FILES (inside the batch folder):
          - {count} × ad-NN-aware-{stage}.md
          - 1 × SUMMARY.md (ladder index)

          STAGE COVERAGE: {stage_coverage}
          {ladder_note}

          QUALITY MODE: Vertical (each ad = full standalone depth per layer)

          AGGREGATE SCORES:
          - Avg hook: {avg_hook}/100
          - Avg body: {avg_body}/100
          - Avg CTA: {avg_cta}/100
          - Avg Awareness Fit: {avg_awareness_fit}/10
          - Avg composite: {avg_composite}/100

          TOP 3: {top_3_list}

          NEXT STEPS:
          - Read SUMMARY.md — it's laid out as a funnel (cold → warm)
          - Wire each stage's ad to the matching funnel position / audience
          - Run *solo-aware {niche} {stage} to regenerate any single stage

      - action: log
        message: "SOLO AWARE BATCH COMPLETE. {count} max-quality ads delivered across the awareness ladder."
```
