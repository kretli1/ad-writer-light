# run-solo-transmute-batch-pipeline

Batch wrapper for the vertical solo-transmute pipeline. Runs `*solo-transmute` N times — each iteration against a reference DRAWN AT RANDOM (deck without replacement, see `data/reference-sampling-protocol.md`) — to produce N fully-revised transmuted ads at max quality.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES N independent solo-transmute runs. It does NOT implement layer logic.**

Every iteration (1..N) in this batch pipeline MUST execute `tasks/run-solo-transmute-pipeline.md` **IN FULL** exactly as if the user had typed `*solo-transmute {niche} {ref_index}` standalone — which means run-solo-transmute-pipeline's own DELEGATION PROTOCOL applies transitively to every iteration, and every layer within every iteration loads its full standalone task.

### Hard rules (non-negotiable)

1. **Each iteration is a full solo-transmute run.** No iteration gets a "lighter" version. Every iteration reads `tasks/run-solo-transmute-pipeline.md` in full and honors its delegation protocol completely.

2. **Transitive delegation.** Because run-solo-transmute-pipeline.md delegates each layer to its standalone task (tasks/revise-hook.md, tasks/revise-body.md, etc.), every layer of every iteration in this batch inherits the full standalone spec automatically. CAPS-marking, Format A/B, voiceover rules, quality gates — everything propagates.

3. **No cross-iteration compression.** Running N iterations does NOT give the orchestrator permission to shortcut any of them. Budget accordingly. If budget runs out mid-batch, stop cleanly at the end of the last fully-completed iteration and report the partial delivery — do not degrade later iterations to fit.

4. **Iteration isolation.** Each iteration writes its own file and produces its own scorecard trail. No iteration reuses context from another beyond the cross-batch diversity rules (brain rotation, opening-hook uniqueness, reference deck).

5. **Standalone wins every conflict.** If any embedded description in THIS pipeline or in run-solo-transmute-pipeline.md contradicts a rule from the underlying layer tasks (revise-hook.md, revise-body.md, etc.), the layer task WINS. No exceptions.

### Delegation chain

```
*solo-transmute-batch  →  run-solo-transmute-batch-pipeline.md (this file)
                      →  per iteration: run-solo-transmute-pipeline.md (loaded in full)
                                        →  per layer: tasks/revise-{layer}.md (loaded in full)
```

Every level loads the next level IN FULL. Zero summarization.

### Why this protocol exists

Solo-transmute-batch's value proposition is "N transmuted ads, each at standalone quality, mapped one-to-one against references drawn at random from the whole pool". If any link in the delegation chain is shortcut, the promise breaks. This protocol makes the chain enforceable end-to-end.

---

