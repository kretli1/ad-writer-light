# inject-loops

Inject conversational rhythm, triplets, and open loops into ad copy.

```yaml
task:
  id: inject-loops
  name: "Rhythm & Loops Engine (Phase 4)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*loops {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} provided, proceed immediately.
    - If not, list niches with existing ad output and ASK.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It edits that text by injecting rhythm variance, momentum triplets,
    and conversational inflections. All existing content is PRESERVED.
    Phase 4 only touches CADENCE and FLOW of the existing text.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (three labels **HOOK:** / **BODY:** / **CTA:**) or Format B
    (4 labeled hooks + Body + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A.
    - If Format B: inject rhythm/triplets/inflections across ALL 4 hooks + Body + CTA. All labeled sections preserved.
    - If Format A: inject rhythm/triplets/inflections across the **HOOK:** / **BODY:** / **CTA:** sections.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    REVISES the 10 ads from Phase 3 by injecting conversational rhythm,
    momentum triplets, and open-loop inflections.
    Does NOT create new ads — edits the existing Phase 3 text.
    All sub-persona framing (Phase 2) and visual pictures (Phase 3) are preserved.
    Only the CADENCE and CONVERSATIONAL TEXTURE changes.

  source: |
    Direct response "copy-chief" rhythm technique.
    Three tools:
    1. RHYTHM — Mix short punchy sentences with longer flowing ones. Vary cadence.
    2. TRIPLETS — Series of 3 phrases that build momentum ("X. Y. And Z.")
    3. INFLECTIONS — Conversational open loops sprinkled (not stuffed) throughout.

  dependencies:
    - output/{niche}/ad-copies-*.md (any phase output)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"

  outputs:
    looped_ads:
      file: "output/{niche}/ad-copies-looped-{YYYYMMDD-HHmm}.md"

steps:

  # ══════════════════════════════════════════════
  # PHASE 4.0: LOAD SOURCE
  # ══════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    actions:
      - action: find_latest
        instruction: |
          Look for the most recent output in output/{niche}/:
          1. First try: ad-copies-pictured-*.md (Phase 3)
          2. Then try: ad-copies-upgraded-*.md (Phase 2)
          3. Fallback: ad-copies-*.md (Phase 1)
          Read completely.
      - action: log
        message: "Source loaded: {file}. {N} ads found."

  # ══════════════════════════════════════════════
  # PHASE 4.1: RHYTHM ANALYSIS (per ad)
  # ══════════════════════════════════════════════
  - id: rhythm-analysis
    name: "Analyze Current Rhythm"
    repeat: "For each ad (1 through 10)"
    actions:
      - action: diagnose
        instruction: |
          Read the ad (English-only) and diagnose:

          1. SENTENCE LENGTH VARIANCE
             - Count sentences. Note lengths (short <8 words, medium 8-20, long >20).
             - Flag monotone sections where 3+ consecutive sentences are same length.
             - Score current variance: 1-10 (1=all same length, 10=great variety)

          2. TRIPLET OPPORTUNITIES
             - Identify moments where 3 parallel ideas could build momentum.
             - Flag lists, sequences, or emotional builds that are currently flat.
             - Count potential triplet insertion points.

          3. INFLECTION OPPORTUNITIES
             - Identify transitions that feel abrupt or mechanical.
             - Flag moments where a conversational inflection would feel natural.
             - Count potential inflection points.
             - NOTE: Target 3-5 inflections per ad MAX. More = overdone.

          4. FLOW GAPS
             - Identify places where the reader might stop or lose momentum.
             - Flag "dead zones" where nothing pulls the reader forward.

  # ══════════════════════════════════════════════
  # PHASE 4.2: INJECT RHYTHM (per ad)
  # ══════════════════════════════════════════════
  - id: inject-rhythm
    name: "Inject Rhythm, Triplets & Loops"
    repeat: "For each ad (1 through 10)"
    per_iteration:

      step_1_rhythm:
        name: "Vary Sentence Cadence"
        action: |
          Break monotone sections into varied rhythm.

          TECHNIQUE — The Heartbeat Pattern:
          Long sentence that builds context and paints the scene.
          Short punch. Three words max.
          Medium bridge that connects.
          Another long one that develops.
          Gut punch. Two words.

          RULES:
          - Never 3+ consecutive sentences of same length
          - After a long sentence, follow with a short one (exhale)
          - After a short punch, let the next one breathe (inhale)
          - The rhythm should feel like BREATHING, not machine-gun fire
          - Break overly long sentences into 2-3 shorter ones where natural

          EXAMPLES:
          BEFORE: "I tried every solution on the market for 11 years and nothing worked
          and I woke up every morning dreading the same result again."
          AFTER: "Eleven years of trying everything. Same result every time. Every morning
          I'd check again. Already knowing the answer would crush me."

      step_2_triplets:
        name: "Insert Momentum Triplets"
        action: |
          Find 2-4 natural triplet opportunities per ad and insert them.

          TECHNIQUE — The Triplet Build:
          Three parallel phrases that escalate. Each one hits harder.
          The third one lands.

          PATTERNS:
          - Escalating: "Not just X. Not just Y. But Z."
          - Listing: "X. Y. And Z."
          - Building: "First X. Then Y. And finally Z."
          - Eliminating: "No X. No Y. No Z."
          - Contrasting: "They said X. They said Y. They never said Z."

          EXAMPLES:
          BEFORE: "I didn't change my diet or exercise or switch medications."
          AFTER: "No diet. No exercise. No new medication."

          BEFORE: "The recipe is simple and fast and you can make it at home."
          AFTER: "It's simple. It's fast. And you make it in your own kitchen."

          BEFORE: "I felt lighter, with more energy, and more confident."
          AFTER: "Lighter. Sharper. And for the first time in years — confident."

          RULES:
          - Max 2-4 triplets per ad (more = repetitive)
          - Third element should be the STRONGEST or the UNEXPECTED one
          - Triplets work best at emotional peaks and proof moments
          - All triplets written in English (US); natural US conversational rhythm

      step_3_inflections:
        name: "Sprinkle Conversational Inflections"
        action: |
          Add 3-5 conversational inflections per ad. NOT MORE.

          INFLECTION LIBRARY:
          - "Here's the thing."
          - "Guess what."
          - "Seriously."
          - "Look."
          - "Listen."
          - "To be honest..."
          - "Think about it."
          - "Now imagine this."
          - "Trust me."
          - "And the best part?"
          - "Can you believe that?"
          - "Wait."
          - "The craziest part is..."
          - "I'm not kidding."
          - "And you know what's even better?"
          - "Let me tell you."
          - "Check this out."
          - "Not only that."
          - "But here's the secret."
          - "No joke."
          - "Here's where it gets good."

          PLACEMENT RULES:
          - Before a reveal or surprise → "Guess what."
          - Before proof or results → "And the best part?"
          - Before the mechanism → "Here's the thing."
          - Before emotional peak → "I'm not kidding."
          - Before CTA → "Think about it."

          CRITICAL RULES:
          - MAX 3-5 per ad. Overdoing it kills authenticity.
          - Must feel NATURAL in context. If it sounds forced, cut it.
          - Vary the inflections — never repeat the same one in one ad.
          - Inflections are OPEN LOOPS — they create micro-curiosity that pulls forward.
          - All inflections written in English (US) — natural US conversational speech.

      step_4_transitions:
        name: "Smooth Transitions"
        action: |
          Add 2-3 transition phrases where the ad feels choppy between sections.

          TRANSITION LIBRARY:
          "Anyway...", "Plus...", "But look...", "Now...", "On top of that...", "Here's the thing...", "So...", "Meanwhile..."

          RULES:
          - Only add where the flow breaks. Don't force.
          - Transitions connect sections. Inflections create loops. Different tools.
          - Max 2-3 per ad.

  # ══════════════════════════════════════════════
  # PHASE 4.3: VALIDATE RHYTHM
  # ══════════════════════════════════════════════
  - id: validate-rhythm
    name: "Validate Rhythm Quality"
    repeat: "For each ad"
    actions:
      - action: validate
        checks:
          - "No 3+ consecutive sentences of same length"
          - "2-4 triplets present and natural"
          - "3-5 inflections present (NOT more)"
          - "2-3 transitions present (NOT more)"
          - "Still reads like a friend talking, not a script"
          - "Mechanism names unchanged"
          - "Power words still in hook"
          - "English-only output preserved (no PT-BR)"
          - "Input format preserved (Format A **HOOK:**/**BODY:**/**CTA:** OR Format B)"
          - "No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere"
          - "Ad length preserved (no minimum enforced)"
          - "No inflection repeated within same ad"
          - "ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy (all standalone numbers spelled out — medical acronyms like GLP-1, A1C, type 2 keep digits)"
          - "ZERO em dashes in ad copy (periods or commas only)"

      - action: read_aloud_test
        instruction: |
          Read the ad out loud (mentally). Does it flow like someone TALKING?
          - If any sentence trips the tongue → simplify
          - If any inflection sounds forced → remove it
          - If the rhythm feels monotone anywhere → re-vary
          - If it sounds like a robot trying to be casual → tone down

  # ══════════════════════════════════════════════
  # PHASE 4.4: SCORE LOOPS
  # ══════════════════════════════════════════════
  - id: score-loops
    name: "Score Rhythm & Loops"
    repeat: "For each ad"
    actions:
      - action: score
        dimensions:
          rhythm_variance:
            scale: "1-10"
            criteria: |
              10 = Every section breathes — short punches, long builds, perfect cadence.
              8-9 = Strong variance throughout. 1 monotone spot.
              6-7 = Noticeable improvement but some flat sections remain.
              4-5 = Minor rhythm changes. Still reads somewhat mechanical.
              1-3 = Monotone. All sentences roughly the same length.

          triplet_power:
            scale: "1-10"
            criteria: |
              10 = Every triplet lands — the third element hits like a hammer.
              8-9 = 3-4 strong triplets. Momentum clearly builds.
              6-7 = 2 good triplets, others feel forced.
              4-5 = 1 triplet present. Weak momentum.
              1-3 = No effective triplets.

          conversational_flow:
            scale: "1-10"
            criteria: |
              10 = Reads EXACTLY like a friend talking. Zero "marketing copy" feeling.
              8-9 = Very conversational. Inflections feel natural.
              6-7 = Mostly natural with 1-2 forced moments.
              4-5 = Inflections present but feel inserted, not organic.
              1-3 = Still reads like written copy, not speech.

          forward_pull:
            scale: "1-10"
            criteria: |
              10 = Impossible to stop reading. Every line creates micro-curiosity for the next.
              8-9 = Very strong pull. Reader barely pauses.
              6-7 = Good flow with 1-2 spots where momentum dips.
              4-5 = Reader could stop at several natural exit points.
              1-3 = No forward momentum. Easy to abandon.

      - action: count_injections
        instruction: |
          Count per ad:
          - Rhythm variations applied: X
          - Triplets inserted: X
          - Inflections added: X
          - Transitions added: X
          - Total injections: X

  # ══════════════════════════════════════════════
  # PHASE 4.5: OUTPUT
  # ══════════════════════════════════════════════
  - id: write-output
    name: "Write Looped Output"
    actions:
      - action: write
        file: "output/{niche}/ad-copies-looped-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — Rhythm & Loops Injected
          ## Generated: {date}
          ## Source: {source_file}
          ## Technique: Conversational Rhythm + Momentum Triplets + Open Loop Inflections

          ---

          ### Ad {N} (Looped): {title}

          **Injections:** {total} (Rhythm: {X} | Triplets: {X} | Inflections: {X} | Transitions: {X})

          {Ad text (English-only) preserving input format:
           - If Format A: **HOOK:** / **BODY:** / **CTA:** with rhythm, triplets, and inflections injected
           - If Format B: all 4 hook slots + **Body:** + **CTA:** with rhythm injected in ALL sections}

          **Rhythm Scorecard:**
          | Dimension | Score |
          |-----------|-------|
          | Rhythm Variance | X/10 |
          | Triplet Power | X/10 |
          | Conversational Flow | X/10 |
          | Forward Pull | X/10 |
          | **Total** | **XX/40** |

          ---
          (repeat for all 10)

          ## Aggregate Rhythm Scorecard
          | Dimension | Average | Best Ad | Worst Ad |
          |-----------|---------|---------|----------|
          ...

          ## Total Injections Summary
          - Rhythm variations: {total}
          - Triplets: {total}
          - Inflections: {total}
          - Transitions: {total}
          - Grand total: {total}

      - action: log
        message: "PHASE 4 COMPLETE. {total} rhythm injections across 10 ads."
```
