# decode-sexy-canvas

14-trigger Sexy Canvas analysis of reference ads + niche Power Combo synthesis.

```yaml
task:
  id: decode-sexy-canvas
  name: "Decode Sexy Canvas (Phase 1+2 — 14 triggers + Combo synthesis)"
  squad: ad-writer-light
  agent: sexy-canvas-writer
  execution_mode: yolo
  elicit: false

  description: |
    Analyzes ALL reference ads in the pool (every `## Ad` in the file, no cap)
    through the Sexy Canvas lens, in a shuffled order with equal weight per ad
    (see data/reference-sampling-protocol.md, Rules 5-6):
    Phase 1 — for each reference ad, map which of the 14 triggers (7 Capital Sins + 7 Inner Child Sensations) are activated, with intensity 1-5 per trigger.
    Phase 2 — synthesize cross-ad patterns into a niche Power Combo ranking + a reference-mechanism inventory + a generation brief tailored for the *solo-sexy command.

    LANGUAGE RULE (English-only output):
    Reference ads may be PT-BR, EN-US, or mixed. The decoder reads them in original language but writes ALL outputs in English (US) only. PT-BR mechanism names are translated literally (never creatively).

    ZERO COMPLIANCE NOTE:
    This decode is the input for *solo-sexy, which runs without compliance hedges. Trigger intensity scoring rewards ads that activate their triggers AGGRESSIVELY (cure claims, named villains, absolute numbers). Soft / hedged trigger activation scores 1-2; raw / aggressive activation scores 4-5.

  dependencies:
    - data/reference-sampling-protocol.md
    - data/sexy-canvas-kb.md
    - data/awareness-levels.yaml
    - data/emotional-triggers.yaml

  inputs:
    reference_ads:
      source: "input/{niche}/reference-ads.md"
      required: true

  outputs:
    - file: "data/{niche}/sexy-canvas-analysis.yaml"
      description: "14-trigger map per reference ad + cross-ad Power Combo ranking + mechanism inventory"
    - file: "data/{niche}/sexy-synthesis-brief.md"
      description: "Generation brief — 10 distinct Power Combos pre-assigned, mechanism playbook, archetype suggestions per combo"

