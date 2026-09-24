# decode-patterns

8-layer Invisible Structure analysis and pattern synthesis.

```yaml
task:
  id: decode-patterns
  name: "Decode Patterns (Phase 1+2)"
  squad: ad-writer-light
  agent: pattern-decoder
  execution_mode: yolo
  elicit: false

  description: |
    Analyzes ALL reference ads in the pool (every `## Ad` in the file — no cap
    at 10) using the 8-layer Invisible Structure framework. The pool grows over
    time: every ad counts equally, in a shuffled order, so the synthesis
    reflects the WHOLE repertoire and never over-weights the first ads in the
    file (see data/reference-sampling-protocol.md, Rules 5-6).
    Phase 1: Decode each ad across all 8 layers.
    Phase 2: Synthesize cross-ad patterns into an actionable generation brief.

    LANGUAGE RULE (English-only output):
    Reference ads may be provided in PT-BR, EN-US, or mixed. The decoder reads them in
    their original language but ALL extracted patterns, mechanism names, gimmick names,
    power words, hooks, and synthesis outputs are written in English (US) only.
    If a reference is in PT-BR, the decoder mentally translates it to English BEFORE
    extracting patterns. Translation is literal, not creative — preserve the semantic
    anchor. Example: "truque caseiro" → "homemade trick"; "receita viral de canela" →
    "viral cinnamon recipe"; "parasita do pâncreas" → "pancreas parasite".
    Both pattern-analysis.yaml and synthesis-brief.md are English-only.

  dependencies:
    - data/reference-sampling-protocol.md
    - frameworks/invisible-structure.md
    - data/awareness-levels.yaml
    - data/hook-patterns.yaml
    - data/emotional-triggers.yaml
    - data/trigger-taxonomy.yaml

  inputs:
    reference_ads:
      source: "input/reference-ads.md"
      required: true

  outputs:
    - file: "data/pattern-analysis.yaml"
      description: "Structured 8-layer analysis per ad + cross-ad patterns"
    - file: "data/synthesis-brief.md"
      description: "Actionable generation brief for the ad-writer"

