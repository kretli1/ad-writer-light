# run-solo-sexy-batch-pipeline

Batch wrapper for the vertical solo-sexy pipeline. Runs `*solo-sexy` N times — each iteration with a UNIQUE Power Combo — to produce N fully-revised sexy ads at max quality with all 7 layers applied (gated by SEXY PRESERVATION RULES).

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES N independent solo-sexy runs. It does NOT implement layer logic and it does NOT generate combos in bulk.**

Every iteration (1..N) in this batch pipeline MUST execute `tasks/run-solo-sexy-pipeline.md` **IN FULL** exactly as if the user had typed `*solo-sexy {niche}` standalone — which means run-solo-sexy-pipeline's own DELEGATION PROTOCOL applies transitively to every iteration, and every layer within every iteration loads its full standalone task.

### Hard rules (non-negotiable)

1. **Each iteration is a full solo-sexy run.** No iteration gets a "lighter" version. Every iteration reads `tasks/run-solo-sexy-pipeline.md` in full and honors its delegation protocol completely, including SEXY PRESERVATION RULES on every layer.

2. **Transitive delegation.** Because run-solo-sexy-pipeline.md delegates each layer to its standalone task (tasks/revise-hook.md, tasks/revise-body.md, tasks/revise-cta.md, tasks/upgrade-ads.md, tasks/multiply-pictures.md, tasks/inject-loops.md, tasks/revise-triggers.md), every layer of every iteration in this batch inherits the full standalone spec automatically. CAPS-marking, voiceover rules, quality gates — everything propagates.

3. **No cross-iteration compression.** Running N iterations does NOT give the orchestrator permission to shortcut any of them. Budget accordingly. If budget runs out mid-batch, stop cleanly at the end of the last fully-completed iteration and report the partial delivery — do not degrade later iterations to fit.

4. **Iteration isolation.** Each iteration writes its own working file and produces its own scorecard trail. No iteration reuses ad-copy context from another beyond the cross-batch coordination rules (combo uniqueness, opening hook uniqueness, mechanism rotation, archetype rotation).

5. **Standalone wins every conflict.** If any embedded description in THIS pipeline or in run-solo-sexy-pipeline.md contradicts a rule from the underlying layer tasks, the layer task WINS. No exceptions.

6. **Decode runs ONCE (and only when stale).** The Sexy Canvas decode (tasks/decode-sexy-canvas.md) is invoked at most ONCE in Phase 0 — when the artifacts are missing or their fingerprint no longer matches `input/{niche}/reference-ads.md` (see `data/reference-sampling-protocol.md` Rule 5). All N iterations reuse those artifacts.

