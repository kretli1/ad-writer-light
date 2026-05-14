# multiply-pictures

Amplify visual and emotional pictures in ad copy by 10x.

```yaml
task:
  id: multiply-pictures
  name: "Picture Multiplier (Phase 3)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*pictures {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} provided, proceed immediately.
    - If not, list niches with existing ad output and ASK.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It edits that text by replacing generic pain/benefit descriptions
    with vivid, concrete, visual scenes. All existing content is PRESERVED.
    Phase 3 only touches the IMAGERY within the existing text.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (three labels **HOOK:** / **BODY:** / **CTA:**) or Format B
    (4 labeled hooks + Body + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A.
    - If Format B: amplify visual scenes in ALL 4 hooks + Body + CTA. All labeled sections preserved.
    - If Format A: amplify visual scenes across the **HOOK:** / **BODY:** / **CTA:** sections.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    REVISES the 10 ads from Phase 2 by amplifying every pain and benefit
    claim into vivid, concrete, visual scenes.
    Does NOT create new ads — edits the existing Phase 2 text.
    All sub-persona framing from Phase 2 is preserved.
    Only the imagery gets multiplied.

  source: |
    Direct response "copy-chief" technique.
    Core principle: Generic claims → Specific visual scenes.
    "Hair loss" → "spending hours combing hair to cover visible scalp"
    "Weak erections" → "making excuses to his wife after date nights"
    "High blood sugar" → "waking up at 3 AM drenched in sweat, afraid to check the meter"

  dependencies:
    - output/{niche}/ad-copies-*.md (Phase 1 or Phase 2 output)
    - data/{niche}/sub-personas.yaml (optional, for deeper pictures)
    - data/{niche}/synthesis-brief.md (optional, for avatar language)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"

  outputs:
    amplified_ads:
      file: "output/{niche}/ad-copies-pictured-{YYYYMMDD-HHmm}.md"

steps:

  # ══════════════════════════════════════════════
  # PHASE 3.0: LOAD SOURCE
  # ══════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    actions:
      - action: find_latest
        instruction: |
          Look for the most recent output in output/{niche}/:
          1. First try: ad-copies-upgraded-*.md (Phase 2 output)
          2. Fallback: ad-copies-*.md (Phase 1 output)
          Read the file completely.

      - action: load_optional
        files:
          - "data/{niche}/sub-personas.yaml — for Won't Tell / Can't Tell language"
          - "data/{niche}/synthesis-brief.md — for avatar composite and language patterns"
        purpose: "Enriches picture painting with real audience language"

      - action: log
        message: "Source loaded: {file}. {N} ads found."

  # ══════════════════════════════════════════════
  # PHASE 3.1: EXTRACT CLAIMS (per ad)
  # ══════════════════════════════════════════════
  - id: extract-claims
    name: "Extract Pain & Benefit Claims"
    repeat: "For each ad (1 through 10)"
    actions:
      - action: scan
        instruction: |
          Read the ad completely (English-only).
          Create two numbered lists:

          PAIN CLAIMS — Every statement that describes a problem, symptom,
          fear, frustration, or negative situation. Examples:
          - "Your blood sugar stays high"
          - "You take insulin every day"
          - "No doctor has told you"
          - "Your numbers won't come down"

          BENEFIT CLAIMS — Every statement that describes a result, improvement,
          transformation, or positive outcome. Examples:
          - "My blood sugar dropped from 237 to 92"
          - "For the first time in a decade, my doctor was speechless"
          - "I woke up without fear"

          Be exhaustive. Capture EVERY claim, even small ones.

  # ══════════════════════════════════════════════
  # PHASE 3.2: MULTIPLY PICTURES (per claim)
  # ══════════════════════════════════════════════
  - id: multiply-pictures
    name: "Multiply Pictures 10x"
    repeat: "For each claim in each ad"
    actions:
      - action: amplify
        instruction: |
          For each extracted claim, write an amplified version that is:

          1. VISUAL & CONCRETE
             Replace abstract descriptions with specific scenes the reader can SEE.
             - BAD: "Your blood sugar is high"
             - GOOD: "You wake up at 3 AM, sheets soaked, and the first thing you do
               is reach for the meter on the nightstand — already knowing the number
               will ruin your morning"

          2. SOCIALLY ANCHORED
             Show how the pain/benefit affects how OTHERS perceive the reader.
             Show impact on social situations, relationships, status.
             - BAD: "You'll feel more confident"
             - GOOD: "Your wife catches you smiling in the kitchen for no reason —
               and for the first time in years, she doesn't ask 'are you okay?'"

          3. VISCERALLY WORDED
             Use active, punchy verbs. Casual, conversational language.
             Short rhythmic sentences. Anglo-Saxon words over Latin-derived ones.
             - BAD: "The pharmaceutical industry attempted to suppress this information"
             - GOOD: "Big Pharma tried to bury this — three times"

          4. IDENTITY-CONNECTED (if sub-personas available)
             Connect the scene to the sub-persona's world.
             Use language from Won't Tell / Can't Tell layers.
             - GENERIC: "You feel frustrated with your medication"
             - PROVIDER: "You worked 60-hour weeks to give them everything — and now
               you can't even give yourself a morning without dread"
             - SPOUSE: "You check his meter while he sleeps. Again. Third time this week."

          RULES:
          - The amplified version must be CASUAL, like a friend talking to a friend
          - Short sentences. Rhythmic. Punchy.
          - NOT poetic. NOT flowery. NOT literary.
          - Reading level: 6th-8th grade
          - Must feel REAL, not written
          - English (US) only

  # ══════════════════════════════════════════════
  # PHASE 3.3: REBUILD ADS WITH PICTURES
  # ══════════════════════════════════════════════
  - id: rebuild-ads
    name: "Rebuild Ads with Amplified Pictures"
    repeat: "For each ad (1 through 10)"
    actions:
      - action: replace
        instruction: |
          Take the original ad and surgically replace each generic claim
          with its amplified version. Rules:

          1. KEEP the ad structure intact (Hook → Body → CTA) with labels preserved (Format A **HOOK:**/**BODY:**/**CTA:** OR Format B)
          2. KEEP mechanism names unchanged
          3. KEEP power words in hook
          4. KEEP English-only format — never introduce PT-BR
          5. REPLACE generic pain/benefit claims with pictured versions
          6. No hard word-count gate. Prioritize the 5-7 STRONGEST pictures if the ad becomes bloated.
          7. Ensure the "slippery slide" still works. Every sentence compels the next. Pictures must flow, not interrupt.
          8. ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits). All other numbers spelled out as words.
          9. ZERO em dashes in ad copy. Use periods or commas.

      - action: annotate
        instruction: |
          For each replaced claim, add a brief annotation:
          [PICTURE: generic → visual scene | type: pain/benefit | technique: visual/social/visceral]

  # ══════════════════════════════════════════════
  # PHASE 3.4: SCORE PICTURES
  # ══════════════════════════════════════════════
  - id: score-pictures
    name: "Score Picture Quality"
    repeat: "For each ad"
    actions:
      - action: score
        dimensions:
          visual_concreteness:
            scale: "1-10"
            criteria: |
              10 = Every claim paints a scene you can photograph. Zero abstraction.
              8-9 = Most claims are visual. 1-2 still somewhat generic.
              6-7 = Mix of visual and generic. Improvement visible but incomplete.
              4-5 = Mostly generic with occasional visual flashes.
              1-3 = Still abstract. Pictures not multiplied.

          emotional_punch:
            scale: "1-10"
            criteria: |
              10 = Reader feels physical response — gut tightens, eyes water, breath catches.
              8-9 = Strong emotional resonance. Most scenes hit hard.
              6-7 = Some emotional impact but could be sharper.
              4-5 = Mild emotional connection. Reads more than feels.
              1-3 = Flat. No emotional activation.

          social_proof_scenes:
            scale: "1-10"
            criteria: |
              10 = Multiple scenes show how others react (wife's eyes, doctor's surprise, kids noticing).
              8-9 = 2-3 strong social scenes woven in.
              6-7 = 1-2 social scenes present.
              4-5 = Social impact mentioned but not shown.
              1-3 = No social dimension.

          language_grade:
            scale: "1-10"
            criteria: |
              10 = Sounds like a friend at a bar. Short punchy sentences. Zero fluff.
              8-9 = Very conversational. Occasional literary slip.
              6-7 = Mostly casual but some stiff phrasing.
              4-5 = Reads like marketing copy, not conversation.
              1-3 = Formal, poetic, or robotic.

      - action: count_pictures
        instruction: |
          Count total pictures multiplied in this ad:
          - Pain pictures amplified: X
          - Benefit pictures amplified: X
          - Social scenes added: X
          - Total: X

  # ══════════════════════════════════════════════
  # PHASE 3.5: OUTPUT
  # ══════════════════════════════════════════════
  - id: write-output
    name: "Write Pictured Output"
    actions:
      - action: write
        file: "output/{niche}/ad-copies-pictured-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — Picture Multiplied
          ## Generated: {date}
          ## Source: {source_file}
          ## Technique: Pain & Benefit Picture Amplification (10x)

          ---

          ### Ad {N} (Pictured): {title}

          **Pictures Multiplied:** {total_count}
          **Pain Pictures:** {pain_count} | **Benefit Pictures:** {benefit_count} | **Social Scenes:** {social_count}

          {Ad text (English-only) preserving input format:
           - If Format A: **HOOK:** / **BODY:** / **CTA:** sections with amplified pictures
           - If Format B: all 4 hook slots + **Body:** + **CTA:** with amplified pictures in ALL sections}

          **Picture Scorecard:**
          | Dimension | Score |
          |-----------|-------|
          | Visual Concreteness | X/10 |
          | Emotional Punch | X/10 |
          | Social Proof Scenes | X/10 |
          | Language Grade | X/10 |
          | **Total** | **XX/40** |

          ---
          (repeat for all 10)

          ## Aggregate Picture Scorecard
          | Dimension | Average | Best Ad | Worst Ad |
          |-----------|---------|---------|----------|
          | Visual Concreteness | X.X | Ad N | Ad N |
          | Emotional Punch | X.X | Ad N | Ad N |
          | Social Proof Scenes | X.X | Ad N | Ad N |
          | Language Grade | X.X | Ad N | Ad N |

          ## Total Pictures Multiplied
          - Pain pictures: {total}
          - Benefit pictures: {total}
          - Social scenes: {total}
          - Grand total: {total}

      - action: log
        message: "PHASE 3 COMPLETE. {total} pictures multiplied across 10 ads."
```
