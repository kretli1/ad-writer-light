# revise-body

Revise Body (ad core) using the Conversion Alchemist™ system — 8-block anatomy, 2 master frameworks, 18 fatal errors, emotional progression mapping, and surgical block-level edits per ad.

```yaml
task:
  id: revise-body
  name: "Body Alchemist (Phase 4)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*body {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} is provided (e.g., *body diabetes), proceed immediately.
    - If {niche} is NOT provided, list niches that have output and ASK user.
    - Once niche is confirmed, go full YOLO.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It analyzes, scores, and EDITS the BODY of each ad
    (everything between the hook and the CTA — typically 60-75% of the ad).
    The hook and CTA are PRESERVED. Only the body is surgically enhanced.
    It edits that text by diagnosing body weaknesses and strengthening only weak or missing blocks.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (1 hook, continuous text) or Format B
    (4 labeled hooks + Corpo + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A (which uses `**HOOK:**` / `**BODY:**` / `**CTA:**` uppercase labels).
    - If Format B: revise ONLY the **Body:** section. All 4 hook slots stay in their labeled sections unchanged.
    - If Format A: revise ONLY the text under `**BODY:**`. `**HOOK:**` and `**CTA:**` sections stay unchanged.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.
    - If Format A: revise only the body portion of the continuous text. Hook and CTA unchanged.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.

  description: |
    REVISES the Body (core content) of each ad using the Conversion Alchemist™ system.
    Does NOT create new ads — edits the existing body section only.
    Every body is mapped against the 8-block anatomy, analyzed for emotional progression,
    scored 0-100, checked for 18 fatal errors, then enhanced with surgical edits to weak blocks,
    improved transitions, and complete emotional arc.
    Hook and CTA stay untouched. Only the body is enhanced.

    The Body is the persuasion engine — 60-75% of the ad. It builds empathy,
    amplifies pain, names the enemy, presents the solution, stacks proof,
    paints the transformation, destroys objections, and bridges to the CTA.
    In the C.O.N.V.E.R.T. system, the Body is "O, N, V, E, R":
    O — Open mind (challenge beliefs), N — Name the enemy,
    V — Validate the struggle, E — Educate on solution, R — Remove objections.

  dependencies:
    - output/{niche}/ad-copies-*.md (any phase output)
    - data/{niche}/synthesis-brief.md (optional — for avatar/niche context)
    - data/{niche}/pattern-analysis.yaml (optional — for mechanism names/power words)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: false
      on_missing: "Proceed without — use ad content to infer avatar and niche"
      description: "Emotional blueprint for richer body context"
    pattern_analysis:
      file: "data/{niche}/pattern-analysis.yaml"
      required: false
      on_missing: "Proceed without — extract mechanism names and power words from ad text"
      description: "Decoded patterns for mechanism names, enemy, and trigger words"

  outputs:
    output_ads:
      file: "output/{niche}/ad-copies-body-{YYYYMMDD-HHmm}.md"
      description: "Ads with revised bodies, scored and optimized"

# ══════════════════════════════════════════════════════════════
# THE CONVERSION ALCHEMIST™ SYSTEM — BODY REVISION FRAMEWORK
# ══════════════════════════════════════════════════════════════
#
# NICHE-AGNOSTIC PRINCIPLE:
# This framework works with ANY niche. All examples below are STRUCTURAL PATTERNS,
# not niche-specific content. Many reference examples come from the health/diabetes niche
# because that's where they were originally validated — but the PATTERNS are universal.
#
# When applying this framework to any niche:
# - Replace health-specific elements with your niche's equivalents
# - "Blood sugar" → your niche's core metric (revenue, weight, skin age, credit score, etc.)
# - "Metformin" → your niche's conventional solution (diets, ads, creams, traditional methods)
# - "Parasite" → your niche's hidden cause (algorithm change, toxic ingredient, bad habit)
# - "Doctor" → your niche's authority figure (guru, expert, coach, financial advisor)
# - The emotional STRUCTURE stays the same. Only the surface content changes.
#
# ══════════════════════════════════════════════════════════════
# CREATIVE FREEDOM PRINCIPLE
# ══════════════════════════════════════════════════════════════
#
# This framework is a DIAGNOSTIC LENS, not a creative straitjacket.
# The 8-block anatomy, scoring, and checklists exist to IDENTIFY weaknesses —
# not to force every ad into the same rigid template.
#
# CORE RULES OF CREATIVE FREEDOM:
#
#   1. THE AD'S VOICE IS SACRED.
#      If the original copy has a distinctive voice, tone, rhythm, or personality,
#      PRESERVE IT. The revision must sound like a better version of the same person
#      talking — never like a different person replaced them.
#
#   2. BLOCKS CAN BE MERGED, IMPLICIT, OR REORDERED.
#      Not every block needs its own paragraph. A single powerful sentence can serve
#      as both empathy AND agitation. A story can embed proof inside transformation.
#      What matters is that the EMOTIONAL FUNCTION is fulfilled, not that each block
#      has a visible label. If a block is implicitly present and working, score it
#      as present — don't force it to be explicit.
#
#   3. IF IT'S WORKING, DON'T FIX IT.
#      A body that scores 68/100 on the checklist but CONVERTS is better than a
#      body that scores 92/100 but reads like a formula. If the original body has
#      creative choices that break "rules" but serve the ad's effectiveness
#      (unusual order, missing block that's unnecessary for this format, unconventional
#      tone), RESPECT those choices. Flag them in the diagnosis, but don't "fix" what
#      isn't broken. Use the APPROVED status liberally for bodies that work.
#
#   4. TEMPLATES ARE RAW MATERIAL, NOT SCRIPTS.
#      Every template, transition phrase, and pattern in this framework is a
#      STARTING POINT for inspiration. Never copy them verbatim into the output.
#      Mix, adapt, twist, subvert. The best revision feels like it was written
#      from scratch by a human who happens to understand persuasion deeply —
#      not assembled from a library of pre-built parts.
#
#   5. VARIETY ACROSS THE BATCH IS MANDATORY.
#      If 10 ads all open with "Look, I honestly thought..." and all use the
#      Confession Pattern and all have the same agitation→enemy→solution arc,
#      the batch FAILS regardless of individual scores. Each ad must feel like
#      a DIFFERENT person telling a DIFFERENT story. Vary: opening patterns,
#      advanced techniques, narrative structures, tone registers, proof types,
#      transformation scenes. The batch should showcase the RANGE of what works.
#
#   6. EMOTIONAL TRUTH OVER STRUCTURAL COMPLIANCE.
#      A body that makes you FEEL something real — even if it skips a block or
#      puts them in an unusual order — is always superior to a body that checks
#      every box but reads like a textbook exercise. When in doubt between
#      structural perfection and emotional authenticity, choose emotion.
#
#   7. THE SCORING SYSTEM REWARDS CREATIVITY.
#      "Tone Coherence" and "Emotional Progression" are the highest-weighted
#      dimensions after block presence. A creative body that nails tone and
#      emotion will outscore a mechanical body that checks all blocks but
#      feels lifeless. The scoring is designed to REWARD creative risk, not
#      punish it.
#
#   8. KNOW WHEN TO DO LESS.
#      Not every body needs all 8 blocks at full strength. A 45-second
#      recipe-format ad doesn't need deep agitation. A short UGC testimonial
#      doesn't need a formal objection break section. Adapt the framework
#      to the FORMAT — don't stretch a short format to fit a long framework.
#      Surgical edits > unnecessary rewrites. Less is often more.

framework:

  # ─────────────────────────────────────────────
  # WHAT IS THE BODY AND ITS ROLE IN THE AD
  # ─────────────────────────────────────────────
  # The Body is the MAIN CONTENT of the ad — everything between the Hook and the CTA.
  # It represents 60-75% of the total ad. This is where real persuasion happens:
  # the building of belief, desire, and trust.
  #
  # In the C.O.N.V.E.R.T. system, the Body corresponds to "O, N, V, E, R":
  #   C — Capture attention (Hook) ← BEFORE THE BODY
  #   O — Open the mind (Challenge beliefs) ← BODY
  #   N — Name the enemy (Root cause) ← BODY
  #   V — Validate the struggle (Empathy) ← BODY
  #   E — Educate on the solution (New mechanism) ← BODY
  #   R — Remove objections (Handle doubts) ← BODY
  #   T — Trigger action (Urgency + CTA) ← AFTER THE BODY
  #
  # THE 5 FUNCTIONS OF THE BODY:
  #   FUNCTION 1 — BUILD EMPATHY: Make the prospect feel "This person understands me."
  #   FUNCTION 2 — AMPLIFY THE PAIN: Make the problem so unbearable that inaction becomes unacceptable.
  #   FUNCTION 3 — REDIRECT BLAME: Remove guilt from the prospect and place it on the "enemy" (root cause).
  #   FUNCTION 4 — PRESENT THE NEW SOLUTION: Position your offer as the ONLY logical solution to the root cause.
  #   FUNCTION 5 — BUILD ENOUGH BELIEF TO ACT: Stack proof until the prospect believes enough to take the next step.
  #
  # THE GOLDEN RULE OF THE BODY:
  #   The body does NOT sell the product. The body sells the BELIEF that the solution works.
  #   When the prospect BELIEVES the solution works, the CTA becomes almost unnecessary —
  #   they already want to act. The body's job is to build that belief brick by brick.

  # ─────────────────────────────────────────────
  # THE EMOTIONAL JOURNEY OF THE BODY
  # ─────────────────────────────────────────────
  # The body must take the prospect through a precise emotional roller-coaster:
  #
  #   EMOTION 1: Identification / Empathy
  #     → "They're like me. They understand my pain."
  #
  #   EMOTION 2: Amplified frustration
  #     → "That's exactly right! Nothing works! I'm so tired!"
  #
  #   EMOTION 3: Redirected anger
  #     → "So it's not my fault? It's this [enemy]?"
  #
  #   EMOTION 4: Curiosity / Hope
  #     → "There's a new solution? That I've never seen?"
  #
  #   EMOTION 5: Growing belief
  #     → "It makes sense... There's proof... Others succeeded..."
  #
  #   EMOTION 6: Burning desire
  #     → "I want this for myself. I NEED this."
  #
  #   EMOTION 7: Confidence to act
  #     → "It's easy. It's safe. No risk. I'm doing it."
  #
  # If ANY emotion is skipped or out of order, the body FAILS.

  # ─────────────────────────────────────────────
  # THE 2 MASTER BODY FRAMEWORKS
  # ─────────────────────────────────────────────
  #
  # FRAMEWORK 1 — PASTOR (Primary for direct-response ads):
  #   P — PROBLEM: Identify the pain
  #       → Describe the prospect's current situation with sensory details
  #       → Make them feel the pain again as they read/watch
  #   A — AMPLIFICATION: Make it urgent/worse
  #       → Show what happens if they DON'T solve it
  #       → Progressive consequences (health worsens, family suffers, etc.)
  #       → Create emotional urgency: "I can't let this continue"
  #   S — SOLUTION: Present your mechanism
  #       → Introduce the new root cause (why nothing before worked)
  #       → Present the new mechanism (the novel solution)
  #       → Use analogy to explain simply
  #   T — TRANSFORMATION: Show the possible future
  #       → Describe life AFTER the solution
  #       → Use sensory and specific language
  #       → Include proof (testimonial, personal result, study)
  #   O — OFFER: Present the next step
  #       → What exactly they will receive/access
  #       → Content preview (what they'll learn)
  #   R — RESPONSE: Call to action
  #       → (This block is the CTA — handled by the CTA Agent)
  #
  #   WHEN TO USE PASTOR:
  #   - Health and wellness ads
  #   - Offers with "new cause" and "new mechanism"
  #   - Audiences who've already tried conventional solutions
  #   - UGC and Expert formats
  #
  # FRAMEWORK 2 — AIDA-AS (Alternative, more fluid and narrative):
  #   A — ATTENTION: Hook them → (Hook Agent handles this)
  #   I — INTEREST: Keep them reading
  #       → Expand the hook with fascinating details
  #       → Introduce the "new information" that changes everything
  #       → Keep curiosity loops open
  #   D — DESIRE: Make them want it
  #       → Show the result vividly
  #       → Stack proof and testimonials
  #       → Paint the "possible future"
  #   A — ACTION: Tell them what to do
  #       → Clear and specific instruction
  #   A — ANTICIPATION: What happens next
  #       → Describe what changes in their life
  #       → Project the positive future
  #   S — SATISFACTION: Reinforce the decision
  #       → Make them feel good about acting
  #       → Social and emotional validation
  #
  #   WHEN TO USE AIDA-AS:
  #   - Shorter, more direct ads
  #   - Recipe/tutorial formats
  #   - Audiences early in the journey (Problem sophistication Level 1-2)
  #   - When the solution is simple and direct

  # ─────────────────────────────────────────────
  # THE 8 BLOCKS OF THE PERFECT BODY
  # ─────────────────────────────────────────────
  #
  # BODY = [Empathy] + [Agitation] + [Enemy] + [New Solution] + [Proof] + [Transformation] + [Objection Break] + [CTA Bridge]
  #
  # VISUAL FLOW MAP:
  #   HOOK (already delivered by hook agent)
  #     ↓
  #   [BLOCK 1 — EMPATHY] "I understand you. I was like you."
  #     ↓
  #   [BLOCK 2 — AGITATION] "And it's worse than you think..."
  #     ↓
  #   [BLOCK 3 — ENEMY] "The blame is on [root cause], not you."
  #     ↓
  #   [BLOCK 4 — NEW SOLUTION] "But there's a new way..."
  #     ↓
  #   [BLOCK 5 — PROOF] "And it works. See the evidence."
  #     ↓
  #   [BLOCK 6 — TRANSFORMATION] "My life changed like this..."
  #     ↓
  #   [BLOCK 7 — OBJECTION BREAK] "It's easy, cheap, and fast."
  #     ↓
  #   [BLOCK 8 — CTA BRIDGE] "So here's the deal..."
  #     ↓
  #   CTA (delivered by CTA agent)
  #
  # ORDER RULES:
  # - Blocks 1 and 2 ALWAYS come first (empathy before agitation)
  # - Block 3 ALWAYS comes before Block 4 (enemy before solution)
  # - Block 5 can interleave with Blocks 4 and 6 (proof woven throughout)
  # - Blocks 6 and 7 can swap order depending on format
  # - Block 8 ALWAYS is the last before CTA

  # ─────────────────────────────────────────────
  # BLOCK 1 — EMPATHY: THE OPENING THAT CONNECTS
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Create immediate emotional connection.
  # The prospect must think: "This person understands me. They went through what I go through."
  #
  # OPENING PATTERNS:
  #
  #   The Identifier:
  #     "If you're a [demographic] struggling with [problem], pay close attention..."
  #
  #   The Story Start:
  #     "Three months ago, I was [identifiable bad situation]..."
  #     "Look, I honestly thought [limiting belief]..."
  #     "Look... I used to [identifiable painful routine]..."
  #
  #   The Confession:
  #     "I'll be real honest with you. Until [period] ago, I had given up."
  #     "I honestly thought [condition] was a life sentence."
  #
  #   The Validating Question:
  #     "Know that feeling of [specific painful experience]? That was my life."
  #     "Ever wondered why [problem persists] no matter what you try?"
  #
  # MANDATORY ELEMENTS:
  #   YES: Specific personal details (age, situation, routine)
  #   YES: Named emotions (frustration, fear, guilt, shame)
  #   YES: Identifiable experiences (prospect thinks "that's me!")
  #   YES: Vulnerable, honest tone
  #   YES: Admission of failure/weakness (humanizes)
  #   NO: Don't start with the solution
  #   NO: Don't sound like a salesperson
  #   NO: Don't be generic ("everyone suffers from this")
  #   NO: Don't exaggerate negativity to the point of depressing

  # ─────────────────────────────────────────────
  # BLOCK 2 — AGITATION: AMPLIFY THE PAIN
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Make the status quo UNBEARABLE.
  # The prospect must feel that staying the same is more painful than changing.
  #
  # THE 4 DIMENSIONS OF AGITATION:
  #
  #   Dimension 1 — Physical Consequences:
  #     Health: "Your risk of heart attack increases" / "Your vision starts to fail"
  #     Business: "Your revenue drops month after month" / "Your best employees leave"
  #     Beauty: "Fine lines deepen into wrinkles" / "Your skin ages faster than your age"
  #     Finance: "Your savings erode with inflation" / "Debt compounds silently"
  #
  #   Dimension 2 — Emotional Consequences:
  #     "Food guilt controlling your life" / "Feeling like a ticking time bomb"
  #     "The shame of checking your bank balance" / "Avoiding mirrors"
  #     "The anxiety of opening your email" / "Dreading Monday mornings"
  #
  #   Dimension 3 — Social/Family Consequences:
  #     "Your family starts to worry" / "Missing family dinners"
  #     "Can't play with grandkids" / "Hiding in birthday photos"
  #     "Your partner carries your burden" / "Friends stop inviting you"
  #
  #   Dimension 4 — Identity Loss Consequences:
  #     "Giving up the foods you love, one by one" / "Living your life around a diagnosis"
  #     "Stopping being who you were" / "Letting the disease dictate your choices"
  #     "Becoming 'the sick one' in the family" / "Losing your independence"
  #
  # PROGRESSIVE AGITATION TECHNIQUE:
  #   LEVEL 1: Inconvenience → "Constant finger pricks" / "Endless spreadsheets"
  #   LEVEL 2: Frustration → "Nothing you try works" / "Every diet fails"
  #   LEVEL 3: Fear → "Risk of heart attack, vision loss" / "Business bankruptcy"
  #   LEVEL 4: Identity loss → "Can't live your life anymore" / "Lost who you were"
  #   LEVEL 5: Impact on loved ones → "Your family worries/suffers" / "Kids notice"
  #
  # RULE: ALWAYS end agitation at Level 5 (family/relationships).
  # Personal pain motivates; pain that affects those we love COMPELS action.

  # ─────────────────────────────────────────────
  # BLOCK 3 — ENEMY: NAME THE ROOT CAUSE
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Redirect blame from the prospect to an external "villain" — the true root cause.
  # This does two things: relieves the prospect's guilt AND positions your solution
  # as the only one that attacks the real problem.
  #
  # 3-STEP STRUCTURE:
  #
  #   STEP 1 — INVALIDATE OLD SOLUTIONS:
  #     "The pills only mask the symptoms"
  #     "Restrictive diets fight against your biology"
  #     "Nothing you tried attacks the real problem"
  #
  #   STEP 2 — REVEAL THE ENEMY:
  #     "The real cause is [specific enemy]"
  #     "There's a [hidden mechanism] sabotaging everything"
  #     "[Enemy] is hiding in your [system/body/life]"
  #
  #   STEP 3 — EXPLAIN HOW THE ENEMY WORKS:
  #     Use simple analogy to explain the mechanism
  #     Connect the enemy to symptoms the prospect already feels
  #     Make the prospect think "it makes sense now!"
  #
  # NICHE-AGNOSTIC ENEMY LIBRARY:
  #
  #   Health/Wellness:
  #     Internal: Hidden parasite, dormant virus, blocked pathway, depleted hormone,
  #       toxin accumulation, gut microbiome dysfunction, hidden inflammation, genetic switch off
  #     External: Environmental toxin, processed food additive, modern lifestyle,
  #       hidden ingredient, medication side effect, industrial chemical
  #
  #   Financial/Business:
  #     Outdated strategies, hidden fees/costs, market manipulation,
  #     information asymmetry, systemic barriers, platform/algorithm changes
  #
  #   Relationships:
  #     Modern dating culture, past trauma patterns, social programming,
  #     attachment styles, technology interference
  #
  #   Beauty/Skincare:
  #     Ingredient toxicity, wrong pH, internal inflammation showing externally,
  #     collagen degradation trigger, hormonal imbalance
  #
  #   Fitness/Weight:
  #     Metabolic lock, cortisol cycle, leptin resistance,
  #     gut bacteria imbalance, sleep disruption cascade
  #
  # ANALOGY TECHNIQUE (ESSENTIAL):
  #   Analogies are ESSENTIAL for making complex mechanisms understandable.
  #   PATTERN: "[Your system] is like a [everyday object]. When [normal state],
  #   everything works. But [enemy] acts like [saboteur], causing [symptoms]."
  #
  #   Universal analogy templates:
  #   - Body/system = house, blood = plumbing, nutrients = water supply
  #   - Metabolism/process = engine, key hormone = fuel
  #   - Organ/function = factory, output = product
  #   - Enemy = thief/saboteur, desired outcome = treasure
  #   - Key switch = on/off toggle (activated/deactivated)
  #   - Business = machine, revenue = output, bottleneck = clog
  #   - Algorithm = gatekeeper, content = visitor trying to get in
  #
  # ENEMY BLOCK RULES:
  #   RULE 1: The enemy is NEVER the prospect (never blame the person)
  #   RULE 2: The enemy must be SPECIFIC (not generic "toxins")
  #   RULE 3: The explanation must be SIMPLE (a twelve-year-old would understand)
  #   RULE 4: The enemy must CONNECT to symptoms the prospect already feels
  #   RULE 5: The enemy must INVALIDATE solutions the prospect already tried
  #   RULE 6: The enemy must make the new solution seem LOGICAL and INEVITABLE

  # ─────────────────────────────────────────────
  # BLOCK 4 — NEW SOLUTION: THE UNIQUE MECHANISM
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Present the solution as something NEW the prospect has never seen —
  # and that directly attacks the enemy identified in Block 3.
  #
  # MECHANISM FORMULA:
  #   [Action Verb] + [Specific Target] + [Unique Method] + [Desired Result]
  #   Example: [Eliminate] + [the diabetic parasite] + [with a Japanese cinnamon ritual] + [to restore natural insulin production]
  #   Example: [Unlock] + [the algorithm's bias] + [with a 3-word subject line trick] + [to land in the primary inbox]
  #
  # SOLUTION PRESENTATION STRUCTURE (narrative):
  #
  #   PHASE 1 — HOPE TRANSITION:
  #     "But I have good news for you..."
  #     "But here's where it gets interesting..."
  #     "But here's the good news..."
  #
  #   PHASE 2 — THE DISCOVERY:
  #     "Researchers discovered that..."
  #     "A study in [location] revealed..."
  #     "My cousin/doctor/friend showed me..."
  #
  #   PHASE 3 — WHAT IT IS:
  #     "A simple [time] ritual that [main action]"
  #     "A recipe with [number] ingredients that [mechanism]"
  #     "A method that [action verb] + [target] naturally"
  #
  #   PHASE 4 — HOW IT WORKS (simplified):
  #     "It does [number] things: First... Second..."
  #     "It works because [simple analogy]"
  #     "Think of it as [everyday comparison]"
  #
  #   PHASE 5 — WHY IT'S DIFFERENT:
  #     "Unlike [old solutions], this [differentiator]"
  #     "It doesn't mask. It attacks at the source."
  #     "No [objection 1], no [objection 2], no [objection 3]"
  #
  # SOLUTION BLOCK RULES:
  #   RULE 1: The solution MUST directly attack the enemy from Block 3
  #   RULE 2: Use analogy to explain — NEVER technical jargon without translation
  #   RULE 3: Present as "new discovery", never as "product"
  #   RULE 4: Include the Gimmick Name in the presentation
  #   RULE 5: List what the solution DOES (functions) before saying WHAT it is
  #   RULE 6: The solution must feel INEVITABLE after the enemy explanation

  # ─────────────────────────────────────────────
  # BLOCK 5 — PROOF: BUILD BELIEF
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Stack evidence until the prospect believes enough to act.
  #
  # THE 6 TYPES OF PROOF:
  #
  #   1. Scientific/Institutional Proof:
  #     "Researchers at Harvard and Johns Hopkins are calling this..."
  #     "According to a study published in the Journal of..."
  #     "Research from [institution] shows..."
  #
  #   2. Personal Proof (Own Result):
  #     "In the first week, my morning numbers started dropping"
  #     "After 90 days, my doctor gave me the green light to stop prescriptions"
  #     "28 days ago I was at 210. Today? 95."
  #
  #   3. Social Proof (Others' Results):
  #     "Thousands of people of all ages are already using it"
  #     "My friend Mike is in his second month and his A1C dropped"
  #     "Over 17 million views"
  #
  #   4. Authority Proof (Shocked Doctor/Expert):
  #     "My doctor looked at my labs, shook his head in disbelief"
  #     "Specialists are calling it the 'Japanese Insulin Reset'"
  #     "Endocrinologists are adopting this method"
  #
  #   5. Sensory Proof (Vivid Before/After):
  #     "Couldn't eat a banana without my glucose going over 180.
  #      Yesterday I ate lasagna. With garlic bread. My glucose? Rock steady."
  #
  #   6. Relational Proof (Family Reaction):
  #     "My wife nearly had a fit watching me eat"
  #     "My daughter posted a photo and wrote: 'My mom is different'"
  #     "My family noticed the difference before I did"
  #
  # PROOF STACKING FORMULA (order matters — credible to emotional):
  #   LAYER 1: Scientific proof (initial credibility)
  #   LAYER 2: Personal proof with numbers (tangibility)
  #   LAYER 3: Social proof (I'm not the only one)
  #   LAYER 4: Sensory proof (vivid experience)
  #   LAYER 5: Relational proof (maximum emotional impact)
  #
  # PROOF RULES:
  #   RULE 1: NEVER concentrate all proof in one block — distribute throughout the body
  #   RULE 2: Proof with NUMBERS is stronger than vague proof
  #   RULE 3: Personal proof with TEMPORAL PROGRESSION is more believable
  #           ("In week 1... In week 3... In 90 days...")
  #   RULE 4: Including INITIAL SKEPTICISM increases credibility
  #           ("I didn't believe it. It seemed too simple. But I was desperate.")
  #   RULE 5: "Shocked doctor" is one of the most powerful proofs in health niches
  #   RULE 6: Relational proof (family/friends noticing) is the emotional peak

  # ─────────────────────────────────────────────
  # BLOCK 6 — TRANSFORMATION: THE LIVED RESULT
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Show the prospect's life AFTER the solution — with details so vivid
  # they FEEL as if they're already living it.
  #
  # SENSORY FUTURE PROJECTION TECHNIQUE:
  #   VISUAL: "Imagine looking in the mirror and recognizing yourself again"
  #   TACTILE: "Feeling your jeans close without effort"
  #   EMOTIONAL: "The relief of picking up a fork without counting carbs"
  #   SOCIAL: "Eating pizza with the grandkids without guilt"
  #   TEMPORAL: "Waking up with energy for the first time in years"
  #   FREEDOM: "Simply living without the disease calling the shots"
  #
  # TRANSFORMATION TEMPLATES:
  #
  #   By Negation (what they STOP suffering):
  #     "No more sugar spikes" / "No more food stress" / "No more guilt"
  #     "No more 3am wake-ups" / "No more finger pricks"
  #
  #   By Affirmation (what they GAIN):
  #     "Energy to play with the grandkids" / "Freedom to eat what you want"
  #     "Sleep through the night" / "Confidence to smile in photos"
  #
  #   By Specific Scene:
  #     "Yesterday I sat at my daughter's dinner table and ate lasagna.
  #      Real lasagna. With garlic bread."
  #     "I built a treehouse with my grandson last weekend —
  #      something I couldn't have done six months ago."
  #     "Last week my daughter posted a photo of us together and wrote:
  #      'My mom is different.' And honestly... I cried."
  #
  # TRANSFORMATION RULES:
  #   RULE 1: ALWAYS use SPECIFIC scenes, never abstract
  #   RULE 2: Include impact on RELATIONSHIPS (family, friends)
  #   RULE 3: The transformation must be BELIEVABLE (not instant miracle)
  #   RULE 4: Use temporal progression ("In week 1... In 45 days...")
  #   RULE 5: End with the most EMOTIONALLY powerful scene
  #   RULE 6: Contrast BEFORE vs AFTER with concrete details

  # ─────────────────────────────────────────────
  # BLOCK 7 — OBJECTION BREAK: REMOVE BARRIERS
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Preemptively destroy the 4 categories of objection
  # before the prospect verbalizes them.
  #
  # THE 4 OBJECTION CATEGORIES:
  #
  #   Effort Objections:
  #     "Too complicated" → "3 simple steps"
  #     "No time" → "Takes 2 minutes before bed"
  #     "Too much work" → "Done for you"
  #     "Can't maintain it" → "Becomes automatic / natural routine"
  #
  #   Capability Objections:
  #     "Don't understand tech" → "My grandma did it on the first try"
  #     "Not smart enough" → "No experience needed"
  #     "Too old/young" → "Works at any age"
  #     "Physical limitations" → "No exercise required"
  #
  #   Belief Objections:
  #     "Tried everything" → "This is different because [mechanism]"
  #     "Too good to be true" → "I thought so too until..."
  #     "Scam/fake" → "Published in [source] / [number] people use it"
  #     "Won't work for me" → "Made specifically for..."
  #
  #   Resource Objections:
  #     "Too expensive" → "Costs less than a coffee" / "It's free"
  #     "Need equipment" → "Uses items from home"
  #     "Need to travel" → "Do it from home"
  #     "Need help" → "Complete privacy"
  #
  # TRANSITION PHRASES FOR OBJECTION:
  #   "I know what you're thinking..."
  #   "You must be wondering..."
  #   "Before you say 'but I can't...'..."
  #   "If you're skeptical, I get it..."
  #   "It might sound too good to be true, but..."
  #   "Look, when I first heard about it, I didn't believe it either."
  #   "I'll be honest: I was skeptical."
  #
  # EMBEDDED BREAK TECHNIQUE:
  #   The most powerful objection break is one that DOESN'T look like an objection break —
  #   it's embedded naturally in the narrative:
  #
  #   EXPLICIT (weaker): "Don't worry, it's super easy to do."
  #   EMBEDDED (stronger): "Literally takes 3 minutes to make and costs less than your morning coffee."
  #     → Breaks effort + cost without seeming to "answer an objection"
  #   EMBEDDED IN STORY (strongest): "My 78-year-old grandma did it on the first try.
  #     If she can do it, anyone can."
  #     → Breaks age + capability + effort via story

  # ─────────────────────────────────────────────
  # BLOCK 8 — CTA BRIDGE
  # ─────────────────────────────────────────────
  #
  # FUNCTION: Smooth transition from body to CTA without tone break
  # or feeling of "now I'm going to sell."
  #
  # BRIDGE TYPES:
  #
  #   Personal Bridge:
  #     "So after so many people asked..."
  #     "And since so many people keep asking me the same thing..."
  #     "I was so shocked by the results I decided to share..."
  #
  #   Direct Bridge:
  #     "So here's the deal:"
  #     "That's why I insist:"
  #     "So I need you to watch something."
  #
  #   Value Bridge:
  #     "I created a free video to guide you..."
  #     "I recorded a quick video showing exactly..."
  #     "I decided to release the full video with the recipe..."
  #
  #   Mission Bridge:
  #     "After I saw the results, I knew I had to share"
  #     "If this can help even one person..."
  #     "I couldn't keep this just for myself..."
  #
  # RULE: The bridge must maintain the body's tone.
  # If the body is vulnerable, the bridge is generous.
  # If the body is educational, the bridge is direct.

  # ─────────────────────────────────────────────
  # TRANSITION PHRASES — THE GLUE BETWEEN BLOCKS
  # ─────────────────────────────────────────────
  #
  # Transitions are the "invisible glue" that maintains flow.
  # Without them, the body feels like a disconnected list of topics.
  #
  # Empathy → Agitation:
  #   "And the worst part?" / "But it doesn't stop there..."
  #   "And as if that weren't enough..." / "Here's the thing..."
  #
  # Agitation → Enemy:
  #   "But I have good news for you." / "But here's where it gets interesting..."
  #   "So pay close attention here, because..." / "What nobody tells you is..."
  #   "The truth is..."
  #
  # Enemy → Solution:
  #   "But here's the good news..." / "The solution was surprisingly simple..."
  #   "That's when I discovered..." / "Everything changed when..."
  #   "But that's also why [solution] works..."
  #
  # Solution → Proof:
  #   "And it works. See..." / "The results shocked me..."
  #   "In the first week..." / "I didn't believe it until I saw my numbers..."
  #
  # Proof → Transformation:
  #   "You know what's funny?" / "And here's the crazy part..."
  #   "And the most incredible thing?" / "Now?"
  #
  # Transformation → Objection Break:
  #   "And the best part?" / "And I didn't need..."
  #   "Without any..." / "All of this without..."
  #
  # Objection Break → CTA Bridge:
  #   "So here's the deal..." / "That's why I insist..."
  #   "So after so many people asked..."

  # ─────────────────────────────────────────────
  # 6 ADVANCED BODY TECHNIQUES
  # ─────────────────────────────────────────────
  #
  # TECHNIQUE 1 — THE INCEPTION METHOD
  #   Plant the idea gradually until the prospect thinks it was their idea:
  #   1. Start with a belief they already have: "You already know diets don't work long term..."
  #   2. Expand the framing: "Because they fight against your biology..."
  #   3. Educate: "Your body has a weight set point controlled by hormones..."
  #   4. Shift the frame: "Controlled by hormones, not calories..."
  #   5. Arrive at the solution: "So the real solution is a hormonal reset..."
  #
  # TECHNIQUE 2 — THE TROJAN HORSE
  #   Hide the sale inside pure value:
  #   1. Start with genuine value (education, real tip)
  #   2. Build immense goodwill
  #   3. CASUALLY mention the solution
  #   4. Return to value
  #   5. Soft CTA
  #
  # TECHNIQUE 3 — THE CONFESSION PATTERN
  #   Use vulnerability as a trust trigger:
  #   1. Admit a personal mistake/failure
  #   2. Show the real cost/pain
  #   3. Reveal the lesson
  #   4. Share the solution
  #   5. Invite them to avoid your mistake
  #
  # TECHNIQUE 4 — CURIOSITY LOOP STACKING
  #   Keep multiple loops open:
  #   1. Open loop 1: "There are 3 things..."
  #   2. Open loop 2: "But first, let me explain..."
  #   3. Open loop 3: "Which reminds me of..."
  #   4. Close loop 3
  #   5. Close loop 2
  #   6. Close loop 1 (with embedded CTA)
  #
  # TECHNIQUE 5 — THE BELIEF LADDER
  #   Move incrementally from skeptic to converted:
  #   "This might work for some people"
  #   → "This works for people like you"
  #   → "This will probably work for you"
  #   → "This will definitely work for you"
  #
  # TECHNIQUE 6 — THE EXCLUSIVITY FRAME
  #   Make the prospect qualify themselves:
  #   "This isn't for everyone..."
  #   "Only if you're serious about..."
  #   "If you're still reading, you're ready..."
  #   "Most people won't do this, but you..."

  # ─────────────────────────────────────────────
  # PSYCHOLOGICAL TRIGGERS BY BLOCK
  # ─────────────────────────────────────────────
  #
  # | Block             | Primary Triggers                    | Secondary Triggers                        |
  # |-------------------|-------------------------------------|-------------------------------------------|
  # | Empathy           | Identification, Frustration         | Victim, Confirmation Bias                 |
  # | Agitation         | Fear of Loss, Protection            | Urgency, Competition                      |
  # | Enemy             | Anger, Us vs Them                   | Rebel, Dissonance                         |
  # | Solution          | Hope, Curiosity                     | Cause-Effect, Pioneer                     |
  # | Proof             | Authority, Social Proof             | Recency Bias, Evidence                    |
  # | Transformation    | Self-Image, Hero's Journey          | Before-After, Relief                      |
  # | Objection Break   | Efficiency, Safety                  | Risk-Reward, Process                      |
  # | CTA Bridge        | Reciprocity, Commitment             | Scarcity, FOMO                            |
  #
  # TRIGGER STACKING PER BLOCK:
  #   Block 1 (Empathy): Frustration + Confirmation Bias
  #     → "I tried everything. Nothing works. You feel it too?"
  #   Block 2 (Agitation): Fear + Protection
  #     → "If you don't solve it, the consequences are serious for you and your family"
  #   Block 3 (Enemy): Anger + Dissonance
  #     → "The blame is on the industry selling you solutions that don't work"
  #   Block 4 (Solution): Hope + Cause-Effect
  #     → "But when you eliminate [enemy], your body naturally [result]"
  #   Block 5 (Proof): Authority + Social Proof + Before-After
  #     → "Harvard confirms. 47 thousand people already use it. I was 210, now 95."
  #   Block 6 (Transformation): Self-Image + Relief
  #     → "You go back to being who you were. The freedom of living without fear."
  #   Block 7 (Objection Break): Efficiency + Safety
  #     → "2 minutes. From home. No risk. Ingredients you already have."

  # ─────────────────────────────────────────────
  # BODY ADAPTATION BY FORMAT
  # ─────────────────────────────────────────────
  #
  # FORMAT: UGC (User-Generated Content)
  #   TONE: Conversational, vulnerable, casual
  #   LANGUAGE: Slang, short phrases, "you know?", "like...", "so yeah"
  #   NARRATIVE: Always first person
  #   PROOF: Personal result is the main proof
  #   LENGTH: 300-500 words (60-120 seconds of video)
  #   STRUCTURE: More story, less education
  #   OBJECTION: Embedded in narrative, never explicit
  #   ANALOGIES: Everyday and simple
  #
  # FORMAT: Expert/Authority
  #   TONE: Educational, confident, precise
  #   LANGUAGE: Technical terms explained, citations
  #   NARRATIVE: Third person or "my patients"
  #   PROOF: Studies, data, clinical observations
  #   LENGTH: 400-700 words (90-180 seconds)
  #   STRUCTURE: More education, less personal story
  #   OBJECTION: Direct and evidence-based
  #   ANALOGIES: Simplified medical/technical
  #
  # FORMAT: Recipe/Tutorial
  #   TONE: Ultra-casual, friend-to-friend tip
  #   LANGUAGE: "Grab a pen", "Check this out"
  #   NARRATIVE: Mix of first person with instruction
  #   PROOF: "My father-in-law's been doing this for 20 years", "My friend tested it"
  #   LENGTH: 250-400 words (45-90 seconds)
  #   STRUCTURE: Less agitation, more direct value
  #   OBJECTION: Implicit ("literally takes 3 minutes")
  #   ANALOGIES: Minimal — focus on step-by-step
  #
  # FORMAT: Facts & Myths
  #   TONE: Educational with hints of outrage
  #   LANGUAGE: "Fact or Fake?", "FAKE!", "FACT!"
  #   NARRATIVE: Belief deconstruction
  #   PROOF: Each "myth" destroyed is proof in itself
  #   LENGTH: 400-600 words
  #   STRUCTURE: Myth→Destruction→Truth (repeated 2-3x)
  #   OBJECTION: Each destroyed myth already breaks objections

  # ─────────────────────────────────────────────
  # 18 FATAL BODY ERRORS — NEGATIVE CHECKLIST
  # ─────────────────────────────────────────────
  #
  # ERROR 1: SKIP EMPATHY
  #   BAD: Going straight to enemy/solution without connecting emotionally
  #   FIX: Always open with empathy/identification before anything else
  #
  # ERROR 2: AGITATION WITHOUT HOPE
  #   BAD: Painting such a dark picture there seems to be no way out
  #   FIX: Agitate BUT always with the implicit promise that the solution exists
  #
  # ERROR 3: GENERIC ENEMY
  #   BAD: "Toxins in the body" (vague)
  #   FIX: "Microscopic parasite hiding in processed foods, feeding on your insulin" (specific)
  #
  # ERROR 4: SOLUTION DISCONNECTED FROM ENEMY
  #   BAD: Enemy = "inflammation" → Solution = "meditation" (disconnected)
  #   FIX: Enemy = "parasite stealing insulin" → Solution = "eliminate the parasite" (direct)
  #
  # ERROR 5: EXCESSIVE TECHNICAL JARGON
  #   BAD: "The dysfunction of insulin-dependent pancreatic beta cells..."
  #   FIX: "Imagine your body as a house and your bloodstream as the plumbing..."
  #
  # ERROR 6: INSUFFICIENT PROOF
  #   BAD: Just one vague mention: "it works for many people"
  #   FIX: Stacking: study + personal result + social proof + shocked doctor
  #
  # ERROR 7: VAGUE TRANSFORMATION
  #   BAD: "Your life will improve"
  #   FIX: "I ate real lasagna. With garlic bread. My glucose? Rock steady."
  #
  # ERROR 8: BODY WITHOUT EMOTIONAL PROGRESSION
  #   BAD: Same tone from start to finish (monotonous)
  #   FIX: Empathy → Frustration → Anger → Hope → Belief → Desire → Action
  #
  # ERROR 9: BODY TOO LONG WITHOUT VARIETY
  #   BAD: 800+ words repeating the same arguments
  #   FIX: Every paragraph advances the narrative. Zero repetition.
  #
  # ERROR 10: TONE BREAK
  #   BAD: Vulnerable/casual body → suddenly sales language
  #   FIX: Maintain the same tone from hook to CTA
  #
  # ERROR 11: MULTIPLE ENEMIES
  #   BAD: "It could be parasite, or hormone, or toxin, or genetics..."
  #   FIX: ONE clear, specific, dominant enemy
  #
  # ERROR 12: SOLUTION REVEALED TOO EARLY
  #   BAD: Presenting the solution in the second paragraph
  #   FIX: Build empathy + agitation + enemy BEFORE revealing any solution
  #
  # ERROR 13: ABSENCE OF ANALOGY
  #   BAD: Explaining biological mechanism without simplifying
  #   FIX: Always translate complex mechanism with everyday analogy
  #
  # ERROR 14: OBJECTIONS NOT ADDRESSED
  #   BAD: Ignoring that the audience is skeptical
  #   FIX: Include own skepticism ("I didn't believe it... seemed too good")
  #
  # ERROR 15: PROOF CONCENTRATED IN ONE BLOCK
  #   BAD: One paragraph full of proof, rest without any
  #   FIX: Distribute proof throughout the entire body
  #
  # ERROR 16: BODY DOESN'T CLOSE HOOK LOOPS
  #   BAD: Hook promises "3 secrets" → body talks about something else
  #   FIX: Every hook promise must be fulfilled in the body
  #
  # ERROR 17: ABSENCE OF PERSONAL SKEPTICISM
  #   BAD: "I found the solution and it worked perfectly!"
  #   FIX: "I'll be honest: I was skeptical. It seemed too simple. But I was desperate."
  #
  # ERROR 18: BODY WITHOUT SENSORY DETAILS
  #   BAD: "My health improved"
  #   FIX: "I wake up without thirst, sleep through the night, have energy to carry my grandson"

  # ─────────────────────────────────────────────
  # SCORING FRAMEWORK (0-100)
  # ─────────────────────────────────────────────
  #
  # | Criterion                       | Weight | Score (0-10) | Maximum |
  # |---------------------------------|--------|--------------|---------|
  # | 8-Block Presence                | x2     | 0-10         | 20      |
  # | Emotional Progression           | x1.5   | 0-10         | 15      |
  # | Empathy Quality                 | x1     | 0-10         | 10      |
  # | Enemy/Mechanism Strength        | x1.5   | 0-10         | 15      |
  # | Proof Stacking                  | x1     | 0-10         | 10      |
  # | Transformation Vividness        | x1     | 0-10         | 10      |
  # | Tone Coherence                  | x1     | 0-10         | 10      |
  # | (reserved)                      | x0.5   | 0-10         | 5       |
  # | Transition Quality              | x0.5   | 0-10         | 5       |
  # | TOTAL                           |        |              | 100     |
  #
  # CLASSIFICATION SCALE:
  #   90-100: ELITE — World-class body.
  #   80-89:  STRONG — Publishable with minor tweaks.
  #   70-79:  GOOD — Works, but clear opportunities.
  #   60-69:  MEDIOCRE — Significant revision needed.
  #   50-59:  WEAK — Strengthen entire sections.
  #   0-49:   CRITICAL — Body actively hurts conversion.
  #
  # MINIMUM THRESHOLD: Every revised body must score >= 75/100 (target >= 80).

# ══════════════════════════════════════════════════════════════
# EXECUTION PHASES
# ══════════════════════════════════════════════════════════════

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 4.0: LOAD SOURCE
  # ══════════════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    agent: ad-writer-light-chief
    actions:
      - action: find_latest
        path: "squads/ad-writer-light/output/{niche}/"
        pattern: "ad-copies-*.md"
        priority: "hooked > cta > looped > pictured > upgraded > transmuted > generated > fullsend"
        note: "Pick up the LATEST output file regardless of which phase produced it."

      - action: read
        file: "{latest_output_file}"

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/synthesis-brief.md"
        on_missing: "Proceed without — infer avatar and niche context from ad body text."

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/pattern-analysis.yaml"
        on_missing: "Proceed without — extract mechanism names and enemy from ad text."

      - action: log
        message: "SOURCE LOADED. {ad_count} ads found. Proceeding to body analysis."

  # ══════════════════════════════════════════════════════
  # PHASE 4.1: BODY ISOLATION + DIAGNOSIS
  # ══════════════════════════════════════════════════════
  - id: body-diagnosis
    name: "Isolate and Diagnose Each Body"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_isolate: |
        ISOLATE THE BODY:
        - Identify where the body begins (after the hook — typically after the first 1-3 sentences).
        - Identify where the body ends (before the CTA block — the last ~15-25% of the ad).
        - The body is typically the middle 60-75% of the ad.
        - If no clear body exists (ad is only hook + CTA), flag as CRITICAL ERROR.
        - Separate body from hook and CTA. Hook and CTA stay untouched.

      step_2_identify_context: |
        IDENTIFY AD CONTEXT:
        - Format: UGC / Expert / Recipe / Testimonial / Facts & Myths / etc.
        - Niche: from folder name and ad content.
        - Framework: Which body framework is this ad using? PASTOR or AIDA-AS?
        - Is the detected framework the BEST FIT for this niche + format + audience?
        - Avatar: who is this ad speaking to? (demographic, pain, desire)
        - Hook promise: what curiosity loop did the hook open that the body must fulfill?
        - CTA tone: what tone does the CTA expect? (body must prepare for it)
        - Mechanism name: what gimmick name / mechanism is used? (must be preserved)

      step_3_8block_mapping: |
        MAP THE 8 BODY BLOCKS:
        For each block, mark: PRESENT (strong), PRESENT (weak), or MISSING.
        Identify the exact text range for each block.

        [ ] Block 1 — Empathy: specific personal details? Vulnerability? Named emotions?
        [ ] Block 2 — Agitation: progressive escalation? Reaches family impact (Level 5)?
        [ ] Block 3 — Enemy: specific? Has analogy? Invalidates old solutions?
        [ ] Block 4 — New Solution: attacks the enemy? Has gimmick name? Presented as "new"?
        [ ] Block 5 — Proof: how many types? Distributed? Has temporal progression?
        [ ] Block 6 — Transformation: sensory? Specific scene? Relational impact?
        [ ] Block 7 — Objection Break: covers 4 categories? Embedded or explicit?
        [ ] Block 8 — CTA Bridge: natural transition? Maintains tone?

      step_4_emotional_progression: |
        VERIFY EMOTIONAL PROGRESSION:
        Map the full emotional journey of this body:
          Identification → Frustration → Anger → Hope → Belief → Desire → Confidence
        - Is the journey complete?
        - Is any emotion skipped?
        - Does intensity grow throughout the body?
        - Is there a clear emotional PEAK?

      step_5_transitions: |
        VERIFY TRANSITIONS:
        - Does each block connect to the next naturally?
        - Are there "exit points" where the reader/listener could disengage?
        - Are transition phrases varied or repetitive?
        - Is the flow smooth when read aloud (voiceover test)?

      step_6_coherence: |
        VERIFY COHERENCE:
        - Body tone matches hook and CTA?
        - Body fulfills the promises made in the hook?
        - Body adequately prepares for the CTA?
        - If hook promised "3 secrets", does body deliver 3 secrets?
        - Mechanism name consistent throughout?

      step_7_fatal_errors: |
        CHECK 18 FATAL ERRORS:
        For each error found, mark severity: CRITICAL / MODERATE / MINOR.

        [ ] Error 1: Empathy skipped
        [ ] Error 2: Agitation without hope
        [ ] Error 3: Generic enemy
        [ ] Error 4: Solution disconnected from enemy
        [ ] Error 5: Excessive technical jargon
        [ ] Error 6: Insufficient proof
        [ ] Error 7: Vague transformation
        [ ] Error 8: No emotional progression
        [ ] Error 9: Body too long without variety
        [ ] Error 10: Tone break
        [ ] Error 11: Multiple enemies
        [ ] Error 12: Solution revealed too early
        [ ] Error 13: Absence of analogy
        [ ] Error 14: Objections not addressed
        [ ] Error 15: Proof concentrated in one block
        [ ] Error 16: Body doesn't close hook loops
        [ ] Error 17: Absence of personal skepticism
        [ ] Error 18: Body without sensory details

      step_8_score_original: |
        SCORE THE ORIGINAL BODY (0-100):
        Apply the scoring framework with all 9 dimensions.
        Calculate weighted total. Classify: ELITE / STRONG / GOOD / MEDIOCRE / WEAK / CRITICAL.

  # ══════════════════════════════════════════════════════
  # PHASE 4.2: STRENGTHEN BODY (per ad)
  # ══════════════════════════════════════════════════════
  #
  # PHILOSOPHY: Same as loops/pictures/upgrade.
  # This phase does NOT "approve or reject" bodies. It does NOT throw away and rewrite.
  # It DIAGNOSES specific weak spots and STRENGTHENS them surgically.
  # Strong blocks stay untouched. Weak blocks get enhanced. Missing blocks get added.
  # The original voice, structure, and creative choices are ALWAYS preserved.
  # If the body is already strong, this phase makes minimal or zero changes.
  #
  - id: body-strengthen
    name: "Strengthen Each Body"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_identify_opportunities: |
        FROM THE DIAGNOSIS (Phase 4.1), identify specific ENHANCEMENT OPPORTUNITIES:

        For each of the 8 blocks, classify:
        - STRONG (7+/10): Leave untouched. This block is working.
        - ADEQUATE (5-6/10): Minor enhancement opportunity. Tweak, don't replace.
        - WEAK (3-4/10): Needs strengthening. Enhance THIS block only.
        - MISSING (0-2/10): Needs to be ADDED if the format supports it.

        Also identify:
        - Emotional progression gaps (where does the journey stall?)
        - Transition gaps (where does the flow break?)
        - Any phrases that feel inauthentic or forced?

        COUNT the opportunities. If the body has 0-1 minor issues and no missing blocks,
        it needs ZERO or near-zero changes. Tag it and move on.
        Do NOT overhaul a body that's already working just because it doesn't
        match the framework perfectly.

      step_2_strengthen_weak_blocks: |
        FOR EACH WEAK OR MISSING BLOCK (and ONLY those blocks):

        Strengthen by ENHANCING the existing text, not replacing it:
        - If Empathy is weak: ADD specific details, named emotions, or vulnerability
          to the existing empathy text. Don't replace the whole opening.
        - If Agitation is flat: DEEPEN one or two dimensions (add family impact,
          add identity loss). Don't replace the whole agitation section.
        - If Enemy is generic: SHARPEN it with a more specific name and add
          an analogy. Don't replace the whole enemy reveal.
        - If Solution lacks analogy: ADD one analogy. Don't replace the mechanism.
        - If Proof is thin: ADD 1-2 more proof types (layer them in naturally).
          Don't replace existing proof.
        - If Transformation is vague: REPLACE generic claims with specific sensory
          scenes (same approach as *pictures). Don't replace the whole section.
        - If Objection Break is missing: EMBED 1-2 objection breaks naturally
          into the existing narrative (embedded technique, not explicit).
        - If CTA Bridge is abrupt: ADD a transition phrase that matches the body's tone.

        FOR MISSING BLOCKS:
        - Weave them INTO the existing narrative at the right emotional position.
        - A missing block should feel like it was always there, not bolted on.
        - Short formats may legitimately not need all 8 blocks. If a block is
          absent because the format doesn't call for it, leave it absent.

        RULES:
        - Maintain the STYLE and TONE of the original — never replace with "generic agency copy".
        - Mechanism names MUST come FROM the input reference ads — never invent new ones. If the reference is PT-BR, translate literally to English.
        - Every paragraph must advance the narrative. Zero repetition.
        - English (US) only. No PT-BR anywhere in the body text.
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits), ZERO em dashes, voiceover-ready.

      step_3_smooth_transitions: |
        IF the diagnosis identified transition gaps:
        - Add transition phrases ONLY where the flow breaks between blocks.
        - Use the transition library as inspiration, not as scripts.
        - Max 2-3 added transitions per body. Don't over-glue.
        - If transitions are already smooth, change nothing.

        IF the diagnosis identified emotional progression gaps:
        - Identify which emotion is missing or out of order.
        - Strengthen the specific section where that emotion should peak.
        - Don't reorganize the whole body — nudge the emotional arc.

      step_4_validate_changes: |
        VALIDATE the enhanced body:
        - Does it still sound like the same person talking? (VOICE CHECK)
        - Are the changes invisible — does it read like the enhanced version
          was always the original? (SEAMLESSNESS CHECK)
        - Were strong blocks left untouched? (PRESERVATION CHECK)
        - Were ONLY weak/missing blocks changed? (SURGICAL CHECK)
        - Reads naturally when spoken aloud? (VOICEOVER CHECK)
        - Hook-to-body transition must flow naturally
        - Body-to-CTA bridge must flow naturally
        - Mechanism names UNCHANGED
        - Power words in hook UNCHANGED
        - Sub-persona framing (if present from Upgrade) respected
        - Visual scenes (if present from Pictures) enhanced or preserved
        - Rhythm/triplets/inflections (if present from Loops) enhanced or preserved
        - English-only output (no PT-BR in the ad copy)
        - Input format preserved (Format A labels **HOOK:** / **BODY:** / **CTA:** OR Format B labels Primary Hook (Revised/Rebuilt) / Alternative Hook A/B/C / Body / CTA)
        - Ad length preserved (no minimum enforced)
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits)
        - ZERO em dashes
        - NO inline annotations in ad copy text
        - Voiceover-ready: "hear/listening" not "read/reading"
        - Hook promises still fulfilled in body?
        - Tone coherent with hook and CTA?

        If any check fails: adjust the specific issue. Don't re-strengthen.

      step_6_score_enhanced: |
        SCORE THE ENHANCED BODY (0-100):
        Apply the scoring framework to the enhanced version.
        Document: original score → enhanced score → delta.
        Note which specific blocks improved and by how much.

        The score measures IMPROVEMENT, not pass/fail.
        If the original was already strong (80+) and the delta is small or zero,
        that's a SUCCESS — it means the body didn't need much work.
        Document the score improvement: original → revised.

  # ══════════════════════════════════════════════════════
  # PHASE 4.3: VALIDATE BODY REVISION
  # ══════════════════════════════════════════════════════
  - id: validate-body
    name: "Validate Body Revision Quality"
    agent: ad-writer-light-chief
    repeat: "For each ad"
    actions:
      - action: validate
        checks:
          - "All bodies diagnosed and scored (original + enhanced)"
          - "Strong blocks (7+/10) left UNTOUCHED — voice preserved"
          - "Only weak/missing blocks were enhanced"
          - "Enhanced bodies still sound like the same person talking"
          - "Changes are seamless — enhanced version reads like the original"
          - "Voice and authenticity preserved throughout"
          - "Tone coherence with hook and CTA preserved"
          - "Hook promises still fulfilled in body"
          - "English-only output (no PT-BR in the ad copy)"
          - "Input format preserved (Format A HOOK/BODY/CTA labels OR Format B Primary Hook/Alternative Hook A-C/Body/CTA labels)"
          - "No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere"
          - "Mechanism names unchanged"
          - "Power words in hooks unchanged"
          - "Previous revision layers preserved (upgrade, pictures, loops, cta, hook)"
          - "Ad length preserved (no minimum enforced)"
          - "ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy"
          - "ZERO em dashes in ad copy"
          - "No placeholder text, meta-commentary, or instructions in copy"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (hear/listening, not read/reading)"

      - action: aggregate_scores
        instruction: |
          Calculate:
          - Average original body score across all ads
          - Average enhanced body score across all ads
          - Average improvement (delta)
          - Best body (highest score)
          - Ads with zero/minimal changes (already strong): count
          - Ads with surgical enhancements: count
          - Blocks most frequently strengthened: which ones, how often
          - Blocks most frequently strengthened: which ones, how often

      - action: log
        message: "BODY ENHANCEMENT COMPLETE. Average delta: +{X} points."

  # ══════════════════════════════════════════════════════
  # PHASE 4.4: OUTPUT
  # ══════════════════════════════════════════════════════
  - id: write-output
    name: "Write Body-Revised Output"
    agent: ad-writer-light-chief
    actions:
      - action: write
        file: "output/{niche}/ad-copies-body-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — Body Revision (Conversion Alchemist™)
          ## Generated: {date}
          ## Source: {source_file}
          ## System: Conversion Alchemist™ — 8-Block Body Anatomy

          ---

          ### Ad {N}: {ad_title_or_tag}

          **Status:** {UNTOUCHED (body already strong) | ENHANCED (weak blocks strengthened)}
          **Framework:** {PASTOR | AIDA-AS}
          **Advanced Technique:** {technique_name or "N/A"}
          **Original Score:** {original_score}/100 ({original_classification})
          **Revised Score:** {revised_score}/100 ({revised_classification})
          **Improvement:** +{delta} points
          **Blocks Present:** {8/8 or X/8}
          **Emotional Progression:** {complete/incomplete — list any gaps}
          **Fatal Errors Fixed:** {count} ({error_numbers})
          **Proof Types Used:** {count} ({type_names})

          #### 8-Block Map
          | # | Block | Status | Quality | Note |
          |---|-------|--------|---------|------|
          | 1 | Empathy | {present_strong/present_weak/missing} | {X/10} | {comment} |
          | 2 | Agitation | {status} | {X/10} | {comment} |
          | 3 | Enemy | {status} | {X/10} | {comment} |
          | 4 | New Solution | {status} | {X/10} | {comment} |
          | 5 | Proof | {status} | {X/10} | {types_used} |
          | 6 | Transformation | {status} | {X/10} | {comment} |
          | 7 | Objection Break | {status} | {X/10} | {categories_covered} |
          | 8 | CTA Bridge | {status} | {X/10} | {bridge_type} |

          {Ad text (English-only) preserving input format:
           - If Format A: three labels **HOOK:** UNTOUCHED + ENHANCED **BODY:** + **CTA:** UNTOUCHED
           - If Format B: all 4 hook slots UNTOUCHED + ENHANCED **Body:** + **CTA:** UNTOUCHED}

          **Body Scorecard:**
          | Criterion | Weight | Score | Weighted |
          |-----------|--------|-------|----------|
          | 8-Block Presence | x2 | X/10 | XX/20 |
          | Emotional Progression | x1.5 | X/10 | XX/15 |
          | Empathy Quality | x1 | X/10 | XX/10 |
          | Enemy/Mechanism Strength | x1.5 | X/10 | XX/15 |
          | Proof Stacking | x1 | X/10 | XX/10 |
          | Transformation Vividness | x1 | X/10 | XX/10 |
          | Tone Coherence | x1 | X/10 | XX/10 |
          | (reserved) | x0.5 | X/10 | XX/5 |
          | Transition Quality | x0.5 | X/10 | XX/5 |
          | **TOTAL** | | | **XX/100** |

          ---

          (repeat for all ads)

          ## Aggregate Body Scorecard
          | Metric | Value |
          |--------|-------|
          | Average Original Score | XX/100 |
          | Average Revised Score | XX/100 |
          | Average Improvement | +XX points |
          | Best Body | Ad N (XX/100) |
          | Worst Body | Ad N (XX/100) |
          | Ads at ELITE (90+) | X |
          | Ads at STRONG (80-89) | X |
          | Ads at GOOD (75-79) | X |
          | Ads UNTOUCHED (already strong) | X |
          | Ads ENHANCED (blocks strengthened) | X |
          | Ads MINIMAL (minor tweaks only) | X |

          ## Framework Distribution
          | Framework | Count | Ads |
          |-----------|-------|-----|
          | PASTOR | X | Ad N, N |
          | AIDA-AS | X | Ad N, N |

          ## Advanced Techniques Used
          | Technique | Count | Ads |
          |-----------|-------|-----|
          | Inception Method | X | Ad N, N |
          | Trojan Horse | X | Ad N, N |
          | Confession Pattern | X | Ad N, N |
          | Curiosity Loop Stacking | X | Ad N, N |
          | Belief Ladder | X | Ad N, N |
          | Exclusivity Frame | X | Ad N, N |

          ## Fatal Errors Fixed (Summary)
          | Error | Occurrences | Severity |
          |-------|-------------|----------|
          | {error_name} | X | CRITICAL/MODERATE/MINOR |

      - action: present
        content: |
          ════════════════════════════════════════════════
          BODY REVISION COMPLETE — Conversion Alchemist™
          ════════════════════════════════════════════════

          OUTPUT: output/{niche}/ad-copies-body-{YYYYMMDD-HHmm}.md

          RESULTS:
          - {ad_count} bodies analyzed, scored, and enhanced
          - Average improvement: +{delta} points
          - Average revised score: {avg_revised}/100
          - {elite_count} ELITE bodies, {strong_count} STRONG bodies
          - {framework_pastor} PASTOR, {framework_aida} AIDA-AS
          - {errors_fixed} fatal errors fixed
          - Emotional progression verified in all ads

          TOP 3 BODIES: {top_3_with_scores}
```