7. **Combos are assigned ONE AT A TIME from a pre-built iteration plan.** Phase 0 builds an iteration plan with N rows, each row carrying one unique Power Combo (drawn first from the niche-winning combos in the brief, then from absent_combos, then synthesized novel combos if N exceeds the brief's combo pool — order SHUFFLED inside each tier) plus one anchor reference dealt from a shuffled deck of the whole pool. Each iteration reads its own row when it runs — no iteration sees more than its own combo.

8. **All 7 layers apply per iteration (with SEXY PRESERVATION RULES).** Unlike a "raw sexy batch" that would skip hook/body/cta/upgrade, this squad's solo-sexy ALWAYS runs all 7 layers, gated by per-layer SEXY PRESERVATION RULES that protect the Power Combo, archetype voice, Sexy Canvas Map, 5-Layer Framework Answers, mechanism name, and ZERO-COMPLIANCE authorizations. Combo Coherence /10 is re-evaluated after every layer — drops below 7/10 trigger a retry (max 2 per layer).

### Delegation chain

```
*solo-sexy-batch  →  run-solo-sexy-batch-pipeline.md (this file)
                  →  per iteration: run-solo-sexy-pipeline.md (loaded in full)
                                    →  per layer: tasks/{revise-hook, revise-body, revise-cta,
                                                       upgrade-ads, multiply-pictures, inject-loops,
                                                       revise-triggers}.md (loaded in full)
                                    →  acquire phase: tasks/generate-sexy-ads.md (loaded in full,
                                                       executed for 1 ad with pre_assigned_combo)
```

Every level loads the next level IN FULL. Zero summarization.

### Why this protocol exists

Solo-sexy-batch's value proposition is "N sexy ads, each at standalone quality, each with a distinct Power Combo, each walked through the full 7-layer vertical". If any link in the delegation chain is shortcut, the promise breaks. This protocol makes the chain enforceable end-to-end.

---

```yaml
task:
  id: run-solo-sexy-batch-pipeline
  name: "Solo Sexy Batch Pipeline (N × Vertical Single-Ad Max Quality, Sexy Canvas, 7 Layers)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-sexy-batch {niche} {count} [--layers=<list>]"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    Solo-sexy-batch is the max-quality way to produce multiple sexy ads in one
    shot. Instead of typing `*solo-sexy {niche}` N times manually, it runs N
    INDEPENDENT vertical solo-sexy pipelines — each ad gets the full depth of a
    standalone command at every layer, AND each ad is a unique Power Combo so
    the batch covers diverse emotional territory.

    Cost: significantly higher than a single solo-sexy. Budget: expect ~N × the
    cost of one *solo-sexy (which itself runs acquire + all 7 layers with
    SEXY PRESERVATION RULES + Combo Coherence re-eval).

    Benefit: every sexy ad in the batch is treated as if it were the only ad in
    the world. No compression. No rushing. Full layer depth + full Power Combo
    coherence per ad.

    Use when sexy quality per ad matters more than throughput.

    SEXY-SPECIFIC RULES:
    - Format B from birth (4 hooks per ad)
    - Default layers: ALL 7 (hook, body, cta, upgrade, pictures, loops, triggers)
      — same as solo-sexy single. SEXY PRESERVATION RULES apply on every layer.
    - Each iteration uses 1 unique Power Combo
    - All 14 Sexy Canvas triggers should be covered across N iterations (when N >= 7)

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
      warning_threshold_soft: 15
      warning_threshold_hard: 20
      warnings:
        soft: |
          Solo-sexy-batch with {count} ads will consume significant budget.
          Each ad runs a full vertical pipeline (acquire + 7 layers with sexy
          preservation + Combo Coherence re-eval). Continuing in YOLO mode.
        hard: |
          Count above 20 means combo space starts to saturate — combos beyond #14
          may share more than 1 trigger with earlier combos (the niche has 14
          triggers total, so combo diversity tightens past N=14). Continuing in
          YOLO mode but flagging for awareness.

    layers:
      default: "hook,body,cta,upgrade,pictures,loops,triggers"
      description: |
        Same as solo-sexy — comma-separated subset of the 7 layers in fullsend
        order. Default is all 7. Every layer running on sexy output is gated by
        SEXY PRESERVATION RULES (see tasks/run-solo-sexy-pipeline.md for the
        per-layer enforcement).

  dependencies:
    - tasks/run-solo-sexy-pipeline.md
    - data/reference-sampling-protocol.md
    - tasks/decode-sexy-canvas.md
    - tasks/generate-sexy-ads.md
    - tasks/revise-hook.md
    - tasks/revise-body.md
    - tasks/revise-cta.md
    - tasks/upgrade-ads.md
    - tasks/multiply-pictures.md
    - tasks/inject-loops.md
    - tasks/revise-triggers.md
    - data/sexy-canvas-kb.md
    - agents/sexy-canvas-writer.md
    - agents/ad-psychologist.md
    - checklists/ad-quality-gate.md

  inputs:
    reference_ads:
      file: "input/{niche}/reference-ads.md"
      required: true
    sexy_canvas_analysis:
      file: "data/{niche}/sexy-canvas-analysis.yaml"
      auto_create: true
    sexy_synthesis_brief:
      file: "data/{niche}/sexy-synthesis-brief.md"
      auto_create: true

  outputs:
    batch_folder:
      path: "output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/"
      description: |
        Each *solo-sexy-batch run creates its own dedicated folder. ALL iteration
        files and the SUMMARY index live inside this single folder. Created ONCE
        at the start of the batch; reused across every iteration.
    individual_files:
      pattern: "output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/ad-{NN}-sexy.md"
      description: |
        One file per iteration inside the batch folder. NN is zero-padded index
        (01, 02, ...). Each file is self-contained — a complete solo-sexy
        pipeline output (Format B with 4 hooks + body + CTA + Sexy Canvas Map +
        per-layer scorecards + Combo Coherence trail).
    batch_summary:
      file: "output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
      description: |
        Index file listing all N ads with their assigned combos, archetypes,
        mechanisms, and per-layer scorecards. Lives at the root of the batch
        folder alongside the iteration files.

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION + DECODE + ITERATION PLAN
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Batch Input Validation"
    agent: ad-writer-light-chief
    gate: SOLO-SEXY-BATCH-INPUT-GATE
    actions:
      - action: parse_flags
        instruction: |
          Parse command line:
          - {count} is required positional arg (after niche)
          - --layers (default: hook,body,cta,upgrade,pictures,loops,triggers — ALL 7)

      - action: validate
        checks:
          - "count is integer in range 1-30"
          - "input/{niche}/reference-ads.md exists with 10+ ads, 50+ words each"

      - action: warn_thresholds
        instruction: |
          - If count > 15: emit soft warning (continue in YOLO)
          - If count > 20: emit hard warning (continue in YOLO with awareness flag)

  - id: ensure-sexy-decode
    name: "Ensure Sexy Decode Artifacts Exist (decode runs ONCE)"
    agent: sexy-canvas-writer
    actions:
      - action: check_decode_artifacts
        instruction: |
          Apply the DECODE FRESHNESS check from data/reference-sampling-protocol.md
          (Rule 5) to data/{niche}/sexy-canvas-analysis.yaml + sexy-synthesis-brief.md.
          If either is missing, legacy (no source_fingerprint) or stale (sha256
          of input/{niche}/reference-ads.md changed), run
          tasks/decode-sexy-canvas.md ONCE here. All N iterations will reuse
          these artifacts — decode is NOT run per iteration.

      - action: load_decode_artifacts
        instruction: |
          Load data/{niche}/sexy-canvas-analysis.yaml into memory:
          - mechanism_inventory (legal vocabulary pool)
          - power_words (niche-specific vocabulary)
          - niche_combo_ranking.winning_combos (pre-ranked, frequency-ordered)
          - niche_combo_ranking.absent_combos (opportunity space)

          Load data/{niche}/sexy-synthesis-brief.md for archetype suggestions and
          mechanism playbook.

  - id: build-iteration-plan
    name: "Build N-Row Iteration Plan (1 unique Power Combo per row)"
    agent: ad-writer-light-chief
    actions:
      - action: build_combo_pool
        instruction: |
          Build a combo pool of size N drawn in this priority:

          POOL CONSTRUCTION ORDER:
          1. Take the top niche-winning combos from sexy-canvas-analysis.yaml
             (already ranked by frequency in the references). These represent
             proven emotional territory in this niche.
          2. After winning combos exhausted: take combos from absent_combos
             (the opportunity space — combos absent from references but
             consistent with the niche). These are the "open territory" combos.
          SHUFFLE INSIDE EACH TIER: before consuming a tier, shuffle its combos
          with the shell shuffle command (data/reference-sampling-protocol.md
          Rule 2). The tier priority stays (winning → absent → synthesized),
          but WHICH winning combos a batch smaller than the tier gets, and in
          which order, is random — so repeated batches do not always open with
          the same top-ranked combos.

          3. After absent_combos exhausted (rare, only triggers when N is large):
             synthesize novel combos by pairing triggers that haven't been used
             yet across the batch, prioritizing triggers that are still missing
             from cross-batch coverage.

          DIVERSITY CONSTRAINTS (enforced during pool construction):
          - No two combos in the pool share more than 1 trigger
          - If at all possible, all 14 triggers appear at least once across
            the pool (achievable when N >= 7; for N < 7 just maximize
            distinct triggers)
          - Combo names: prefer the 14 archetype names from sexy-canvas-kb.md
            (Rebel, Seducer, Master, Explorer, Magician, Jester, Caregiver,
            Demolisher, Sloth Stack, Glutton's Gift, Insider, Avenger, Hunter,
            Tribe). Invent and document only when N exceeds 14 or when none
            of the 14 fit.

      - action: draw_reference_deck
        instruction: |
          Draw the reference deck with the SHELL command from
          data/reference-sampling-protocol.md (Rule 2). Deal 1 card per
          iteration as its anchor reference (new decks per Rule 3 if
          count > ref_count). Never walk the pool in file order.

      - action: build_iteration_plan_table
        instruction: |
          Build the iteration plan table. Each row carries everything an iteration
          needs to run independently.

          | Iter | Anchor Ref | Combo Name | Triggers | Archetype | Voice Profile | Suggested Mechanism | Hook Trigger Plan (4 hooks) | Strategic Note |
          |------|------------|-----------|----------|-----------|---------------|--------------------|-----------------------------|----------------|
          | 01   | 12         | The Rebel | [wrath, freedom] | Rebel | provocative, defiant, anti-system | {mech name from inventory} | primary=wrath, alt_a=freedom, alt_b=wrath, alt_c=freedom | "..." |
          | 02   | ...
          | ...
          | NN   | ...

          The "Hook Trigger Plan" column is critical — it tells the iteration
          which trigger from the combo leads each of the 4 hooks. When the combo
          has 2 triggers, slots alternate (primary=A, alt_a=B, alt_b=A, alt_c=B).
          When the combo has 3 triggers, primary=A, alt_a=B, alt_b=C, alt_c=A.

          Mechanism rotation: across the N iterations, rotate mechanism names from
          the inventory so no single mechanism dominates the batch (unless the
          inventory has only 1 mechanism, in which case repeat it but vary the
          framing across combos).

      - action: validate_plan
        checks:
          - "Plan has exactly N rows"
          - "All N combos are distinct (no duplicate combo_name + triggers pair)"
          - "No two combos share more than 1 trigger"
          - "All combo.suggested_mechanism values are in mechanism_inventory"
          - "When N >= 7: all 14 Sexy Canvas triggers appear at least once in the pool"
          - "When N < 7: the pool maximizes distinct triggers (>= N distinct triggers)"

      - action: log
        message: |
          ITERATION PLAN BUILT.
          Niche: {niche}
          Count: {count}
          Layers per iteration: {layers}
          Combos assigned: {combo_count_distinct} distinct
          Triggers covered across batch: {trigger_count}/14
          Mechanisms used (rotated): {mechanism_list}
          Archetypes used: {archetype_list}
          REFERENCE DRAW: ref_count={ref_count} | deck={deck} | mode={selection_mode}

  # ══════════════════════════════════════════════════════
  # PHASE 1: BATCH EXECUTION LOOP
  # ══════════════════════════════════════════════════════
  - id: batch-loop
    name: "Execute N Solo-Sexy Pipelines"
    agent: ad-writer-light-chief
    actions:
      - action: create_batch_folder
        instruction: |
          Before starting the loop, create the batch folder ONCE:
          output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/

          All iteration files and the SUMMARY will live inside this single folder.
          This folder path is passed to every iteration as output_override so
          that nested solo-sexy runs write directly here instead of creating
          their own solo-sexy-* folders.

      - action: loop
        iterations: "{count}"
        instruction: |
          For iteration K in 1..count:

          1. Read iteration plan row K → get pre_assigned_combo (combo_name,
             triggers, archetype, archetype_voice, suggested_mechanism,
             hook_trigger_assignment, strategic_note)

          2. Invoke tasks/run-solo-sexy-pipeline.md with:
             - pre_assigned_combo = plan[K]
             - pre_assigned_ref = plan[K].anchor_ref (the nested run must NOT re-draw)
             - layers = {layers}  (default: all 7)
             - pause = false (always YOLO in batch mode)
             - output_override = output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/ad-{KK}-sexy.md
             (KK is the zero-padded iteration index)

          When pre_assigned_combo and output_override are set, the nested solo-sexy
          pipeline MUST:
          - Use the injected combo directly (skip the brief lookup in select_combo)
          - SKIP creation of its own solo-sexy-* folder
          - Write its working file AND its final file to the overridden path
          - Skip the final rename step (the file is already at its final name)

          3. Capture the per-layer scorecards from the solo-sexy result
             (sexy /50 at acquire, then hook /100, body /100, cta /100, upgrade
             /40, pictures /40, loops /40, triggers /100, plus per-layer Combo
             Coherence /10 trail)

          4. Append iteration summary to a running batch summary table

          5. Move to next iteration

          BATCH CROSS-AD DIVERSITY RULES (enforced between iterations):
          - No two iterations share the same Power Combo (already guaranteed by
            the iteration plan, but verify post-write)
          - No two iterations share the same opening hook wording across all
            4 hooks of all N ads (40+ unique opening lines for N=10)
          - Mechanism rotation tracked across iterations
          - Archetype rotation tracked across iterations
          - Each iteration is INDEPENDENT (no shared working file)

      - action: log
        message: "BATCH LOOP COMPLETE. {count} solo-sexy pipelines executed."

  # ══════════════════════════════════════════════════════
  # PHASE 2: BATCH SUMMARY
  # ══════════════════════════════════════════════════════
  - id: batch-summary
    name: "Build Batch Summary File"
    agent: ad-writer-light-chief
    actions:
      - action: write_summary
        file: "output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/SUMMARY.md"
        content: |
          # Solo Sexy Batch Pipeline Summary

          - Niche: {niche}
          - Count: {count}
          - Layers per iteration: {layers}
          - Timestamp: {YYYYMMDD-HHmm}
          - Batch folder: output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/
          - Compliance mode: ZERO (full Id activation authorized)
          - Ref count in pool: {ref_count}
          - Reference deck (drawn order): {deck}
          - Selection mode: {selection_mode}

          ## Iteration Index

          | # | Ref | Combo | Triggers | Archetype | Mechanism | File | Sexy /50 | Hook /100 | Body /100 | CTA /100 | Upgrade /40 | Pictures /40 | Loops /40 | Triggers /100 | Final CC /10 |
          |---|-----|-------|----------|-----------|-----------|------|----------|-----------|-----------|----------|-------------|--------------|-----------|---------------|--------------|
          | 01 | 12 | The Rebel | wrath + freedom | Rebel | {mech} | ad-01-sexy.md | 47 | 89 | 91 | 87 | 34 | 36 | 38 | 92 | 9 |
          | 02 | 5 | The Seducer | lust + vanity | Seducer | {mech} | ad-02-sexy.md | 45 | 86 | 90 | 88 | 36 | 38 | 36 | 89 | 8 |
          | ... |

          ## Aggregate Stats

          - Average sexy score (acquire): {avg_sexy}/50
          - Average hook score: {avg_hook}/100
          - Average body score: {avg_body}/100
          - Average CTA score: {avg_cta}/100
          - Average upgrade score: {avg_upgrade}/40
          - Average pictures score: {avg_pictures}/40
          - Average loops score: {avg_loops}/40
          - Average triggers score: {avg_triggers}/100
          - Average final Combo Coherence: {avg_cc}/10
          - Combos used: {combo_list}
          - Triggers covered across batch: {trigger_count}/14
          - Mechanisms used: {mechanism_list}
          - Archetypes used: {archetype_list}
          - Reference coverage: {distinct_refs_used}/{ref_count}

          ## Cross-Batch Diversity Verification

          - All N combos distinct: {check}
          - No combo shared > 1 trigger with another: {check}
          - All 14 triggers covered (when N >= 7): {check}
          - All 4 hooks across all N ads have distinct opening sentences: {check}
          - Mechanism rotation across batch: {check}
          - All iterations final CC >= 7/10: {check}

          ## Top 3 Ads by Composite Score (avg of hook/body/cta + CC weight)

          1. {iter} — composite {score} — CC {cc}/10 — {combo} — {file}
          2. {iter} — composite {score} — CC {cc}/10 — {combo} — {file}
          3. {iter} — composite {score} — CC {cc}/10 — {combo} — {file}

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO SEXY BATCH PIPELINE COMPLETE
          ════════════════════════════════════════════════

          DELIVERED: {count} sexy ads at max vertical quality (7 layers + sexy preservation)

          BATCH FOLDER: output/{niche}/solo-sexy-batch-{YYYYMMDD-HHmm}/

          FILES (inside the batch folder):
          - {count} × ad-NN-sexy.md
          - 1 × SUMMARY.md (index)

          QUALITY MODE: Vertical (each ad = full standalone depth per layer)
          COMPLIANCE: ZERO (full Id activation authorized)
          FORMAT: Format B (4 hooks per ad) + Sexy Canvas Map per ad
          LAYERS APPLIED: hook, body, cta, upgrade, pictures, loops, triggers (ALL 7 with sexy preservation)

          AGGREGATE SCORES:
          - Avg sexy (acquire): {avg_sexy}/50
          - Avg hook: {avg_hook}/100
          - Avg body: {avg_body}/100
          - Avg CTA: {avg_cta}/100
          - Avg final Combo Coherence: {avg_cc}/10

          COMBO COVERAGE:
          - {count_distinct_combos} distinct combos
          - {trigger_count}/14 Sexy Canvas triggers fired across batch
          - Archetypes: {archetype_list}

          TOP 3: {top_3_list}

          NEXT STEPS:
          - Read SUMMARY.md to pick winners
          - Deploy top ads to your ad platform
          - Run *solo-generate-batch or *solo-transmute-batch for non-sexy modes

      - action: log
        message: "SOLO SEXY BATCH COMPLETE. {count} max-quality sexy ads delivered."
```