```yaml
task:
  id: run-solo-transmute-batch-pipeline
  name: "Solo Transmute Batch Pipeline (N × Vertical Single-Ad Max Quality)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-transmute-batch {niche} {count} [--layers=<list>]"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    Solo-transmute-batch is the max-quality way to produce multiple transmuted
    ads in one shot. Instead of typing `*solo-transmute {niche} {N}` multiple
    times manually, it runs N INDEPENDENT vertical solo-transmute pipelines —
    each ad gets the full depth of a standalone command at every layer, AND
    each iteration maps to a reference DRAWN AT RANDOM from the whole niche
    pool (shuffled deck, no repeats until every reference has been used —
    see data/reference-sampling-protocol.md).

    Cost: significantly higher than running a single solo-transmute. Budget:
    expect ~N × the cost of one *solo-transmute (which itself runs all 7 layers
    at standalone depth).

    Benefit: every ad in the batch is treated as if it were the only ad in the
    world. No compression. No rushing. Random, non-repeating coverage of the
    WHOLE reference pool by design (a batch of 10 over 20 refs can land on
    any of the 20, never just the first 10).

    Use when quality per ad matters more than throughput AND you want a batch
    of transmutes covering different reference structures.

  niche_handling: |
    - If {niche} is provided, proceed immediately.
    - If {niche} is NOT provided, list available niches and ASK.
    - {count} is REQUIRED. Typical range: 3-15. Soft-warn if count > 15.
    - Once niche + count confirmed, parse flags and go full YOLO.

  flag_parsing:
    count:
      required: true
      type: integer
      range: "1-30"
      warning_threshold: 15
      warning_message: |
        Solo-transmute-batch with {count} ads will consume significant budget.
        Each ad runs a full vertical pipeline (all 7 layers by default).
        Continuing in YOLO mode.

    layers:
      default: "hook,body,cta,upgrade,pictures,loops,triggers"
      description: "Same as solo-transmute — comma-separated subset in fullsend order. Default is all 7."

  dependencies:
    - tasks/run-solo-transmute-pipeline.md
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
      auto_create: true
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      auto_create: true

  outputs:
    batch_folder:
      path: "output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/"
      description: |
        Each *solo-transmute-batch run creates its own dedicated folder.
        ALL iteration files and the SUMMARY live inside this single folder.
        Created ONCE at the start of the batch; reused across every iteration.
    individual_files:
      pattern: "output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/ad-{NN}-tmt{NN}.md"
      description: |
        One file per iteration inside the batch folder. NN is zero-padded
        index (01, 02, ...). Each file is self-contained — a complete
        solo-transmute pipeline output (Format B + per-layer scorecards).
        The trailing "tmt{NN}" indicates which reference was used.
    batch_summary:
      file: "output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
      description: |
        Index file listing all N ads with their reference index, scorecards,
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
          - "ref_count >= 1"

      - action: warn_thresholds
        instruction: |
          - If count > 15: emit soft warning (continue in YOLO)
          - If count > ref_count: emit info note (continue). The deck is
            reshuffled after every ref_count iterations, so some references will
            be transmuted more than once (never back-to-back).

      - action: ensure_decode_fresh
        instruction: |
          Apply the DECODE FRESHNESS check from data/reference-sampling-protocol.md
          (Rule 5) to data/{niche}/pattern-analysis.yaml + synthesis-brief.md.
          If missing, legacy (no source_fingerprint) or stale (sha256 of
          input/{niche}/reference-ads.md changed), run tasks/decode-patterns.md
          ONCE before starting the batch loop. Never per iteration.

      - action: draw_reference_deck
        instruction: |
          Draw the reference deck with the SHELL command from
          data/reference-sampling-protocol.md (Rule 2). Use the printed
          ref_count and deck verbatim. If count > ref_count, draw additional
          decks per Rule 3 until there are {count} cards (no back-to-back repeat
          at deck boundaries). Never pick references "mentally" and never walk
          the pool in file order.

      - action: build_iteration_plan
        instruction: |
          Build an N-row iteration plan. Each row pre-assigns:
          - A reference index: iteration K uses deck[K] (the K-th card dealt from
            the shuffled deck drawn above — NOT file order)
          - A DIFFERENT lead brain per iteration: shuffle the brain bank with the
            shell shuffle command (protocol Rule 2) and deal in that order;
            if count > brain_bank_size, reshuffle and keep repeats spaced apart

          Source-tag is `tmt{NN}` where NN is the zero-padded reference index.

          Store the plan as an in-memory iteration table:
          | Iter | Ref Index | Lead Brain  | Source Tag |
          |------|-----------|-------------|------------|
          | 01   | 14        | Kern        | tmt14      |
          | 02   | 3         | Halbert     | tmt03      |
          | 03   | 9         | Collier     | tmt09      |
          (example values — real ones come from the shell draw)
          | ...

      - action: log
        message: |
          BATCH-INPUT-GATE PASSED.
          Niche: {niche}
          Count: {count}
          Ref count: {ref_count}
          Layers per iteration: {layers}
          Iteration plan built: {count} rows
          Lead brains assigned: {brain_list}
          REFERENCE DRAW: ref_count={ref_count} | deck={deck} | mode={selection_mode}

  # ══════════════════════════════════════════════════════
  # PHASE 1: BATCH EXECUTION LOOP
  # ══════════════════════════════════════════════════════
  - id: batch-loop
    name: "Execute N Solo-Transmute Pipelines"
    agent: ad-writer-light-chief
    actions:
      - action: create_batch_folder
        instruction: |
          Before starting the loop, create the batch folder ONCE:
          output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/

          All iteration files and the SUMMARY will live inside this single folder.
          This folder path is passed to every iteration as output_override so
          that nested solo-transmute runs write directly here instead of creating
          their own solo-transmute-* folders.

      - action: loop
        iterations: "{count}"
        instruction: |
          For iteration K in 1..count:

          1. Read iteration plan row K → get ref_index and lead brain assignment

          2. Invoke tasks/run-solo-transmute-pipeline.md with:
             - source = transmute (hardcoded)
             - ref_index = plan[K].ref_index (already drawn by the batch deck —
               the nested run must NOT re-draw; selection_mode = batch-deck)
             - layers = {layers}
             - pause = false (always YOLO in batch mode)
             - pre_assigned_brain = plan[K].lead_brain
             - output_override = output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/ad-{KK}-tmt{NN}.md
             (KK is the zero-padded iteration index, NN is the zero-padded ref_index)

          When output_override is set, the nested solo pipeline MUST:
          - SKIP creation of its own solo-transmute-* folder
          - Write its working file AND its final file to the overridden path
          - Skip the final rename step (the file is already at its final name)

          3. Capture the final scorecard from the solo pipeline result

          4. Append iteration summary to a running batch summary table

          5. Move to next iteration

          BATCH CROSS-AD DIVERSITY RULES (enforced between iterations):
          - No lead brain repeats within the batch (unless count > brain_bank_size)
          - No two iterations share the same opening hook wording
          - Track used mechanism angles and rotate across iterations
          - Each iteration reads the iteration plan fresh but is otherwise
            INDEPENDENT of previous iterations (no shared working file)

      - action: log
        message: "BATCH LOOP COMPLETE. {count} solo-transmute pipelines executed."

  # ══════════════════════════════════════════════════════
  # PHASE 2: BATCH SUMMARY
  # ══════════════════════════════════════════════════════
  - id: batch-summary
    name: "Build Batch Summary File"
    agent: ad-writer-light-chief
    actions:
      - action: write_summary
        file: "output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
        content: |
          # Solo Transmute Batch Pipeline Summary

          - Niche: {niche}
          - Count: {count}
          - Source mode: transmute
          - Ref count in pool: {ref_count}
          - Reference deck (drawn order): {deck}
          - Selection mode: {selection_mode}
          - Layers per iteration: {layers}
          - Timestamp: {YYYYMMDD-HHmm}
          - Batch folder: output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/

          ## Iteration Index

          | # | Ref | Brain | File | Hook | Body | CTA | Composite |
          |---|-----|-------|------|------|------|-----|-----------|
          | 01 | 14 | Kern | ad-01-tmt14.md | 87 | 91 | 89 | 89 |
          | 02 | 3 | Halbert | ad-02-tmt03.md | 85 | 88 | 92 | 88 |
          | ... |

          ## Aggregate Stats

          - Average hook score: {avg_hook}
          - Average body score: {avg_body}
          - Average CTA score: {avg_cta}
          - Average composite: {avg_composite}
          - Lead brains used: {brain_list}
          - Reference coverage: {distinct_refs_used}/{ref_count} (refs used: {ref_list})
          - Master hook types used: {type_list}
          - Sub-personas used: {persona_list}

          ## Top 3 Ads by Composite Score

          1. {iter} — {score} — {file}
          2. {iter} — {score} — {file}
          3. {iter} — {score} — {file}

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO TRANSMUTE BATCH PIPELINE COMPLETE
          ════════════════════════════════════════════════

          DELIVERED: {count} ads at max vertical quality (transmute mode)

          BATCH FOLDER: output/{niche}/solo-transmute-batch-{YYYYMMDD-HHmm}/

          FILES (inside the batch folder):
          - {count} × ad-NN-tmt{NN}.md
          - 1 × SUMMARY.md (index)

          QUALITY MODE: Vertical (each ad = full standalone depth per layer)
          REFERENCE COVERAGE: {refs_covered}/{ref_count} references transmuted

          AGGREGATE SCORES:
          - Avg hook: {avg_hook}/100
          - Avg body: {avg_body}/100
          - Avg CTA: {avg_cta}/100
          - Avg composite: {avg_composite}/100

          TOP 3: {top_3_list}

          NEXT STEPS:
          - Read SUMMARY.md to pick winners
          - Deploy top ads to your ad platform
          - Run *solo-generate-batch or *solo-sexy-batch for different generation modes

      - action: log
        message: "SOLO TRANSMUTE BATCH COMPLETE. {count} max-quality ads delivered."
```
