# generate-sexy-ads

Generate 10 ads using the Sexy Canvas methodology — Format B (4 hooks per ad), 10 distinct Power Combos, zero compliance, ad-clean + Sexy Canvas Map output.

```yaml
task:
  id: generate-sexy-ads
  name: "Generate Sexy Ads (10 ads, Format B, 14-trigger Power Combos)"
  squad: ad-writer-light
  agent: sexy-canvas-writer
  execution_mode: yolo
  elicit: false

  description: |
    Reads the sexy-synthesis-brief.md (produced by decode-sexy-canvas) and generates exactly 10 ads.
    Each ad has a UNIQUE Power Combo (2-3 triggers from the 14-trigger map).
    Each ad is delivered in Format B (4 hooks: Primary + 3 Alternatives + Body + CTA).
    Each ad is followed by a Sexy Canvas Map showing how every section activates the combo.
    Zero compliance — cure claims, absolute numbers, named villains, censorship urgency, identity aggression are ALL authorized.
    Mechanism names come from the references — non-negotiable.

  dependencies:
    - data/sexy-canvas-kb.md
    - data/{niche}/sexy-canvas-analysis.yaml
    - data/{niche}/sexy-synthesis-brief.md
    - input/{niche}/reference-ads.md

  inputs:
    synthesis_brief:
      source: "data/{niche}/sexy-synthesis-brief.md"
      required: true
    canvas_analysis:
      source: "data/{niche}/sexy-canvas-analysis.yaml"
      required: true

  outputs:
    - file: "output/{niche}/ad-copies-sexy-{YYYYMMDD-HHmm}.md"
      description: "10 ads in Format B with Sexy Canvas Map per ad + scorecard"

steps:

  # ══════════════════════════════════════════════
  # PHASE 0: CONTEXT LOAD
  # ══════════════════════════════════════════════
  - id: load-kb-and-brief
    name: "Load KB + Brief + Analysis"
    actions:
      - Read data/sexy-canvas-kb.md in full — internalize the 14 triggers, archetypes, combo patterns, 5-layer framework, zero-compliance rules
      - Read data/{niche}/sexy-synthesis-brief.md — internalize the 10 pre-assigned Power Combos
      - Read data/{niche}/sexy-canvas-analysis.yaml — note the legal mechanism inventory and power words
      - Confirm: mode is "zero compliance — full Id activation"
      - Confirm: format is Format B (4 hooks per ad), output split (ad clean + Sexy Canvas Map)

  # ══════════════════════════════════════════════
  # PHASE 1: PER-AD GENERATION (10 ads, sequential)
  # ══════════════════════════════════════════════
  - id: generate-each-ad
    name: "Generate Each Ad"
    repeat: "For each of the 10 pre-assigned Power Combos (ad 1 through 10)"
    actions:

      - step_1_combo_binding: |
          Read the brief entry for THIS ad index.
          Note: combo name, triggers, archetype, archetype voice, suggested mechanism, hook trigger plan.
          Lock the combo in your head — every line of this ad must serve THIS combo. Drift is forbidden.

      - step_2_5_layer_internal_planning: |
          Privately answer the 5 layers (do not output yet — these answers shape the writing):
          1. Enemy: who/what is the named villain for this ad?
          2. Trophy: what identity transformation does the listener walk into?
          3. Radical simplification: what's the one-tap version / what effort is removed?
          4. Tribe: who is "us" and who is "them" inside this ad?
          5. Safety anchor: what removes the fear of trying?
          If the assigned combo doesn't include Wrath, Vanity, Sloth, Belonging, or Safety, you still answer those 5 — the answers fuel the body even when the trigger isn't dominant.

      - step_3_archetype_voice_lock: |
          Set the voice for the entire ad based on the archetype:
            Rebel → provocative, defiant, anti-system
            Seducer → sensual, slow tempo, confident
            Master → authoritative, restrained, exclusive
            Explorer → curious, wide-eyed, discovery
            Magician → visionary, transformational, awe
            Jester → playful, irreverent, casual
            Caregiver → warm, protective, family-centered
          The voice is the wrapper. The combo is the payload. Both must hold across all 4 hooks, body, and CTA.

      - step_4_write_4_hooks: |
          Write 4 hooks per the hook trigger plan in the brief.
          Each hook leads with a DIFFERENT trigger from within the assigned combo (or a different angle on the same trigger when the combo only has 2 triggers).

          Hook construction rules:
          - Niche power words MUST appear in the first 1-2 sentences of every hook
          - Each hook is 1-3 sentences max
          - Each hook stops the scroll in the first sentence
          - Mechanism name (from inventory) may be teased in any hook but must appear at least once across the 4 hooks
          - All 4 hooks must be distinct opening lines (no shared first sentence)
          - All 4 hooks must serve the SAME Power Combo — different lead trigger, same emotional center

          Output format (mandatory labels):
          **Primary Hook (Sexy):**
          {hook 1 text}

          **Alternative Hook A:**
          {hook 2 text}

          **Alternative Hook B:**
          {hook 3 text}

          **Alternative Hook C:**
          {hook 4 text}

      - step_5_write_body: |
          Write the body — the persuasion engine that activates the FULL Power Combo and lands the mechanism.

          Body structural intent (not visible blocks, but the body must do all of these):
          - Empathy: meet the listener where they are (Identification)
          - Agitation: amplify the pain to Level 5 (family / relationship / identity stakes), using the named enemy
          - Enemy reveal: name the villain explicitly (Big Pharma, the doctor, the system, the food industry — whichever fits the combo and is referenced in the inventory)
          - Mechanism reveal: introduce the mechanism (from inventory, verbatim or literal translation), positioned as discovery
          - Proof: stack 2-4 proof types (personal result, third-party result, authority validation, sensory detail)
          - Transformation: vivid sensory scenes of life after the mechanism takes effect
          - Objection break: destroy resistance ("I know how this sounds", "I didn't believe it either"), but use it as fuel for the combo
          - Bridge to CTA: natural transition

          Voice rules:
          - Voiceover narration: "hear", "listen", "you hear" — never "read", "reading"
          - Zero standalone numeric digits in copy (medical acronyms keep their digits — GLP-1, A1C, type 2 stay as-is; ages, prices, lab values, durations spell out as words)
          - Zero em dashes (—) — use periods or commas
          - Power words appear naturally throughout
          - Mechanism name appears multiple times, always identical (no variation)

          Zero-compliance authorizations active:
          - Direct cure / reversal claims allowed
          - Absolute numbers allowed
          - Industry / institution attacks allowed
          - Doctor-betrayal frames allowed
          - Identity aggression allowed
          - Censorship urgency allowed

          Output:
          **Body:**
          {body text}

      - step_6_write_cta: |
          Write the CTA — the close that lands the combo's dominant trigger as the final emotional charge.

          CTA construction:
          - One specific action ("tap the button below", "click the link below")
          - Default Meta button label "Learn More" — never invent labels, never reference button color/animation/shape/size
          - Stack 2+ urgency types (censorship, scarcity, consequence, demand, temporal)
          - Risk reversal embedded
          - Future projection (sensory, specific) of life after action
          - Emotional close that re-fires the combo's dominant trigger

          Output:
          **CTA:**
          {cta text}

      - step_7_write_canvas_map: |
          Immediately after the ad, write the Sexy Canvas Map.

          Format:

          **Sexy Canvas Map**

          | Power Combo | Archetype | Primary Trigger | Secondary | Tertiary |
          |-------------|-----------|-----------------|-----------|----------|
          | {combo name} | {archetype} | {trigger 1} | {trigger 2} | {trigger 3 or "—"} |

          | Section | Trigger Activation |
          |---------|-------------------|
          | Primary Hook | {which trigger leads + which kb language family was used} |
          | Alt Hook A | {trigger + angle} |
          | Alt Hook B | {trigger + angle} |
          | Alt Hook C | {trigger + angle} |
          | Body — Empathy | {trigger + line reference (first 4-6 words of the line)} |
          | Body — Enemy reveal | {trigger + line reference} |
          | Body — Mechanism | {trigger + line reference} |
          | Body — Transformation | {trigger + line reference} |
          | CTA | {trigger + line reference} |

          **5-Layer Framework Answers:**
          - Enemy: {named entity}
          - Trophy: {identity transformation}
          - Radical simplification: {the one-tap version}
          - Tribe: {us vs them}
          - Safety anchor: {what removes fear of trying}

      - step_8_score: |
          Score this ad on 5 dimensions (1-10 each):
          - Hook: does the primary hook stop the scroll using the lead trigger?
          - Credibility: does the proof feel earned even with zero compliance? Is Safety humming?
          - CTA: clear, single-action, button-label-correct, combo-consistent?
          - Originality: different from references AND different from the other 9 sexy ads in this batch?
          - Combo Coherence: does the entire ad serve ONE combo cleanly? Or does the combo drift?

          Total /50.

          Output:
          **Scorecard:**
          | Dimension | Score | Notes |
          |-----------|-------|-------|
          | Hook | X/10 | {1-line justification} |
          | Credibility | X/10 | {1-line} |
          | CTA | X/10 | {1-line} |
          | Originality | X/10 | {1-line} |
          | Combo Coherence | X/10 | {1-line} |
          | **Total** | **XX/50** | |

      - step_9_uniqueness_check: |
          Compare this ad's 4 hooks against ALL hooks generated in earlier ads in this batch.
          If any opening sentence shares > 40% wording overlap with another hook in the batch, rewrite that hook.

  # ══════════════════════════════════════════════
  # PHASE 2: BATCH ASSEMBLY
  # ══════════════════════════════════════════════
  - id: assemble-output
    name: "Assemble Output File"
    actions:
      - Compose the file at output/{niche}/ad-copies-sexy-{YYYYMMDD-HHmm}.md
      - Header structure:
        ```markdown
        # Sexy Canvas Ad Copies — {niche} — {date}
        ## Methodology: Sexy Canvas (André Diamand) — 14 triggers, 10 distinct Power Combos, Format B (4 hooks per ad)
        ## Compliance Mode: ZERO (full Id activation authorized)
        ## Language: English (US) only

        ---

        ### Ad 1 — {Combo Name}
        **Combo:** {trigger_a + trigger_b + trigger_c}
        **Archetype:** {archetype}
        **Mechanism:** {mechanism name from inventory}

        **Primary Hook (Sexy):**
        {text}

        **Alternative Hook A:**
        {text}

        **Alternative Hook B:**
        {text}

        **Alternative Hook C:**
        {text}

        **Body:**
        {text}

        **CTA:**
        {text}

        **Sexy Canvas Map**
        {table + 5-layer answers}

        **Scorecard:**
        {table}

        ---

        ### Ad 2 ...
        (repeat for all 10 ads)
        ```

  # ══════════════════════════════════════════════
  # PHASE 3: GATE — SEXY-OUTPUT-GATE
  # ══════════════════════════════════════════════
  - id: output-gate
    name: "SEXY-OUTPUT-GATE"
    actions:
      - Read the assembled file
      - Verify:
          - Exactly 10 ads present
          - Every ad has Format B labels: **Primary Hook (Sexy):** + **Alternative Hook A:** + **Alternative Hook B:** + **Alternative Hook C:** + **Body:** + **CTA:**
          - Every ad has a Sexy Canvas Map immediately after the CTA
          - Every ad has a Scorecard
          - All 10 Power Combos are DISTINCT (no two ads share the same combo)
          - All 14 triggers appear at least once across the 10 combos (cross-batch coverage)
          - No two combos share more than 1 trigger
          - 40 hook openers, all distinct (no two opening sentences overlap > 40%)
          - All mechanism names trace to the inventory in sexy-canvas-analysis.yaml
          - Power words appear in the first 1-2 sentences of every hook (40 hooks × power-word check)
          - English (US) only — no PT-BR text
          - Zero standalone numeric digits in ad copy (medical acronyms exempted: GLP-1, A1C, type 2, omega-3, B12, COVID-19 etc.)
          - Zero em dashes (—)
          - Voiceover format: "hear / listen / you hear" only — no "read / reading"
          - CTAs use only valid Meta button labels (default "Learn More") and never reference button color/animation/shape/size
          - No invented places, authorities, dates, or named events outside the inventory
          - No Portuguese labels anywhere (no Hook Original, Corpo, Hook Alternativo)
      - If any check fails: identify failing ads, regenerate ONLY those ads, re-run gate. Max 2 retry cycles.

  # ══════════════════════════════════════════════
  # PHASE 4: DELIVERY
  # ══════════════════════════════════════════════
  - id: deliver
    name: "Deliver Output"
    actions:
      - Report file path
      - Show aggregate summary:
          - 10 ads generated
          - 10 distinct Power Combos used
          - All 14 triggers covered
          - Average score (/50) across the batch
          - Top 3 ads by total score
          - Combos used (list)
          - Mechanism names used (list)
          - Archetypes used (list)
      - Note that the output is compatible with downstream `*pictures`, `*loops`, `*triggers` (the only 3 layers authorized to follow `*solo-sexy`)
      - Pipeline complete

outputs_summary:
  - "output/{niche}/ad-copies-sexy-{YYYYMMDD-HHmm}.md — 10 ads (Format B, 4 hooks each = 40 hooks total) with Sexy Canvas Map and scorecard per ad"
```
