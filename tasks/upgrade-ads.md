# upgrade-ads

Upgrade Phase 1 ads using Psicologia de Ads framework.

```yaml
task:
  id: upgrade-ads
  name: "Ad Psychology Upgrade (Phase 2)"
  squad: ad-writer-light
  agent: ad-psychologist
  command: "*upgrade {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} is provided (e.g., *upgrade diabetes), proceed immediately.
    - If {niche} is NOT provided, list niches that have Phase 1 output and ASK user.
    - Once niche is confirmed, go full YOLO.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It edits that text by injecting sub-persona identity, Ethos,
    Pathos Level 3-4, and Will/Won't/Can't Tell language.
    The original structure and mechanism names are preserved.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (three labels **HOOK:** / **BODY:** / **CTA:**) or Format B
    (4 labeled hooks + Body + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A.
    - If Format B: apply psychology upgrade to ALL 4 hooks + Body + CTA. All labeled sections preserved.
    - If Format A: apply psychology upgrade across the **HOOK:** / **BODY:** / **CTA:** sections.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    REVISES the 10 ads from Phase 1 by layering sub-persona psychology.
    Does NOT create new ads from scratch — edits the existing Phase 1 text.
    If sub-personas file doesn't exist for the niche, creates it automatically
    from the synthesis brief before upgrading.
    Mechanism names, structure, and product stay the same. Identity framing changes.

  dependencies:
    - agents/ad-psychologist.md
    - frameworks/psicologia-de-ads.md
    - data/{niche}/sub-personas.yaml
    - output/{niche}/ad-copies-{latest}.md (Phase 1 output)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"
    sub_personas:
      file: "data/{niche}/sub-personas.yaml"
      required: false
      on_missing: "Auto-generate from data/{niche}/synthesis-brief.md using @ad-psychologist"
      description: "Sub-persona profiles for the niche"

  outputs:
    upgraded_ads:
      file: "output/{niche}/ad-copies-upgraded-{YYYYMMDD-HHmm}.md"
      agent: ad-psychologist

steps:

  # ══════════════════════════════════════════════
  # PHASE 2.0: LOAD CONTEXT
  # ══════════════════════════════════════════════
  - id: load-context
    name: "Load Upgrade Context"
    agent: ad-psychologist
    actions:
      - action: read
        file: "squads/ad-writer-light/frameworks/psicologia-de-ads.md"
        purpose: "Internalize the Ethos x Pathos x Format methodology"

      - action: read
        file: "squads/ad-writer-light/data/sub-personas-{niche}.yaml"
        purpose: "Load all sub-persona profiles with Emotional Codes"

      - action: read
        file: "squads/ad-writer-light/output/ad-copies-{latest}.md"
        purpose: "Load Phase 1 ads to upgrade"

      - action: read
        file: "squads/ad-writer-light/data/synthesis-brief.md"
        purpose: "Understand the original market analysis"

      - action: log
        message: "Context loaded. {N} ads found. {M} sub-personas available."

  # ══════════════════════════════════════════════
  # PHASE 2.1: SUB-PERSONA ASSIGNMENT
  # ══════════════════════════════════════════════
  - id: assign-sub-personas
    name: "Assign Sub-Personas to Ads"
    agent: ad-psychologist
    actions:
      - action: analyze
        instruction: |
          For each of the 10 Phase 1 ads, determine which sub-persona
          would resonate MOST with the ad's current angle, mechanism,
          and emotional engine.

          Distribution rules:
          - Use at least 4-5 different sub-personas across 10 ads
          - The 3 STRONGEST sub-personas get 2-3 ads each
          - Match based on: emotional engine compatibility, mechanism fit,
            hook pattern alignment
          - Consider the BUYER persona (e.g., "The Controlling Spouse" is
            the actual buyer in some health funnels)

      - action: write_assignment_map
        output: |
          Ad 1 → {sub-persona name} — Reason: {why this match}
          Ad 2 → {sub-persona name} — Reason: {why this match}
          ... (all 10)

      - action: log
        message: "Sub-persona assignments complete. Distribution: {summary}"

  # ══════════════════════════════════════════════
  # PHASE 2.2: EMOTIONAL CODE MAPPING
  # ══════════════════════════════════════════════
  - id: map-emotional-codes
    name: "Map Emotional Codes"
    agent: ad-psychologist
    actions:
      - action: per_ad
        instruction: |
          For each ad's assigned sub-persona, document the full Emotional Code:

          ETHOS:
          - Type (which of the 5?)
          - Source of trust (who specifically?)
          - Anti-Ethos (who they DON'T trust?)

          PATHOS:
          - Level 3 (Identity Emotion): What identity is threatened/restored?
          - Level 4 (Can't Tell): What do they feel but can't articulate?

          WILL/WON'T/CAN'T TELL:
          - Will Tell → mapped to HOOK position
          - Won't Tell → mapped to BODY position
          - Can't Tell → mapped to MECHANISM position

          FORMAT:
          - What content they consume organically
          - Ideal ad container for this sub-persona

      - action: log
        message: "Emotional codes mapped for all 10 ads."

  # ══════════════════════════════════════════════
  # PHASE 2.3: UPGRADE EXECUTION (x10)
  # ══════════════════════════════════════════════
  - id: upgrade-ads-batch
    name: "Upgrade 10 Ads"
    agent: ad-psychologist
    repeat: "For each ad (1 through 10)"
    per_iteration:

      step_1:
        name: "Rewrite Hook"
        action: |
          Rewrite the hook from mechanism-first to identity-first.
          - Open with the sub-persona's IDENTITY, not the mechanism
          - Use WILL TELL language (what they'd say at the doctor)
          - Power words STILL in first 1-2 sentences
          - Reader must feel: "This is about ME specifically"
          - English (US) only
          - ANNOTATE every change with [↳ annotation]

      step_2:
        name: "Rewrite Body"
        action: |
          Rewrite the body with Won't Tell and Can't Tell layers.
          - Use WON'T TELL language (Reddit-level honesty)
          - Reframe VILLAIN per sub-persona's enemy
          - Keep MECHANISM NAME identical, change FRAMING only
          - Deepen emotional arc to Level 3-4
          - Include at least ONE Can't Tell activation
          - English (US) only
          - ANNOTATE every change

      step_3:
        name: "Rewrite Future Pace + CTA"
        action: |
          Rewrite closing from functional to identity-restoration.
          - Future pace = WHO they become (not what body does)
          - CTA reason = identity restoration (not product benefit)
          - Urgency matched to sub-persona's deepest fear
          - English (US) only
          - ANNOTATE every change

      step_4:
        name: "Score Upgrade"
        action: |
          Score on 4 dimensions (1-10 each):
          - Pathos Depth (did we reach Level 3-4?)
          - Ethos Match (right trust source for this sub-persona?)
          - W/W/C Deployment (all 3 layers in correct positions?)
          - Sub-Persona Fit (could this ONLY be for this specific persona?)

          Calculate upgrade delta vs Phase 1 score.

  # ══════════════════════════════════════════════
  # PHASE 2.4: VALIDATION
  # ══════════════════════════════════════════════
  - id: upgrade-validation
    name: "Validate Upgraded Batch"
    agent: ad-psychologist
    actions:
      - action: validate
        checks:
          - "All 10 ads upgraded"
          - "At least 4-5 different sub-personas used"
          - "English-only output preserved (no PT-BR anywhere)"
          - "Input format preserved (Format A **HOOK:**/**BODY:**/**CTA:** OR Format B)"
          - "No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere"
          - "Mechanism names unchanged from Phase 1"
          - "Power words still in hooks"
          - "Every change annotated"
          - "No placeholder text or meta-commentary in ad bodies"
          - "ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy"
          - "ZERO em dashes in ad copy (use periods or commas)"
          - "Ad length preserved (no minimum enforced)"

      - action: aggregate_scores
        instruction: |
          Calculate:
          - Average Pathos Depth across 10 ads
          - Average Ethos Match across 10 ads
          - Average W/W/C Deployment across 10 ads
          - Average Sub-Persona Fit across 10 ads
          - Overall average
          - Top 3 upgraded ads
          - Average upgrade delta vs Phase 1

      - action: log
        message: "UPGRADE VALIDATION COMPLETE. Average delta: +{X} points."

  # ══════════════════════════════════════════════
  # PHASE 2.5: DELIVERY
  # ══════════════════════════════════════════════
  - id: delivery
    name: "Deliver Upgraded Ads"
    agent: ad-psychologist
    actions:
      - action: write_output
        file: "output/ad-copies-upgraded-{YYYYMMDD-HHmm}.md"
        note: "Use output template format from agent definition"

      - action: present
        content: |
          Phase 2 Upgrade Complete. Deliverables:

          1. UPGRADED ADS: {output_file_path}
          2. SUB-PERSONA DISTRIBUTION: {distribution_summary}
          3. AGGREGATE UPGRADE SCORECARD: {averages}
          4. TOP 3 UPGRADED ADS: {top_3_with_scores}
          5. AVERAGE UPGRADE DELTA: +{X} points vs Phase 1

      - action: log
        message: "PHASE 2 PIPELINE COMPLETE. 10 ads upgraded via Psicologia de Ads."
```
