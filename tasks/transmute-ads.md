# transmute-ads

Generate 10 ads that follow the same invisible structure as the references, line by line, but with completely different words, expressions, and approaches.

```yaml
task:
  id: transmute-ads
  name: "Transmute Ad Copies"
  squad: ad-writer-light
  agent: ad-writer
  execution_mode: yolo
  elicit: false

  description: |
    TRANSMUTE = same invisible structure, same emotional map, completely different expression.

    This task reads the synthesis brief (same input as *solo-generate) and the reference ads.
    It selects 10 reference ads, maps each transmuted ad one-to-one with a reference,
    and rewrites each ad LINE BY LINE following the exact emotional map of the reference
    but using different words, metaphors, examples, and data.

    CORE RULE: Vary the EXPRESSION, never the EMOTIONAL JOB.

    Each line of the transmuted ad must make the listener feel the SAME thing as the
    corresponding line of the reference ad. HOW it achieves that feeling is completely
    different. Different words. Different metaphors. Different proof points. Different
    names. But the same emotional destination at every line.

    FORMAT comes FROM the reference. If the reference is a long first-person narrative,
    the transmuted ad is also a long first-person narrative. If the reference is an
    ultra-short curiosity hook, the transmuted ad is also an ultra-short curiosity hook.
    The transmute NEVER invents formats that don't exist in the input.

    LENGTH is similar to the reference (flexible, not fixed). A transmuted ad based on
    a 400-word reference can be 350 or 450 words. It should NOT be 100 or 800 words.
    The reference length worked. The transmuted length should be in the same ballpark.
    There is no such thing as short copy or long copy. There is boring copy and copy
    that converts. The size does not determine quality. But since the reference size
    has proven to work, the transmuted ad should stay close.

    BRAIN BANK: Each transmuted ad uses a different lead brain (from the 11 copywriter
    profiles). Lead brains are assigned randomly, ensuring no two ads in the same batch
    share the same lead brain. Support brains can repeat.

    MECHANISM NAMES stay the same (never invented). They come FROM the input references.
    POWER WORDS must appear in the first 1-2 sentences of every hook.
    CRITICAL: Ads are VOICEOVER NARRATION (spoken audio). Never use "reading/lendo."
    Always "hearing/ouvindo/escutando." The listener HEARS, never reads.

  core_principle: |
    TRANSMUTATION RULE:
    For every line in every ad, ask:
    1. What EMOTIONAL JOB does this line do on the listener?
       (e.g., "stop the scroll", "validate their pain", "remove guilt", "prove it works")
    2. What EXPRESSION does the reference use to achieve that job?
       (e.g., "I'm a doctor" for authority, "glucose from 312 to 97" for proof)
    3. Now write a DIFFERENT EXPRESSION that achieves the SAME JOB.
       (e.g., "I've worked in endocrinology for twenty years" for authority,
        "A one C from nine point three to five point eight" for proof)

    The emotional job is FIXED. The expression is FREE.

    The ad must NEVER:
    - Use the same exact words or phrases as the reference ad
    - Copy sentence structures verbatim from the reference
    - Use formats that don't exist in the input references

    The ad MUST:
    - Follow the invisible structure of its reference ad line by line
    - Achieve the same emotional job at each line
    - Use the same FORMAT as its reference (narrative, ultra-short, conditional, etc.)
    - Have a similar length to its reference (soft guideline — the reference format worked)
    - Use mechanism names FROM the input references (never invent). If the reference is PT-BR, translate literally to English (e.g., "truque caseiro" → "homemade trick")
    - Include power words in the first 1-2 sentences
    - Be English (US) only. Every ad carries the three uppercase labels **HOOK:**, **BODY:**, **CTA:**
    - Be VOICEOVER NARRATION (spoken audio). Never "reading." Always "hearing/listening".

  reference_selection: |
    ALWAYS produce exactly 10 transmuted ads per batch.

    - If input has EXACTLY 10 reference ads: map one-to-one, each reference gets one transmuted ad.
    - If input has MORE than 10 (e.g., 11): randomly select 10 of the available references.
    - If input has FEWER than 10 (e.g., 8): use all references, then randomly duplicate
      enough to reach 10 (e.g., 2 references get used twice, each with different brains
      and different expressions).

  dependencies:
    - agents/ad-writer.md (DNA bank and generation protocol)
    - templates/output-template.md (output format)

  inputs:
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: true
      description: "Same synthesis brief used by *solo-generate — the emotional DNA map"
    pattern_analysis:
      file: "data/{niche}/pattern-analysis.yaml"
      required: true
      description: "8-layer decode — used to understand the invisible structure of each reference"
    reference_ads:
      file: "input/{niche}/reference-ads.md"
      required: true
      description: "The reference ads — format, length, and invisible structure come FROM these"

  outputs:
    - file: "output/{niche}/ad-copies-transmuted-{YYYYMMDD-HHmm}.md"
      description: "10 transmuted ad copies with scorecards"

steps:

  # ══════════════════════════════════════════════
  # PREPARATION
  # ══════════════════════════════════════════════
  - id: load-inputs
    name: "Load Transmutation Inputs"
    actions:
      - Read data/{niche}/synthesis-brief.md completely
      - Read data/{niche}/pattern-analysis.yaml completely
      - Read input/{niche}/reference-ads.md completely
      - Internalize composite avatar profile
      - Internalize emotional center of gravity
      - Internalize mechanism playbook
      - Internalize proof strategy
      - Internalize CTA blueprint
      - For EACH reference ad, internalize its phrase-by-phrase invisible structure
        (the emotional job of every line, as decoded in the synthesis brief)

  - id: select-references
    name: "Select 10 References and Build Mapping"
    actions:
      - Count total reference ads in input
      - If exactly 10: use all, one-to-one mapping
      - If more than 10: randomly select 10 (ensure variety of formats/lengths)
      - If fewer than 10: use all, randomly duplicate enough to reach 10
        (duplicated references get different brain assignments and different expressions)
      - For each of the 10 selected references, identify:
        - Format (long narrative, short story, conditional hook, ultra-short, etc.)
        - Approximate word count
        - Number of emotional blocks/lines in the invisible structure

  - id: assign-brains
    name: "Randomly Assign Brain Combinations"
    actions:
      - Load all 11 copywriter brain profiles from agent definition
      - Randomly assign one LEAD brain to each of the 10 ads
      - CONSTRAINT: No two ads share the same lead brain
      - Assign support brains freely (can repeat)
      - Output the REFERENCE MAPPING TABLE:
        | Ad # | Reference Base | Ref Word Count | Brain Lead | Brain Support |
        This table is the blueprint. Generation follows it strictly.

  # ══════════════════════════════════════════════
  # GENERATION (x10)
  # ══════════════════════════════════════════════
  - id: transmute-ad-batch
    name: "Transmute 10 Ads"
    repeat: "For each ad (1 through 10)"
    per_iteration:

      step_1:
        name: "Load Reference Invisible Structure"
        action: |
          Read this ad's assigned reference from the mapping table.
          Load the COMPLETE phrase-by-phrase invisible structure of that reference
          from the synthesis brief. Every line, every emotional job.

          This is the map you will follow. Line by line.

      step_2:
        name: "Activate Brain Combination"
        action: |
          Activate the brain combination assigned in the mapping table.
          The lead brain sets the voice and style.
          The support brain adds texture and technique.

      step_3:
        name: "Write Hook (Transmuted)"
        action: |
          Write the opening hook following the SAME emotional job as the reference hook.

          RULE: Vary the EXPRESSION, not the JOB.
          - If the reference hook uses authority ("I'm a doctor"), the transmuted hook
            also uses authority but with different words ("I've treated over three
            thousand diabetics in my career")
          - If the reference hook uses a conditional filter ("If you have type 2..."),
            the transmuted hook also uses a conditional filter but phrased differently
          - If the reference hook uses anger, the transmuted hook also uses anger
          - If the reference hook uses curiosity, the transmuted hook also uses curiosity

          CRITICAL: Power words MUST appear in first 1-2 sentences. The hook must be
          different in WORDS from the reference, but the SAME in emotional effect on the
          listener. Write the hook in English (US) only, preceded by the literal label
          `**HOOK:**` on its own line.

      step_4:
        name: "Write Body (Transmuted, English-only, labeled **BODY:**)"
        action: |
          Write the body copy in English (US) only, preceded by the literal label `**BODY:**`
          on its own line. Follow the reference's invisible structure LINE BY LINE.

          FOR EVERY LINE of the reference:
          1. Identify the EMOTIONAL JOB of that line (from the synthesis brief decode)
          2. Write a NEW line that achieves the SAME job with DIFFERENT words
          3. Use the same FORMAT as the reference (if it's narrative, stay narrative)
          4. Keep similar pacing (if the reference uses short punchy sentences, do the same)

          HARD RULES:
          - Mechanism names come FROM the input references. Never invent. If the reference is
            PT-BR, translate literally to English (e.g., "parasita do pâncreas" → "pancreas parasite").
          - Slippery slide: every sentence compels the next
          - No filler, no throat-clearing, no fluff
          - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits). All other numbers spelled out as words.
          - ZERO em dashes in ad copy. Use periods or commas.
          - Length should track the reference loosely (soft guideline; no hard gate)

      step_5:
        name: "Write CTA (Transmuted, English-only, labeled **CTA:**)"
        action: |
          Write the CTA in English (US) only, preceded by the literal label `**CTA:**` on its
          own line. Follow the SAME pattern as the reference CTA.

          If the reference uses censorship urgency, the transmuted also uses censorship
          urgency but with different words.
          If the reference uses a deadline, the transmuted also uses a deadline.
          If the reference uses a soft invitation, the transmuted also uses a soft invitation.

          Same emotional job. Different expression. Default button label: "Learn More".

      step_6:
        name: "Cross-Batch Hook Check"
        action: |
          If previous transmute output files exist in output/{niche}/:
          - Read all previous output hooks
          - Verify this ad's hook uses a DIFFERENT APPROACH than any previous hook
            that was based on the same reference ad
          - Same emotional job is expected (it's the same reference), but the
            words and approach must be different enough to attract different audiences
          - If too similar: rewrite the hook with a fresh approach

      step_7:
        name: "Score"
        action: |
          Score this ad across 4 dimensions (1-10 each):

          HOOK:
          10 = Physically impossible to not keep listening
          1-3 = Weak, would get scrolled past

          CREDIBILITY:
          10 = Proof feels like reality, not persuasion
          1-3 = No credible proof

          CTA:
          10 = Not clicking feels like a loss
          1-3 = Confusing or weak

          ORIGINALITY:
          10 = Feels completely fresh despite following the same structure
          1-3 = Too close to the reference wording

          Include brief justification for each score.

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
      - Verify mechanism names trace back to the references (translated literally to English if reference was PT-BR)
      - Verify mechanism names come FROM references (never invented)
      - Verify each ad has hook + body + CTA (via the labels)
      - Verify no Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere
      - Verify no placeholder text or meta-commentary
      - Verify ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in all ad copy (scan for 0-9 characters in ad text)
      - Verify ZERO em dashes in all ad copy
      - Verify ZERO "lendo/reading" in ad copy (voiceover narration only)
      - STRUCTURE FIDELITY CHECK:
        - Each transmuted ad follows the same emotional block sequence as its reference
        - Each transmuted ad uses the same FORMAT as its reference
        - Each transmuted ad has similar length to its reference (+/- 20%)
      - CROSS-BATCH hook check: if previous outputs exist, verify hooks use different
        approaches than previous batches (same job is OK, same words are NOT)

  - id: aggregate-scores
    name: "Calculate Aggregate Scorecard"
    actions:
      - Average Hook scores across 10 ads
      - Average Credibility scores across 10 ads
      - Average CTA scores across 10 ads
      - Average Originality scores across 10 ads
      - Calculate overall average (/40)
      - Rank ads by total score
      - Identify top 3

  # ══════════════════════════════════════════════
  # OUTPUT
  # ══════════════════════════════════════════════
  - id: write-output
    name: "Write Output File"
    actions:
      - Generate timestamp: YYYYMMDD-HHmm format
      - Write to: output/{niche}/ad-copies-transmuted-{timestamp}.md
      - Include header noting this is a TRANSMUTED generation
      - Include REFERENCE MAPPING TABLE (which reference each ad follows + brain assignment)
      - Include all 10 ads with scorecards (4 dimensions)
      - Include aggregate scorecard
      - Include top 3 ranking
```
