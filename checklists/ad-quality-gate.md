# ad-quality-gate

Three-tier quality gate system for the ad-writer-light pipeline.

```yaml
checklist:
  id: ad-quality-gate
  name: "Ad Copy Quality Gates"
  squad: ad-writer-light
  version: "1.0.0"
  execution: automatic
  approval_required: false

gates:

  # ══════════════════════════════════════════════
  # GATE 1: INPUT GATE
  # ══════════════════════════════════════════════
  input_gate:
    name: "Input Validation Gate"
    phase: "Pre-Analysis"
    severity: hard
    description: "Validates that reference ads are present and sufficient for analysis."

    checks:
      - id: IG-01
        name: "File exists"
        test: "input/reference-ads.md exists in squad directory"
        on_fail: STOP
        message: "Create input/reference-ads.md with your 10 winning ads"

      - id: IG-02
        name: "File not empty"
        test: "File has content beyond template headers"
        on_fail: STOP
        message: "reference-ads.md is empty. Paste your ads using the input-template.md format"

      - id: IG-03
        name: "Minimum ad count"
        test: "At least 8 distinct ads present (separated by --- or ## Ad markers)"
        threshold: 8
        target: 10
        on_fail: STOP
        message: "Found {count} ads. Minimum 8 required, 10 recommended"

      - id: IG-04
        name: "Ad minimum length"
        test: "Each ad has at least 50 words"
        threshold: 50
        unit: words
        on_fail: WARN
        message: "Ad {N} has {count} words. Minimum 50 recommended for meaningful analysis"

    pass_criteria: "IG-01 AND IG-02 AND IG-03 must pass. IG-04 is advisory."

  # ══════════════════════════════════════════════
  # GATE 2: ANALYSIS GATE
  # ══════════════════════════════════════════════
  analysis_gate:
    name: "Analysis Quality Gate"
    phase: "Post-Analysis"
    severity: soft
    description: "Validates that pattern analysis has sufficient depth and breadth."

    checks:
      - id: AG-01
        name: "Decode coverage"
        test: "7+ of total ads fully decoded across all 8 layers"
        threshold: 7
        on_fail: RETRY_ONCE
        message: "Only {count} ads fully decoded. Re-analyzing gaps."

      - id: AG-02
        name: "Hook pattern diversity"
        test: "At least 5 distinct hook patterns identified in catalog"
        threshold: 5
        on_fail: PROCEED_WITH_WARNING
        message: "Only {count} hook patterns found. May limit output variety."

      - id: AG-03
        name: "Emotional trigger breadth"
        test: "At least 3 distinct emotional triggers mapped"
        threshold: 3
        on_fail: PROCEED_WITH_WARNING
        message: "Only {count} emotional triggers mapped. Emotional variety may be limited."

      - id: AG-04
        name: "Synthesis brief completeness"
        test: "synthesis-brief.md contains all 7 sections + 10 ad briefs"
        sections:
          - Executive summary
          - Composite avatar
          - Emotional center of gravity
          - Mechanism playbook
          - Proof strategy
          - CTA blueprint
          - 10 ad generation briefs
        on_fail: PROCEED_WITH_WARNING
        message: "Synthesis brief missing section: {section}. Generation may be impacted."

    pass_criteria: "AG-01 pass or retry success. AG-02, AG-03, AG-04 are soft gates."
    retry_policy:
      max_retries: 1
      on_exhaust: "Proceed with available data. Note gaps in delivery."

  # ══════════════════════════════════════════════
  # GATE 3: OUTPUT GATE
  # ══════════════════════════════════════════════
  output_gate:
    name: "Output Quality Gate"
    phase: "Post-Generation"
    severity: hard
    description: "Validates that generated ad copies meet all quality standards."

    cross_niche_scope: |
      CROSS-TRANSMUTE SCOPING (applies only to *cross-transmute / *cross-transmute-batch):
      In cross-niche mode the "reference ads" that OG-04 and OG-07 test against are the
      TARGET niche references, NOT the source champion.
      - OG-04 (mechanism names from input): every mechanism name MUST trace to
        input/{target_niche}/reference-ads.md. A mechanism that only appears in the
        source niche (or the source champion) FAILS — it is treated as invented for the
        target. No source-niche mechanism names are allowed in the output.
      - OG-07 (originality vs references): textual similarity is measured against BOTH
        the source champion AND the target references. The output inherits the source
        STRUCTURE by design, but the wording must be < 40% similar to the source champion
        (full re-expression in target vocabulary) and < 40% similar to any target reference.
      - ADDITIONAL cross-niche check (RESIDUE): the output must contain ZERO source-niche
        residue — no source mechanism, villain, pain, or proof detail. Enforced by the
        cross-transmute pipeline FINAL-GATE; on fail, re-anchor on source-spine.md + the
        CROSS-NICHE MAPPING TABLE and retry the offending layer.

    checks:
      - id: OG-01
        name: "Ad count"
        test: "Exactly 10 ads present in output file"
        expected: 10
        on_fail: RETRY
        message: "Found {count} ads. Exactly 10 required."

      - id: OG-02
        name: "English-only output"
        test: "Each ad is English (US) only — no PT-BR text anywhere in the ad copy"
        on_fail: RETRY
        message: "Ad {N} contains PT-BR text. Output must be English (US) only."

      - id: OG-02b
        name: "Structural labels present"
        test: "Each ad has structural labels. Format A: **HOOK:**, **BODY:**, **CTA:** (uppercase). Format B: **Primary Hook (Revised):** or **Primary Hook (Rebuilt):**, **Alternative Hook A/B/C:**, **Body:**, **CTA:** (mixed case)."
        on_fail: RETRY
        message: "Ad {N} missing required structural labels."

      - id: OG-02c
        name: "No legacy Portuguese labels"
        test: "No ad contains legacy Portuguese labels: Hook Original (Revisado), Hook Alternativo, Corpo, Hook Principal."
        on_fail: RETRY
        message: "Ad {N} contains a legacy Portuguese label. Replace with English equivalent."

      - id: OG-03
        name: "Power words in hook"
        test: "Niche power words (extracted from reference ads during decode, translated to English if reference was PT-BR) appear in the first 1-2 sentences of every hook"
        on_fail: RETRY
        message: "Ad {N} hook missing niche power words in first 1-2 sentences."

      - id: OG-04
        name: "Mechanism names from input"
        test: "All mechanism names used in generated ads come FROM the reference ads input. If reference is PT-BR, mechanism is translated literally to English (e.g., 'truque caseiro' → 'homemade trick'). No invented mechanism names allowed."
        on_fail: RETRY
        message: "Ad {N} uses mechanism '{name}' which does not appear in the reference ads (in any language). Must reuse mechanisms from input."

      - id: OG-05
        name: "Unique hooks"
        test: "No two ads share the same opening sentence"
        on_fail: RETRY
        message: "Ads {A} and {B} have duplicate/similar opening hooks."

      - id: OG-06
        name: "Complete structure"
        test: "Each ad has identifiable hook (opening) + body + CTA (closing action) via the structural labels"
        on_fail: RETRY
        message: "Ad {N} is missing {component}."

      - id: OG-07
        name: "Originality vs references"
        test: "No ad has >40% textual similarity to any reference ad"
        threshold: 40
        unit: percent_similarity
        on_fail: RETRY
        message: "Ad {N} is {similarity}% similar to reference {R}. Max 40% allowed."

      - id: OG-09
        name: "Clean output"
        test: "No placeholder text, meta-commentary, instructions, TODO markers"
        forbidden_patterns:
          - "[insert"
          - "[placeholder"
          - "TODO"
          - "NOTE:"
          - "INSTRUCTIONS:"
          - "{{"
          - "}}"
        on_fail: RETRY
        message: "Ad {N} contains forbidden pattern: '{pattern}'."

      - id: OG-10
        name: "No numeric digits in ad copy"
        test: "Ad copy text contains ZERO standalone numeric digit characters (0-9); medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 are exceptions and KEEP their digit form"
        scope: "Ad text only (not metadata, scorecards, or annotations)"
        on_fail: RETRY
        message: "Ad {N} contains standalone numeric digit '{digit}'. All standalone numbers must be spelled out as words (medical acronyms keep their digits)."

      - id: OG-11
        name: "No em dashes in ad copy"
        test: "Ad copy text contains ZERO em dash characters"
        scope: "Ad text only (not metadata, scorecards, or annotations)"
        scan: "character — (U+2014) in ad body text"
        on_fail: RETRY
        message: "Ad {N} contains em dash. Use periods or commas instead."

      - id: OG-12
        name: "Scorecard present"
        test: "Each ad has a scorecard with Hook, Credibility, CTA, Originality scores"
        on_fail: RETRY
        message: "Ad {N} missing scorecard or incomplete scoring."

      - id: OG-13
        name: "Hook format preservation"
        test: "If input ads were in Format B (4 labeled hooks per ad), output must also be in Format B with all 4 hooks preserved. If input was Format A (**HOOK:**/**BODY:**/**CTA:** labels), output must be Format A. Only the hook layer may transform Format A → Format B."
        detection: "Format B detected by presence of `**Primary Hook (...):**` markers (e.g., Revised, Sexy)"
        on_fail: RETRY
        message: "Ad {N} lost hook format. Input had {input_hook_count} hooks, output has {output_hook_count}. Hook count must be preserved."

      - id: OG-14
        name: "Justified scarcity/urgency"
        test: "EVERY scarcity or urgency claim in the ad (temporal deadline, limited quantity, censorship/removal, 'act now', 'closing soon', 'last chance', 'they keep taking this down', etc.) is paired with a credible, clear, easy-to-explain REASON the listener can grasp in one breath and find plausible. A reason-less urgency/scarcity claim FAILS."
        scope: "Ad text only (hook, body, CTA). Consequence-of-inaction and curiosity carry their own built-in reason and pass automatically."
        on_fail: RETRY
        message: "Ad {N} uses scarcity/urgency claim '{claim}' with no stated reason. Either add a credible WHY or remove the claim (fall back to consequence/curiosity urgency)."

    pass_criteria: "ALL checks must pass."
    retry_policy:
      max_retries: 2
      scope: "Failed ads only (not full regeneration)"
      on_exhaust: "Deliver best available output with quality notes attached."
```