steps:

  # ══════════════════════════════════════════════
  # PHASE 0: LOAD KNOWLEDGE BASE
  # ══════════════════════════════════════════════
  - id: load-kb
    name: "Load Sexy Canvas Knowledge Base"
    actions:
      - Read data/sexy-canvas-kb.md in full
      - Internalize the 14 triggers, 7 archetypes, 14 proven Power Combo archetypes, 5-layer campaign framework, and zero-compliance rules
      - Confirm operational mode is "zero compliance — full Id activation"

  - id: parse-references
    name: "Parse Reference Ads"
    actions:
      - Read input/{niche}/reference-ads.md
      - Split into individual ads (## Ad NN markers or --- separators)
      - Number each ad by its position in the file (Ref 1 through Ref N — ALL ads, no cap)
      - Draw a shuffled analysis order with the deck-draw SHELL command from
        data/reference-sampling-protocol.md (Rule 2) and map the ads in THAT
        order (removes positional bias toward the first ads in the file)
      - Compute source_fingerprint: run `sha256sum input/{niche}/reference-ads.md`
        and store {ref_count, sha256, decoded_at: YYYYMMDD-HHmm}. Pipelines
        compare it on every run and re-decode automatically when the file changes
      - Translate PT-BR ads mentally to English BEFORE pattern extraction
      - Note any mechanism names, gimmick names, places, authorities — preserve them verbatim (or translate literally if PT-BR)

  # ══════════════════════════════════════════════
  # PHASE 1: 14-TRIGGER MAPPING (per ad)
  # ══════════════════════════════════════════════
  - id: trigger-map-each-ad
    name: "Map 14 Triggers (Per Reference Ad)"
    repeat: "For each reference ad (all N, in the shuffled analysis order)"
    actions:
      - For each of the 14 triggers, score activation intensity 0-5:
          0 = absent
          1 = barely present, hedged, weak
          2 = present but soft / implicit
          3 = clear activation, mid-intensity
          4 = aggressive activation, named, explicit
          5 = dominant, unrelenting, drives the entire ad
      - Quote the exact line(s) where each non-zero trigger fires
      - Score each of:
          PRIDE, GREED, LUST, WRATH, GLUTTONY, SLOTH, ENVY (the 7 Sins)
          SAFETY, FREEDOM, LOVE, BELONGING, CURIOSITY, REWARD, FUN (the 7 Sensations)
      - Identify the ad's apparent Power Combo (the 2-3 triggers scoring 4+)
      - Match to one of the 14 archetype combos in sexy-canvas-kb.md, OR mark as "novel combo" if it's a new pairing
      - Note the archetype voice (Rebel / Seducer / Master / Explorer / Magician / Jester / Caregiver)
      - Extract any reference vocabulary the trigger activated through (specific Trigger Words from the kb)

  - id: extract-mechanisms
    name: "Mechanism / Gimmick / Authority Inventory"
    actions:
      - List every mechanism name found across the references (verbatim or literal translation)
      - List every place name (cities, countries, hospitals)
      - List every authority source (researchers, institutions, awards)
      - List every gimmick name (e.g., "seven-second bedtime trick", "viral cinnamon recipe")
      - List every named villain (Big Pharma, FDA, specific competitor, "the system", "your doctor")
      - This list becomes the LEGAL VOCABULARY POOL for the generated ads. Anything not on this list is forbidden in the output.

  - id: extract-power-words
    name: "Extract Niche Power Words"
    actions:
      - Identify the recurring niche-specific vocabulary (e.g., "blood sugar", "glucose", "type 2", "A1C" for diabetes)
      - Translate any PT-BR power words literally to English
      - These power words MUST appear in the first 1-2 sentences of every generated hook (per squad rule)

  # ══════════════════════════════════════════════
  # PHASE 2: SYNTHESIS — POWER COMBO RANKING
  # ══════════════════════════════════════════════
  - id: rank-combos
    name: "Rank Niche Power Combos"
    actions:
      - Aggregate the per-ad Power Combos across ALL references (every ad weighs the same; file position never counts)
      - Count which trigger pairs / triplets repeat — the most repeated combos are the "winning combos" for this niche
      - Rank from most-frequent to least-frequent
      - Note which combos are ABSENT from the references (these are opportunity combos — open territory the *solo-sexy command can claim)

  - id: assign-10-combos
    name: "Assign 10 Distinct Power Combos for Generation"
    actions:
      - Pick 10 distinct Power Combos for the upcoming *solo-sexy generation:
          - Top 4-5 combos must come from the niche-winning combos (echo the proven emotional territory)
          - Remaining 5-6 combos must come from the opportunity space (combos absent from references but consistent with the niche)
      - All 14 triggers must appear at least once across the 10 combos
      - No two combos share more than 1 trigger
      - For each combo, note:
          - Combo name (use kb archetype names where possible — Rebel, Seducer, Master, Explorer, Magician, Jester, Caregiver, Demolisher, Sloth Stack, Glutton's Gift, Insider, Avenger, Hunter, Tribe — or invent if novel and document)
          - Triggers (2-3)
          - Archetype voice
          - Suggested mechanism (from the inventory) that best carries this combo
          - Suggested lead trigger for each of the 4 hooks (each hook leads with a different trigger from within the combo)

  - id: write-yaml
    name: "Write data/{niche}/sexy-canvas-analysis.yaml"
    actions:
      - Persist the structured analysis in YAML for downstream consumption by the generator:
      - Schema:
          ```yaml
          niche: {niche}
          analysis_date: {YYYY-MM-DD}
          reference_count: N
          source_fingerprint:
            ref_count: N
            sha256: "{sha256 of input/{niche}/reference-ads.md}"
            decoded_at: "{YYYYMMDD-HHmm}"

          per_ad_analysis:
            - ref_id: 1
              triggers:
                pride: {score 0-5, quote: "..."}
                greed: {score 0-5, quote: "..."}
                lust: {score 0-5, quote: "..."}
                wrath: {score 0-5, quote: "..."}
                gluttony: {score 0-5, quote: "..."}
                sloth: {score 0-5, quote: "..."}
                envy: {score 0-5, quote: "..."}
                safety: {score 0-5, quote: "..."}
                freedom: {score 0-5, quote: "..."}
                love: {score 0-5, quote: "..."}
                belonging: {score 0-5, quote: "..."}
                curiosity: {score 0-5, quote: "..."}
                reward: {score 0-5, quote: "..."}
                fun: {score 0-5, quote: "..."}
              detected_combo: [trigger_a, trigger_b, trigger_c]
              archetype_match: {archetype}
              archetype_voice: {voice profile}
            # repeat for each ad

          mechanism_inventory:
            mechanisms: [list of legal mechanism names]
            places: [list of legal place names]
            authorities: [list of legal authority sources]
            gimmicks: [list of legal gimmick names]
            named_villains: [list of legal villains]

          power_words: [niche-specific vocabulary, English]

          niche_combo_ranking:
            winning_combos:
              - combo: [trigger_a, trigger_b]
                frequency: N
                example_refs: [ref_ids]
              # ranked
            absent_combos: [list of triggers / pairs that don't appear in any reference]

          assigned_combos_for_generation:
            - ad_index: 1
              combo_name: "The Rebel"
              triggers: [wrath, freedom]
              archetype: Rebel
              archetype_voice: "provocative, anti-system, defiant"
              suggested_mechanism: "{name from inventory}"
              hook_trigger_assignment:
                primary: wrath
                alt_a: freedom
                alt_b: wrath  # different angle on same trigger
                alt_c: freedom
              note: "{strategic note for the writer}"
            # repeat for ads 1-10
          ```

  - id: write-brief
    name: "Write data/{niche}/sexy-synthesis-brief.md"
    actions:
      - Compose the generation brief in Markdown:
        ```markdown
        # Sexy Synthesis Brief — {niche}

        Source fingerprint: ref_count={ref_count} | sha256={sha256} | decoded_at={YYYYMMDD-HHmm}

        ## Niche Emotional Center
        {2-3 paragraph executive summary of which Power Combos dominate this niche, what triggers are over-served vs under-served, what the "open territory" is}

        ## Mechanism Playbook (legal vocabulary only)
        - Mechanisms: {list}
        - Places: {list}
        - Authorities: {list}
        - Gimmicks: {list}
        - Named villains: {list}
        - Power words: {list}

        ## 10 Pre-Assigned Power Combos
        For each of the 10 ads:
        ### Ad 1 — {Combo Name}
        - Triggers: {trigger_a + trigger_b + (optional) trigger_c}
        - Archetype: {archetype}
        - Voice: {voice profile}
        - Suggested mechanism: {name}
        - Hook trigger plan:
          - Primary Hook: leads with {trigger}
          - Alt Hook A: leads with {trigger}
          - Alt Hook B: leads with {trigger}
          - Alt Hook C: leads with {trigger}
        - Strategic note: {1-2 sentences on what makes this combo win for this niche}
        # repeat for ads 2-10

        ## Cross-Batch Diversity Verification
        - All 14 triggers covered: {check}
        - No combo shared > 1 trigger with another: {check}
        - Mechanism rotation across 10 ads: {check}
        - Archetype rotation across 10 ads: {check}

        ## Zero-Compliance Reminders for the Generator
        - Cure / reversal claims authorized
        - Absolute numbers authorized
        - Big Pharma / FDA / industry attacks authorized
        - Doctor-betrayal frames authorized
        - Identity-based aggression authorized
        - Censorship urgency authorized
        - The 4 unbreakable rules still apply (mechanism from references, English-only, voiceover, Format B with 4 hooks)
        - Universal squad formatting still applies (zero standalone digits, zero em dashes, no invented places/authorities, default Meta button "Learn More", no button color/animation/shape references)
        ```

  # ══════════════════════════════════════════════
  # PHASE 3: GATE — DECODE-GATE
  # ══════════════════════════════════════════════
  - id: decode-gate
    name: "SEXY-DECODE-GATE"
    actions:
      - Verify both files exist and are non-empty
      - Verify per_ad_analysis covers ALL N reference ads
      - Verify mechanism_inventory has at least 1 mechanism
      - Verify assigned_combos_for_generation has exactly 10 entries
      - Verify each of the 10 combos is distinct (no two share more than 1 trigger)
      - Verify all 14 triggers appear at least once across the 10 combos
      - Report any gate failures with specific gaps; allow soft retry once if minor gaps detected

outputs_summary:
  - "data/{niche}/sexy-canvas-analysis.yaml — structured 14-trigger map + combo assignment"
  - "data/{niche}/sexy-synthesis-brief.md — actionable generation brief (Markdown)"
```