steps:

  # ══════════════════════════════════════════════
  # PHASE 1: PER-AD DECODE
  # ══════════════════════════════════════════════
  - id: load-framework
    name: "Load Analysis Framework"
    actions:
      - Read frameworks/invisible-structure.md for the complete 8-layer protocol
      - Read data/awareness-levels.yaml for Schwartz level classification
      - Read data/hook-patterns.yaml for hook pattern catalog
      - Read data/emotional-triggers.yaml for trigger taxonomy
      - Read data/trigger-taxonomy.yaml for Sugarman's adapted triggers

  - id: parse-ads
    name: "Parse Reference Ads"
    actions:
      - Read input/reference-ads.md
      - Split into individual ads (separated by --- or ## Ad markers)
      - Number each ad by its position in the file (Ad 1 through Ad N)
      - Note total ad count (ref_count = N, ALL ads, no cap)
      - Draw a shuffled analysis order with the deck-draw SHELL command from
        data/reference-sampling-protocol.md (Rule 2) and decode the ads in
        THAT order (removes positional bias toward the first ads in the file)

  - id: compute-fingerprint
    name: "Compute Source Fingerprint"
    actions:
      - Run `sha256sum input/{niche}/reference-ads.md` (fallback in data/reference-sampling-protocol.md Rule 5)
      - Store source_fingerprint = {ref_count, sha256, decoded_at: YYYYMMDD-HHmm}
      - Pipelines compare this fingerprint on every run and re-decode automatically when the reference file changes (ads added, edited or removed)

  - id: decode-each-ad
    name: "Decode Each Ad (8 Layers)"
    repeat: "For each ad (all N, in the shuffled analysis order)"
    actions:
      - layer_1: |
          AWARENESS LEVEL
          - Read the ad's opening 2-3 sentences
          - Classify: Most Aware / Product Aware / Solution Aware / Problem Aware / Unaware
          - Evidence: Quote the specific signals that indicate this level
          - Confidence: High / Medium / Low

      - layer_2: |
          SOPHISTICATION STAGE
          - Analyze the claim structure and framing
          - Classify: Stage 1 (first) / Stage 2 (bigger) / Stage 3 (mechanism) / Stage 4 (proof) / Stage 5 (identity)
          - Evidence: Quote the structural signals
          - Note: What does this tell us about market maturity?

      - layer_3: |
          HOOK ANATOMY
          - Extract the hook (first 1-3 sentences)
          - Format: Question / Statement / Story / News / Statistic / Challenge / Testimonial / Negative / Curiosity / Pattern Interrupt
          - Primary emotion triggered: Fear / Curiosity / Anger / Hope / Surprise / Shame / Desire / Urgency
          - Response time: 1-5 scale
          - Word count of hook

      - layer_4: |
          EMOTIONAL ENGINE
          - Primary emotion: What drives the entire ad?
          - Secondary emotion: What supports the primary?
          - Emotional arc: [opening] -> [escalation] -> [peak] -> [resolution]
          - Peak moment: Quote the exact phrase/sentence of highest intensity
          - Tension technique: Open loops / Stakes / Contrast / Other

      - layer_5: |
          MECHANISM
          - Has mechanism: yes/no
          - If yes, mechanism name: (exact name or description)
          - Type: Logical / Emotional / Mysterious / Hybrid
          - Position: Early (0-25%) / Mid (25-50%) / Late (50-75%) / Climax (75-100%)
          - Credibility anchors: What makes it believable?

      - layer_6: |
          AVATAR SIGNAL
          - Who: Demographics + psychographics
          - Situation: Specific pain point or scenario
          - Identity: What identity does the ad appeal to?
          - Language markers: Specific words/phrases that signal "this is for you"
          - Exclusion: Who is implicitly excluded?
          - Collier conversation: What's already in their mind?

      - layer_7: |
          PROOF ARCHITECTURE
          - Proof types used: Testimonials / Statistics / Authority / Social / Demo / Specificity / Story / Reversal / Media
          - Position: Embedded / Clustered / Front-loaded / Back-loaded
          - Density: 1-5 scale
          - Specificity: 1-5 scale

      - layer_8: |
          CTA LOGIC
          - Type: Direct / Soft / Hybrid / Conditional
          - Urgency mechanism: Scarcity / Deadline / Social / Loss aversion / None
          - Friction level: 1-5 scale
          - Risk reversal: Yes/No, type if yes
          - CTA count and positions
          - Clarity: 1-5 scale

  # ══════════════════════════════════════════════
  # PHASE 2: CROSS-AD SYNTHESIS
  # ══════════════════════════════════════════════
  - id: word-count-baseline
    name: "Calculate Word Count Baseline"
    actions:
      - Count the word count of EACH reference ad
      - Calculate the AVERAGE word count across all reference ads
      - Store this average in the pattern-analysis.yaml output as `avg_reference_word_count`
      - This value becomes the MINIMUM word count for all generated/transmuted ads
      - Example: if 11 ads average 230 words, every generated ad must be >= 230 words per language version

  - id: pattern-frequency
    name: "Build Pattern Frequency Map"
    actions:
      - For each layer, count how many ads use each option/type
      - Every ad weighs the same. Frequency across the WHOLE pool is the only
        ranking signal; an ad's position in the file never counts
      - Identify dominant patterns (used by 40%+ of the pool, e.g. 4+ of 10, 8+ of 20)
      - Identify outlier patterns (used by 1-2 ads)
      - Note which patterns correlate with each other

  - id: hook-catalog
    name: "Build Hook Pattern Catalog"
    actions:
      - List all distinct hook patterns found
      - Classify each by format, emotion, word count range
      - Rank by estimated effectiveness
      - Identify gaps (hook patterns NOT used that could work)

  - id: emotion-map
    name: "Build Emotional Trigger Map"
    actions:
      - List all emotional triggers across all ads
      - Rank by frequency and intensity
      - Identify the emotional center of gravity for this market
      - Map emotional arcs that repeat

  - id: mechanism-inventory
    name: "Build Mechanism Inventory"
    actions:
      - Catalog all mechanisms found
      - Note naming conventions (how are they branded?)
      - Document credibility anchor patterns
      - Identify positioning patterns

  - id: avatar-composite
    name: "Build Composite Avatar"
    actions:
      - Merge all avatar signals into one composite profile
      - Demographics, psychographics, situation, identity
      - Dominant conversation in their mind
      - Language they use (voice-of-customer patterns)

  - id: proof-playbook
    name: "Build Proof Playbook"
    actions:
      - Document which proof types dominate
      - Optimal density and position for this market
      - Specificity benchmarks

  - id: cta-blueprint
    name: "Build CTA Blueprint"
    actions:
      - Define the CTA approach that works for this audience
      - Type, urgency, friction, risk reversal expectations

  - id: generation-directives
    name: "Write 10 Ad Generation Briefs"
    actions:
      - Create 10 distinct ad briefs, each specifying:
        1. Hook pattern to use (no repeats across 10)
        2. Emotional engine to run
        3. Awareness level to target
        4. Proof strategy to deploy
        5. CTA approach to use
        6. Primary brains to channel (from ad-writer DNA bank)
        7. What makes this ad DIFFERENT from the other 9
      - Ensure maximum variety across the 10 briefs
      - Balance between dominant patterns and creative outliers
      - At least 2 briefs should use non-dominant patterns for freshness

  # ══════════════════════════════════════════════
  # OUTPUT WRITING
  # ══════════════════════════════════════════════
  - id: write-analysis
    name: "Write Pattern Analysis"
    actions:
      - Write data/pattern-analysis.yaml with:
        - source_fingerprint (ref_count, sha256, decoded_at) at the TOP of the file
        - Per-ad 8-layer structured analysis
        - Cross-ad pattern frequency maps
        - Hook pattern catalog
        - Emotional trigger rankings
        - Mechanism inventory
        - Avatar composite
        - Proof playbook
        - CTA blueprint

  - id: write-brief
    name: "Write Synthesis Brief"
    actions:
      - Write data/synthesis-brief.md with:
        - Header line: `Source fingerprint: ref_count={ref_count} | sha256={sha256} | decoded_at={YYYYMMDD-HHmm}`
        - Executive summary (what patterns dominate this market)
        - Composite avatar profile
        - Emotional center of gravity
        - Mechanism playbook
        - Proof strategy
        - CTA blueprint
        - 10 distinct ad generation briefs
        - Formatting guidelines for the ad-writer
```
