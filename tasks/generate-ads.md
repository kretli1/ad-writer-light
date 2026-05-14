# generate-ads

Generate 10 unique ad copies from synthesis brief.

```yaml
task:
  id: generate-ads
  name: "Generate Ad Copies (Phase 3)"
  squad: ad-writer-light
  agent: ad-writer
  execution_mode: yolo
  elicit: false

  description: |
    Generates exactly 10 unique ad copies using the synthesis brief produced by
    the pattern-decoder. Each ad uses a different pattern, hook, angle, and brain
    combination. Each ad includes a scorecard.

  dependencies:
    - agents/ad-writer.md (DNA bank and generation protocol)
    - templates/output-template.md (output format)

  inputs:
    synthesis_brief:
      file: "data/synthesis-brief.md"
      required: true
      description: "Actionable generation brief with 10 distinct ad briefs"

  outputs:
    - file: "output/ad-copies-{YYYYMMDD-HHmm}.md"
      description: "10 unique ad copies with scorecards"

steps:

  # ══════════════════════════════════════════════
  # PREPARATION
  # ══════════════════════════════════════════════
  - id: load-inputs
    name: "Load Generation Inputs"
    actions:
      - Read data/synthesis-brief.md completely
      - Internalize composite avatar profile
      - Internalize emotional center of gravity
      - Internalize mechanism playbook
      - Internalize proof strategy
      - Internalize CTA blueprint
      - Extract the 10 distinct ad generation briefs

  - id: prepare-brain-bank
    name: "Activate DNA Bank"
    actions:
      - Load all 11 copywriter brain profiles from agent definition
      - Prepare brain-selection matrix for each ad brief
      - Map brief requirements to optimal brain combinations

  # ══════════════════════════════════════════════
  # GENERATION (x10)
  # ══════════════════════════════════════════════
  - id: generate-ad-batch
    name: "Generate 10 Ads"
    repeat: "For each ad brief (1 through 10)"
    per_iteration:

      step_1:
        name: "Read Brief"
        action: |
          Read the specific ad brief for this iteration.
          Confirm: hook pattern, emotion, awareness level, proof strategy,
          CTA approach, and differentiation mandate.

      step_2:
        name: "Select Brains"
        action: |
          Choose 2-3 primary brains to channel based on brief requirements.
          Examples:
          - Raw power ads: Halbert (lead) + Carlton (support)
          - Credibility ads: Ogilvy (lead) + Bencivenga (support)
          - Native/casual ads: Kern (lead) + Wiebe (support)
          - Mechanism ads: Schwartz (lead) + Georgi (support)
          - Urgency ads: Kennedy (lead) + Halbert (support)
          - Emotional precision: Collier (lead) + Sugarman (support)
          - Conversational: Wiebe (lead) + Kern (support)

      step_3:
        name: "Write Hook (English-only, labeled **HOOK:**)"
        action: |
          Write the opening hook (1-3 sentences) in English (US) only.
          The hook MUST be preceded by the literal label `**HOOK:**` on its own line.
          Requirements:
          - Must match the assigned hook pattern
          - Must be unique (not similar to any other generated hook)
          - Must stop the scroll instantly
          - CRITICAL: Niche power words MUST appear in the first 1-2 sentences
            Example: "blood sugar", "glucose", "insulin", "type two diabetes", "pancreas"
            (extract power words from reference ads during decode — these are niche-specific. If reference is PT-BR, translate power words literally to English.)
          - ZERO NUMERIC DIGITS in ad copy. All standalone numbers spelled out as words (medical acronyms like GLP-1, A1C, type 2 keep digits).
            "type two" not "type 2", "two hundred thirty" not "230", "eighty cents" not "80 cents"
          - ZERO EM DASHES (—) in ad copy. Use periods or commas instead.
          - The listener must know within 2 SECONDS what this ad is about
          - Must trigger the assigned primary emotion
          - Must set up the body seamlessly

      step_4:
        name: "Write Body (English-only, labeled **BODY:**)"
        action: |
          Write the body copy in English (US) only.
          The body MUST be preceded by the literal label `**BODY:**` on its own line (blank line before and after the label).
          Requirements:
          - Slippery slide: every sentence compels the next
          - Deploy assigned proof strategy naturally
          - Run the emotional engine from opening to peak
          - Introduce mechanism if specified in brief
          - Mechanism names come from the reference ads. If the reference is PT-BR, translate literally to English (e.g., "truque caseiro" → "homemade trick"). Never invent a name not present in the reference.
          - Stay in the avatar's world and language
          - No filler, no throat-clearing, no fluff
          - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits). All standalone numbers spelled out as words.
          - ZERO em dashes (—). Use periods or commas.
          - Word count: whatever length the ad needs. No minimum, no maximum.

      step_5:
        name: "Write CTA (English-only, labeled **CTA:**)"
        action: |
          Write the call to action in English (US) only.
          The CTA MUST be preceded by the literal label `**CTA:**` on its own line (blank line before and after the label).
          Requirements:
          - Match the assigned CTA type (direct/soft/hybrid/conditional)
          - Include urgency mechanism if specified
          - Include risk reversal if specified
          - Crystal clear action step
          - Must feel like the inevitable conclusion of everything above
          - Button label rule: default "Learn More" (Meta standard). Never invent button labels.

      step_6:
        name: "Score"
        action: |
          Score this ad honestly across 4 dimensions (1-10 each):

          HOOK SCORING:
          10 = Physically impossible to not keep reading
          8-9 = Very strong, most people would stop scrolling
          6-7 = Good, captures attention but not irresistible
          4-5 = Average, works but doesn't stand out
          1-3 = Weak, would get scrolled past

          CREDIBILITY SCORING:
          10 = Proof is so natural it feels like reality, not persuasion
          8-9 = Strong proof woven throughout, very believable
          6-7 = Proof present and functional but could be stronger
          4-5 = Some proof but feels thin or forced
          1-3 = No credible proof or feels fabricated

          CTA SCORING:
          10 = Not clicking feels like a loss; zero friction, maximum pull
          8-9 = Very compelling, clear action, good urgency
          6-7 = Clear and functional but lacks emotional pull
          4-5 = Understandable but easy to ignore
          1-3 = Confusing, weak, or missing entirely

          ORIGINALITY SCORING:
          10 = Never seen anything like this; completely fresh approach
          8-9 = Strong new angle; clearly different from references
          6-7 = Good variation; identifiable but not derivative
          4-5 = Somewhat similar to references; adequate variation
          1-3 = Too close to references; derivative

          Include brief justification for each score.

      step_7:
        name: "Uniqueness Check"
        action: |
          Compare this ad's opening hook (first sentence) against:
          1. All previously generated hooks in this batch
          2. All reference ad opening hooks (mentally translated to English if originals are PT-BR)
          If opening sentence is >40% similar to any existing hook:
          - REWRITE the hook with a completely different approach
          - Maintain the same brief requirements
          - Re-score after rewrite

  # ══════════════════════════════════════════════
  # POST-GENERATION VALIDATION
  # ══════════════════════════════════════════════
  - id: batch-validation
    name: "Validate Full Batch"
    actions:
      - Verify exactly 10 ads present
      - Verify EACH ad is English-only (no PT-BR text anywhere in the ad copy)
      - Verify EACH ad has the three uppercase labels `**HOOK:**`, `**BODY:**`, `**CTA:**`
      - Verify all opening hooks are unique
      - Verify power words appear in first 1-2 sentences of every hook
      - Verify mechanism names match the reference vocabulary (literal translation if reference was PT-BR)
      - Verify each ad has hook + body + CTA (via the labels)
      - Verify no placeholder text or meta-commentary
      - Verify ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in all ad copy (scan for 0-9 characters in ad text, excluding acronyms)
      - Verify ZERO em dashes (—) in all ad copy
      - Verify no Portuguese structural labels (Hook Original, Hook Alternativo, Corpo, etc.) — only English labels allowed
      - Verify no ad text says things like "[insert X]" or "NOTE:" or "TODO"

  - id: aggregate-scores
    name: "Calculate Aggregate Scorecard"
    actions:
      - Average Hook scores across 10 ads
      - Average Credibility scores across 10 ads
      - Average CTA scores across 10 ads
      - Average Originality scores across 10 ads
      - Calculate overall average
      - Rank ads by total score (max 40)
      - Identify top 3

  # ══════════════════════════════════════════════
  # OUTPUT
  # ══════════════════════════════════════════════
  - id: write-output
    name: "Write Output File"
    actions:
      - Generate timestamp: YYYYMMDD-HHmm format
      - Write to: output/ad-copies-{timestamp}.md
      - Use format from templates/output-template.md
      - Include all 10 ads with scorecards
      - Include aggregate scorecard
      - Include top 3 ranking
      - No meta-commentary outside designated sections
```
