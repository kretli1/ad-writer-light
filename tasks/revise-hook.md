# revise-hook

Revise Hooks using the Conversion Alchemist™ system — 4-component anatomy, 6 master types, 27 templates, 4 scroll interrupters, gimmick name engineering, and surgical edits + 3 A/B alternatives per ad.

```yaml
task:
  id: revise-hook
  name: "Hook Alchemist (Phase 6)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*hook {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} is provided (e.g., *hook diabetes), proceed immediately.
    - If {niche} is NOT provided, list niches that have output and ASK user.
    - Once niche is confirmed, go full YOLO.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It analyzes, scores, and EDITS the HOOK of each ad
    (the first 1-5 seconds / first 1-3 sentences of the copy).
    It edits that text by diagnosing hook weaknesses and strengthening only what is weak in the opening.
    The body and CTA are PRESERVED. Only the hook is surgically enhanced.

    FORMAT TRANSFORMATION:
    This is the ONLY revision that changes the hook COUNT.
    Input ads arrive in Format A (1 hook, labeled **HOOK:** / **BODY:** / **CTA:**, English-only).
    Output ads are delivered in Format B (4 labeled hooks + body + CTA as separate sections, English-only):
    - **Primary Hook (Revised):** — the enhanced primary hook
    - **Alternative Hook A:** — first A/B testing alternative
    - **Alternative Hook B:** — second A/B testing alternative
    - **Alternative Hook C:** — third A/B testing alternative
    - **Body:** — body text (untouched except transition sentence)
    - **CTA:** — CTA text (untouched)
    All subsequent revisions will detect Format B and preserve all 4 hooks.
    All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    REVISES the Hook (opening) of each ad using the Conversion Alchemist™ system.
    Does NOT create new ads — edits the existing hook section only.
    Every hook is classified by type, analyzed against 4-component anatomy, scored 0-100,
    checked for 20 fatal errors, then strengthened with surgical edits. 3 alternative hooks are offered as A/B testing options.
    Body and CTA stay untouched. Only the opening hook is enhanced.

    The Hook is the first impression — the first 1-5 seconds in video, the first sentence
    in text. It decides if the prospect STOPS scrolling or keeps going forever.
    In the C.O.N.V.E.R.T. system, the Hook is the "C" — Capture attention.

  dependencies:
    - output/{niche}/ad-copies-*.md (any phase output)
    - data/{niche}/synthesis-brief.md (optional — for avatar/niche context)
    - data/{niche}/pattern-analysis.yaml (optional — for power words/mechanism names)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: false
      on_missing: "Proceed without — use ad content to infer avatar and niche"
      description: "Emotional blueprint for richer hook context"
    pattern_analysis:
      file: "data/{niche}/pattern-analysis.yaml"
      required: false
      on_missing: "Proceed without — extract mechanism names and power words from ad text"
      description: "Decoded patterns for mechanism names and trigger words"

  outputs:
    output_ads:
      file: "output/{niche}/ad-copies-hooked-{YYYYMMDD-HHmm}.md"
      description: "Ads with revised hooks, scored and optimized with surgical edits + 3 A/B alternatives each"

# ══════════════════════════════════════════════════════════════
# THE CONVERSION ALCHEMIST™ SYSTEM — HOOK REVISION FRAMEWORK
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
# The 6 master types, 4-component anatomy, and scoring exist to IDENTIFY weaknesses —
# not to force every hook into the same rigid template.
#
# CORE RULES OF CREATIVE FREEDOM:
#
#   1. THE AD'S VOICE IS SACRED.
#      If the original hook has a distinctive voice, rhythm, or personality,
#      the 4 variations must PRESERVE that voice. Variations should sound like
#      the same person trying 4 different openings — not 4 different copywriters.
#
#   2. COMPONENTS CAN BE IMPLICIT OR FUSED.
#      Not every hook needs all 4 components as separate, visible elements.
#      A single powerful sentence can fuse trigger word + specificity + benefit
#      into one seamless phrase. What matters is the SCROLL-STOPPING EFFECT,
#      not that each component has its own clause.
#
#   3. IF THE ORIGINAL HOOK IS ALREADY STRONG, RESPECT IT.
#      A hook that scores 72/100 on the checklist but has an original creative
#      angle that no template can replicate is VALUABLE. Don't "fix" a hook
#      that's working in the wild just because it doesn't fit neatly into
#      6 master types. Include it as-is in the variations and build alternatives
#      AROUND its creative DNA, not against it.
#
#   4. TEMPLATES ARE INSPIRATION, NOT SCRIPTS.
#      The 27 templates are STARTING POINTS. Never copy them verbatim.
#      The best hooks feel like they came from a real person's mouth in a
#      moment of genuine emotion — not assembled from a pattern library.
#      Mix templates, break them, subvert expectations.
#
#   5. VARIETY IS THE WHOLE POINT.
#      The 4 variations exist precisely FOR creative diversity. If all 4
#      variations are minor word swaps of the same structure, the revision
#      FAILED. Each variation should feel genuinely DIFFERENT — different type,
#      different angle, different emotional entry point. Give the user real
#      A/B testing options, not cosmetic variants.
#
#   6. UNCONVENTIONAL HOOKS THAT WORK > TEXTBOOK HOOKS THAT DON'T.
#      A hook that breaks every "rule" but makes someone stop scrolling
#      is superior to a hook that checks all 4 components but reads like
#      every other ad in the feed. When scoring, weight the "would YOU
#      stop scrolling?" gut-check heavily.
#
#   7. SHORT CAN BE POWERFUL.
#      Not every hook needs to be a multi-clause construction. "I quit
#      Metformin." is 3 words and scores higher than most 20-word hooks.
#      Don't pad hooks to satisfy component checklists. Brevity is a
#      creative choice, not a deficiency.
#
#   8. MATCH THE FORMAT'S ENERGY.
#      A UGC selfie-style hook sounds nothing like an expert authority hook.
#      A recipe hook sounds nothing like a conspiracy hook. The variations
#      must respect the ad's format — don't suggest an expert-tone variation
#      for a casual UGC ad unless explicitly exploring format shifts.
#
# Example of the SAME PATTERN across 5 different niches:
#   Health: "My blood sugar only stopped spiking after I quit Metformin"
#   Business: "My revenue only started growing after I stopped running ads"
#   Beauty: "My wrinkles only started fading after I stopped using retinol"
#   Finance: "My savings only started growing after I stopped cutting expenses"
#   Fitness: "I only started losing weight after I stopped dieting"
# → Same pattern: [Counterintuitive] + [Quit the "obvious" solution] + [Got the result]

framework:

  # ─────────────────────────────────────────────
  # WHY THE HOOK IS THE MOST DECISIVE ELEMENT
  # ─────────────────────────────────────────────
  # - In video: 65% of viewers decide in the first 3 SECONDS
  # - In text: the prospect decides in less than 1.5 SECONDS
  # - In the testing hierarchy, Hook/Angle is LEVEL 1 — highest impact test possible
  # - A strong hook with mediocre body outperforms a weak hook with excellent body
  # - Most ads that "don't perform" have a hook problem, not a body or CTA problem
  #
  # GOLDEN RULE: The hook does NOT need to sell the product.
  # The hook needs to sell the NEXT SECOND.
  # The only goal is to make the prospect consume the next sentence.
  # If the hook tries to sell directly, it fails by skipping essential psychological steps.

  # ─────────────────────────────────────────────
  # THE 5 SIMULTANEOUS FUNCTIONS OF A HOOK
  # ─────────────────────────────────────────────
  # FUNCTION 1 — STOP THE SCROLL
  #   Make the thumb stop. Break the automatic scrolling pattern.
  #   The brain must register: "wait, this is different."
  #
  # FUNCTION 2 — FILTER THE AUDIENCE
  #   Attract ONLY the target audience and repel everyone else.
  #   Good hook = high click rate with QUALIFIED audience.
  #   Bad hook = high click rate with WRONG audience.
  #
  # FUNCTION 3 — OPEN A CURIOSITY LOOP
  #   Create a "mental itch" that is ONLY resolved by consuming the rest.
  #   The human brain HATES unanswered questions.
  #
  # FUNCTION 4 — SET THE EMOTIONAL FRAME
  #   Define WHICH emotion will guide ad consumption:
  #   Fear? Curiosity? Hope? Anger? Relief?
  #
  # FUNCTION 5 — MAKE AN IMPLICIT PROMISE
  #   "If you keep watching/reading, you'll discover [something valuable]."
  #   This promise MUST be fulfilled in the body/CTA.

  # ─────────────────────────────────────────────
  # THE SCIENCE OF THE FIRST 3 SECONDS
  # ─────────────────────────────────────────────
  # SECOND 0-1: PATTERN RECOGNITION
  #   The brain does an instant read: Is it familiar or new? Relevant to me?
  #   Threat or opportunity? If none → SCROLL
  #
  # SECOND 1-2: EMOTIONAL PROCESSING
  #   The amygdala reacts BEFORE the rational cortex:
  #   Fear? Curiosity? Surprise? Identification?
  #   If no emotional response → SCROLL
  #
  # SECOND 2-3: ATTENTION INVESTMENT DECISION
  #   The prefrontal cortex decides: Worth investing more time?
  #   What do I gain by continuing? If no perceived reward → SCROLL
  #
  # THE 4 SCROLL INTERRUPTERS (must activate at least 1):
  #   1. PERSONAL RELEVANCE: "This is about ME."
  #      When the prospect immediately identifies with the situation.
  #      Ex: "If you're over 50 and struggle with high blood sugar..."
  #
  #   2. THREAT/ALERT: "This could hurt ME."
  #      When the prospect perceives something could be wrong or dangerous.
  #      Ex: "Never eat breakfast before doing this."
  #
  #   3. NOVELTY/SURPRISE: "This is different from everything I've seen."
  #      When the information contradicts existing beliefs.
  #      Ex: "My blood sugar only stopped spiking after I QUIT Metformin."
  #
  #   4. PROMISED REWARD: "I'll gain something valuable."
  #      When the hook promises a concrete and specific benefit.
  #      Ex: "This anti-diabetes recipe drops blood sugar below 90 in less than 24 hours."
  #
  # THE "BUT" RULE:
  #   The most powerful hook creates internal conflict the prospect can't ignore:
  #   "I KNOW I should ignore this... BUT what if it's true?"
  #   "This sounds like nonsense... BUT what if I'm missing something?"
  #   If the hook creates this internal dialogue, it WON.

  # ─────────────────────────────────────────────
  # THE "BUT" RULE (Regra do MAS)
  # ─────────────────────────────────────────────
  # The most powerful hook creates INTERNAL CONFLICT the prospect can't ignore:
  #   "I KNOW I should ignore this... BUT what if it's true?"
  #   "This sounds like nonsense... BUT what if I'm missing something?"
  #   "Everyone says this doesn't work... BUT he has a point..."
  # If the hook creates this internal dialogue, it WON. The prospect WILL consume the rest.
  # This is the highest form of scroll-stopping: making the prospect argue with themselves.

  # ─────────────────────────────────────────────
  # THE 4-COMPONENT HOOK ANATOMY
  # ─────────────────────────────────────────────
  # Every high-performance hook contains up to 4 components
  # (not always all, but the more present, the stronger):
  #
  # HOOK = [TRIGGER WORD] + [SPECIFICITY] + [MECHANISM/CAUSE] + [BENEFIT/ALERT]
  #
  # COMPONENT 1 — TRIGGER WORD
  #   The first word or phrase that activates the attention interrupter.
  #   Categories:
  #     DISCOVERY: Breakthrough, Exposed, Leaked, Discovered, Revealed, Secret, Hidden,
  #       Banned, Forbidden, Classified, Strange, Bizarre, Unusual, Simple, Easy, Quick
  #     ALERT: Never, Stop, Don't, Avoid, Attention, Dangerous, Toxic, Deadly,
  #       Harmful, Risky, Mistake, Wrong, Lie, Myth, Scam
  #     CURIOSITY: This, These, Why, How, What, Number-based (3 foods, 7 seconds),
  #       Time-based (In the morning, At bedtime, Daily, Tonight)
  #     IDENTIFICATION: If you, For those who, Anyone who, I'm [age],
  #       After [number], As a [social role: mom, dad, profession]
  #     PROOF: Study, Research, Scientists, Researchers, Harvard, Johns Hopkins,
  #       Doctors, Specialists, Published in, Confirmed by, Proven, Tested
  #     POWER AMPLIFIERS:
  #       Emotional: Breakthrough, Revolutionary, Shocking, Stunning
  #       Secret: Secret, Hidden, Forbidden, Banned, Censored
  #       Urgent: Urgent, Critical, Essential, Vital, Crucial
  #       Validation: Proven, Guaranteed, Verified, Confirmed
  #       Sensory: Sharp, Smooth, Explosive, Fast, Swift
  #       Action: Unlock, Release, Activate, Trigger, Eliminate, Reset
  #
  # COMPONENT 2 — SPECIFICITY
  #   Concrete details that make the hook believable and tangible.
  #   Types:
  #     Numeric: "3 foods", "in 7 seconds", "90 days", "below 90 points"
  #     Demographic: "after 50", "women over 40", "for those with diabetes"
  #     Temporal: "before bed", "in 24 hours", "every morning"
  #     Geographic: "Japanese", "from Okinawa", "Swedish", "Brazilian"
  #     Result: "lost 12 pounds", "glucose below 100", "without medication"
  #
  # COMPONENT 3 — MECHANISM/CAUSE
  #   The "why" or "how" that generates curiosity about the method.
  #   Ex: "hidden parasite feeding on your insulin"
  #   Ex: "metabolic lock that shuts off your fat-burning hormone"
  #   Ex: "trick that triggers natural GLP-1 production"
  #   Ex: "2-minute ritual that resets your metabolism"
  #
  # COMPONENT 4 — BENEFIT/ALERT
  #   What the prospect GAINS by continuing (or LOSES by ignoring).
  #   Benefits: "controls glucose below 90", "without giving up foods you love"
  #   Alerts: "could cost you your vision", "could actually worsen insulin resistance"

  # ─────────────────────────────────────────────
  # IDEAL HOOK LENGTH
  # ─────────────────────────────────────────────
  # VIDEO (spoken):
  #   Minimum: 5 seconds (1 impactful sentence)
  #   Ideal: 8-15 seconds (hook + minimal expansion)
  #   Maximum: 20 seconds (hooks with short story)
  #
  # TEXT (written):
  #   Minimum: 8 words
  #   Ideal: 15-30 words
  #   Maximum: 50 words (compound/combined hooks)
  #
  # RULE: In video, the hook MUST appear BEFORE any branding, logo, or intro.
  # Nothing before the hook. The hook is the FIRST element the prospect sees/hears.

  # ─────────────────────────────────────────────
  # THE 6 MASTER HOOK TYPES
  # ─────────────────────────────────────────────
  #
  # TYPE 1: CURIOSITY HOOK
  #   Function: Opens a mental loop that demands resolution
  #   Primary emotion: Curiosity / Need to know
  #   When to use: Sophisticated markets (stage 3-5), audience has seen many direct promises
  #   Templates (1-5):
  #     1. "The real reason for [problem] has nothing to do with [common belief]"
  #     2. "Do this [period] for [benefit] without [expected requirement]"
  #     3. "[Authority] doesn't want you to know this about [topic]"
  #     4. "Why [counterintuitive claim] is actually true"
  #     5. "The [ethnic/geographic] secret to [desire] that [industry] hates"
  #
  # TYPE 2: ALERT HOOK
  #   Function: Activates protection instinct / fear of loss
  #   Primary emotion: Fear / Concern / Urgency
  #   When to use: Health niches, financial security, family protection
  #   Templates (6-10):
  #     6. "Never [common action] if you [condition/demographic]"
  #     7. "Stop [action] immediately if you notice [symptom]"
  #     8. "The #1 mistake [demographic] makes with [topic]"
  #     9. "[Number] signs your [problem] is actually [worse problem]"
  #     10. "Don't [action] until [discovery action]"
  #
  # TYPE 3: STORY HOOK
  #   Function: Connects emotionally through personal narrative
  #   Primary emotion: Empathy / Identification / Hope
  #   When to use: UGC, high-empathy markets, skeptical audiences rejecting direct promises
  #   Templates (11-15):
  #     11. "I was [bad situation] until I discovered [solution]"
  #     12. "My [relative] [transformation] using only [simple tool]"
  #     13. "How I went from [point A] to [point B] in [period]"
  #     14. "They laughed when [action], but then [result]"
  #     15. "I thought [condition] was permanent until [discovery]"
  #
  # TYPE 4: QUESTION HOOK
  #   Function: Engages by activating involuntary mental response
  #   Primary emotion: Reflection / Validated frustration / Curiosity
  #   When to use: When audience is frustrated with solutions that don't work
  #   Templates (16-20):
  #     16. "Ever wonder why [problem persists] even when [doing the right thing]?"
  #     17. "What if everything about [topic] was wrong?"
  #     18. "Did you know [shocking fact] about [common thing]?"
  #     19. "[Common belief] is making your [problem] worse?"
  #     20. "Why [demographic] never has problems with [problem]?"
  #
  # TYPE 5: PROOF HOOK
  #   Function: Establishes immediate credibility with evidence
  #   Primary emotion: Trust / Shock / "I need to know more"
  #   When to use: Skeptical audiences (Certainty 1-3), saturated markets, Expert formats
  #   Templates (21-25):
  #     21. "[Study source] proves [controversial claim]"
  #     22. "[Number] people are already [achieving desire] with this"
  #     23. "Doctors are shocked by this [result] in [period]"
  #     24. "[Celebrity/Authority] credits [success] to this one thing"
  #     25. "New research exposes why [old method] never worked"
  #
  # TYPE 6: BENEFIT HOOK
  #   Function: Promises specific result directly and irresistibly
  #   Primary emotion: Desire / Hope / Excitement
  #   When to use: Less sophisticated markets (stage 1-2), when the benefit is clear and strong
  #   Templates (26-27):
  #     26. "Get [specific result] in [specific period] or less"
  #     27. "[Desire] without [pain 1], [pain 2] or [pain 3]"

  # ═══════════════════════════════════════════════════════════
  # THE 17 VALIDATED HOOK ANGLES
  # ═══════════════════════════════════════════════════════════
  #
  # WHAT IS AN ANGLE?
  # An angle is the STRATEGIC FRAMING — the perspective from which you approach
  # the same problem/solution to attract different audience segments.
  # A "type" is the structural MECHANISM (how the hook catches attention).
  # An "angle" is the strategic LENS (through which the message is delivered).
  #
  # TYPE x ANGLE = The full creative matrix.
  # The same angle can be delivered through ANY type. Example:
  #   Angle "Conspiratorial" + Type "Curiosity" = "The real reason the diet industry doesn't want you to know..."
  #   Angle "Conspiratorial" + Type "Proof" = "Harvard study reveals what Big Pharma has been hiding..."
  #   Angle "Conspiratorial" + Type "Alert" = "STOP taking this supplement — the industry won't tell you why"
  #
  # WHEN GENERATING VARIATIONS: vary BOTH type AND angle.
  # Two hooks with the same type but different angles feel completely different to the audience.
  # Two hooks with the same angle but different types activate different psychological mechanisms.
  # This matrix is what produces truly diverse A/B test sets.
  #
  # ─────────────────────────────────────────────
  # ANGLE 1: TIPS & TRICKS (Dicas e Truques)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Positions your solution as "insider secrets" or "shortcuts known by few."
  #   The audience feels they're getting exclusive access to privileged knowledge
  #   that the general public doesn't have. It transforms complex information into
  #   digestible, actionable pieces that feel achievable.
  #
  # HOW TO USE:
  #   - Use specific numbers (3 tips, 5 tricks, 7 secrets) to create clear expectation
  #     and a sense of finite, consumable value.
  #   - Words like "little secret" (segredinho) diminish the perceived effort required.
  #   - Position the source of these tips as someone with privileged access:
  #     professionals, insiders, experts who normally charge for this knowledge.
  #   - Add a cost/savings element to make the value tangible ("costs less than $20/month").
  #   - The number creates a mental contract: "I'll give you exactly 7 things" = the
  #     audience knows what they're getting and how long it'll take.
  #
  # WHEN TO USE:
  #   - When you have genuinely unique or little-known insights that make a real difference
  #   - Audiences seeking quick, practical solutions (not deep education)
  #   - Content that can be broken into discrete, numbered items
  #   - Markets where the audience feels overwhelmed by complexity
  #
  # WHEN NOT TO USE:
  #   - When your "tips" are common knowledge everyone already knows
  #   - When the solution requires deep systemic change, not quick fixes
  #   - Over-saturated markets where "7 tips" content is everywhere (use sparingly)
  #
  # BEST TYPE COMBINATIONS: Curiosity, Benefit, Proof
  #
  # EXAMPLES:
  #   1. "Seven simple tricks dermatologists use to have thirty-year-old skin at fifty
  #      (and they cost less than twenty dollars a month)."
  #   2. "The four little secrets that discreet millionaires use to legally pay up to
  #      sixty percent less in taxes (and the average accountant doesn't know them)."
  #   3. "Five backstage hacks that professional video editors guard jealously
  #      (they turn amateur videos into cinematic pieces)."
  #   4. "Three 'forbidden' mental triggers that hypnotherapists use to sell without
  #      resistance (work in any niche)."
  #   5. "The six dirty tricks phone stores use to make you pay forty percent more
  #      (and how to reverse the game)."

  # ─────────────────────────────────────────────
  # ANGLE 2: HOW-TO (Como Fazer)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   The most direct and practical approach — promises to teach the SPECIFIC PROCESS
  #   to achieve a result. The audience knows exactly what they're getting: a step-by-step
  #   method. It's the "show me, don't tell me" of hooks.
  #
  # HOW TO USE:
  #   - Structure: "How to [do X] without/in/using [facilitator]"
  #   - The "without" element is critical — it removes the biggest perceived barrier.
  #   - Be ultra-specific about the outcome: not "grow your business" but "build a list
  #     of ten thousand emails in ninety days."
  #   - Add a credibility qualifier: "step-by-step", "tested by 500+ executives",
  #     "complete guide" — these signal depth and reduce fear of surface content.
  #   - This angle reduces friction because the prospect knows EXACTLY what they'll receive.
  #   - Works best when paired with a time constraint or effort reducer.
  #
  # WHEN TO USE:
  #   - Audience in active "I need a solution NOW" mode
  #   - Tutorials, guides, practical educational content
  #   - When the process IS the selling point (not just the result)
  #   - Markets where people are tired of theory and want actionable steps
  #
  # WHEN NOT TO USE:
  #   - When the process is too complex to summarize in a hook
  #   - Highly sophisticated markets (stage 4-5) where "how to" sounds generic
  #   - When the audience doesn't yet believe the result is possible (need Proof first)
  #
  # BEST TYPE COMBINATIONS: Benefit, Story, Question
  #
  # EXAMPLES:
  #   1. "How to build a list of ten thousand emails in ninety days without spending
  #      a cent on paid traffic (complete step-by-step)."
  #   2. "How to negotiate discounts of up to seventy percent on any purchase using
  #      only three strategic questions (works in person and online)."
  #   3. "How to turn your LinkedIn profile into a B2B client machine without looking
  #      desperate or salesy."
  #   4. "How to read one book per week even working ten hours a day (method tested
  #      by five hundred plus executives)."
  #   5. "How to fire bad clients without burning bridges and still increase your
  #      revenue in thirty days."

  # ─────────────────────────────────────────────
  # ANGLE 3: PROMISE (Promessa)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Goes straight to the point with an audacious transformation promise.
  #   No buildup, no education — pure "here's what you'll get." The boldness
  #   of the claim itself is what stops the scroll.
  #
  # HOW TO USE:
  #   - Formula: "[Desired result] using only [surprising element]"
  #   - The MORE specific the timeframe and the MORE unusual the method, the more powerful.
  #   - Combine the promise with an objection-breaker: "without [pain 1] and without [pain 2]"
  #   - Add a credibility anchor: "tested with 1,200+ negotiations", "military technique"
  #   - The promise must create a gap between "what I thought was possible" and
  #     "what this claims is possible." That gap is what drives the click.
  #   - CRITICAL: Only use if you can DELIVER what you promise. Broken promises
  #     destroy credibility permanently and train the audience to distrust you.
  #
  # WHEN TO USE:
  #   - When the result is genuinely impressive and you have proof
  #   - Less sophisticated markets (stage 1-3) where direct promises still work
  #   - When the method is truly unusual enough to justify the bold claim
  #   - Audiences who want the destination, not the journey
  #
  # WHEN NOT TO USE:
  #   - Exhausted markets (stage 5) where every competitor makes big promises
  #   - When you can't back the promise with proof or delivery
  #   - Skeptical audiences who've been burned by empty promises before
  #
  # BEST TYPE COMBINATIONS: Benefit, Story, Proof
  #
  # EXAMPLES:
  #   1. "Eliminate seven kilos of body fat doing only twelve minutes of exercise
  #      three times a week (no restrictive diet and no supplements)."
  #   2. "Fall asleep in four minutes with this military technique used by soldiers
  #      in war zones (works even with extreme anxiety)."
  #   3. "Triple your closing rate using only nine words at the beginning of your
  #      sales presentation (tested with twelve hundred plus negotiations)."
  #   4. "Learn any language in six months dedicating only twenty minutes a day
  #      (method used by diplomats and polyglots)."
  #   5. "Increase your salary by forty percent dedicating only fifteen minutes on
  #      Sundays to this professional positioning strategy."

  # ─────────────────────────────────────────────
  # ANGLE 4: ALERT (Alerta)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Creates urgency through FEAR and authoritative warning. Activates the brain's
  #   threat-detection system, which processes faster than the reward system.
  #   The audience feels they MUST pay attention to protect themselves.
  #
  # HOW TO USE:
  #   - Use authority terms: "specialist warns", "doctor advises", "study reveals"
  #   - Structure: "[Authority] warns: [common thing] may be causing [serious problem]
  #     in [impressive statistic]"
  #   - The authority TRANSFERS credibility to the warning. Without authority, it's just fearmongering.
  #   - Include a statistic to make the threat feel widespread and real, not hypothetical.
  #   - Always pair the warning with an implicit solution path — fear without hope paralyzes.
  #   - The thing being warned about should be COMMON and UNSUSPECTED — something the
  #     audience does daily without knowing the danger.
  #
  # WHEN TO USE:
  #   - Health, safety, and financial niches where consequences are real and serious
  #   - When the threat is genuine and you have evidence to support it
  #   - Audiences who need a "wake up call" to take action
  #   - When the danger is hidden or counterintuitive (unsuspected threat)
  #
  # WHEN NOT TO USE:
  #   - When the threat is exaggerated or fabricated (destroys trust permanently)
  #   - Audiences already overwhelmed by fear messaging (fatigue)
  #   - When you can't provide a real solution after the warning
  #   - Platforms where medical/health claims are restricted
  #
  # BEST TYPE COMBINATIONS: Alert (natural fit), Proof, Question
  #
  # EXAMPLES:
  #   1. "Nutritionists warn: this ingredient in ninety percent of whole wheat bread
  #      has been silently destroying your thyroid for years."
  #   2. "Cybersecurity experts warn: using the same email for everything could cost
  #      you fifty thousand in scams this year (see how to protect yourself)."
  #   3. "Dermatologist reveals: a product beloved by Brazilian women for moisturizing
  #      is accelerating aging in seventy-three percent of users."
  #   4. "Accountant alerts business owners: this legislation change can generate fines
  #      of up to one hundred thousand for those who don't adapt by December."
  #   5. "SEO expert warns: this 'innocent' practice eighty percent of sites do can
  #      tank your Google ranking overnight."

  # ─────────────────────────────────────────────
  # ANGLE 5: PERSONAL STORY (Historia Pessoal — Extreme Transformation)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   A radical transformation journey with strong "before/after" contrast.
  #   Uses extreme vulnerability in the "before" (humiliation, failure, pain) and
  #   extraordinary results in the "after." The emotional whiplash between the two
  #   states is what makes it impossible to stop consuming.
  #
  # HOW TO USE:
  #   - The key is IDENTIFICATION in the pain and ASPIRATION in the result.
  #   - The transformation must seem "impossible" given the starting situation.
  #     The bigger the gap between before and after, the more powerful.
  #   - Use specific names, details, and emotional moments — vague stories don't connect.
  #   - The "before" must be deeply vulnerable: real humiliation, real fear, real rock bottom.
  #     This vulnerability is what creates trust and identification.
  #   - The "after" must be specific and measurable: not "I'm doing better" but
  #     "three restaurants, two hundred thousand per month."
  #   - Include a "turning point" moment — the specific thing that changed everything.
  #     This becomes the curiosity hook that drives the audience to the body.
  #   - The story must feel AUTHENTIC. Polished stories lose UGC credibility.
  #
  # WHEN TO USE:
  #   - UGC formats where personal authenticity is expected
  #   - Markets with high empathy (health, relationships, personal development)
  #   - Skeptical audiences who reject direct promises but connect with human stories
  #   - When the transformation IS the proof (the story itself is the evidence)
  #
  # WHEN NOT TO USE:
  #   - Expert/authority formats where personal vulnerability may reduce credibility
  #   - When the story isn't genuine (fabricated stories get detected and destroy trust)
  #   - Markets where everyone already uses the "rags to riches" angle (fatigue)
  #
  # BEST TYPE COMBINATIONS: Story (natural fit), Proof, Benefit
  #
  # EXAMPLES:
  #   1. "Fired at forty-seven with zero savings to eight-figure business owner in
  #      twenty-two months. How a desperate father discovered the business model
  #      nobody teaches..."
  #   2. "She sold homemade meals at the factory gate to pay rent. Today she has three
  #      restaurants and makes two hundred thousand a month. The turning point happened
  #      on a Tuesday at three AM..."
  #   3. "The coach nobody hired because he was 'too fat to teach health' now has a
  #      six-month waitlist and charges fifteen thousand per mentoring. See how he
  #      turned it around..."
  #   4. "From the depths of alcoholism (lost family, home, and dignity) to motivational
  #      speaker who moves audiences of five thousand. The decision that saved my life..."
  #   5. "He was nineteen, lived in a favela, never left Brazil. Today at twenty-four
  #      he's visited forty countries and earns in dollars working from his phone."

  # ─────────────────────────────────────────────
  # ANGLE 6: DISCOVERY (Descoberta)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Leverages research, scientific studies, or recent discoveries from prestigious
  #   institutions. The authority of the institution transfers directly to the claim,
  #   making even surprising information feel credible.
  #
  # HOW TO USE:
  #   - Use names of prestigious institutions: Harvard, MIT, Stanford, Yale, Johns Hopkins,
  #     Oxford — these are "trust shortcuts" that bypass natural skepticism.
  #   - Structure: "[Institution] discovered/revealed/proved that [surprising insight]"
  #   - The insight MUST be genuinely surprising or counterintuitive — obvious findings
  #     don't justify the "discovery" framing.
  #   - Add a "what this means for you" element to make it personally relevant.
  #   - Include specific numbers from the research to boost credibility.
  #   - CRITICAL: Use real data. Inventing studies destroys credibility PERMANENTLY.
  #     One fake study citation will haunt your brand forever in the age of fact-checking.
  #
  # WHEN TO USE:
  #   - Skeptical, educated audiences who value evidence over anecdotes
  #   - When you have genuine research backing your claims
  #   - Health, cognitive, and performance niches where science carries weight
  #   - Breaking through "I've heard it all" fatigue with fresh data
  #
  # WHEN NOT TO USE:
  #   - When you don't have real data to cite (NEVER fabricate studies)
  #   - Casual audiences who find research citations boring or intimidating
  #   - Markets where authority figures are distrusted (anti-establishment audiences)
  #
  # BEST TYPE COMBINATIONS: Proof (natural fit), Curiosity, Alert
  #
  # EXAMPLES:
  #   1. "Stanford scientists identified the 'procrastination gene' and developed a
  #      twenty-one-day protocol to deactivate it (no willpower needed)."
  #   2. "Harvard Business School research reveals: professional success has eighty-five
  #      percent correlation with this single skill (it's not IQ, it's not networking)."
  #   3. "Oxford neuroscientists discovered that our brain makes purchase decisions seven
  #      seconds before we consciously realize it."
  #   4. "MIT study with ten thousand entrepreneurs proves: there's a four-step pattern
  #      that separates those who scale from those who stagnate."
  #   5. "Johns Hopkins researchers identified a natural molecule that reverses cognitive
  #      decline in sixty-seven percent of cases (no side effects recorded)."

  # ─────────────────────────────────────────────
  # ANGLE 7: NOVELTY (Novidade)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Presents something that was JUST launched or discovered. Activates the brain's
  #   novelty-seeking circuitry and creates FOMO (fear of missing out). The implicit
  #   message: "The early adopters will have a massive advantage."
  #
  # HOW TO USE:
  #   - Use temporal markers: "new", "just launched", "just released", "unprecedented"
  #   - Timing is CRITICAL — you need to be among the FIRST to announce.
  #     If the audience has already seen this from three other sources, the novelty is dead.
  #   - Create FOMO by showing early adopters will have competitive advantage.
  #   - Add specificity about performance: "tested in 500+ launches, average conversion: 8.7%"
  #   - The "newness" must be genuine. Repackaging old information as "new" gets detected
  #     instantly and breeds cynicism.
  #   - Pair novelty with scarcity: "still has little competition", "window closing"
  #
  # WHEN TO USE:
  #   - Technology, tools, and emerging trends where being first matters
  #   - When you genuinely have early access to something new
  #   - Audiences who pride themselves on being ahead of the curve
  #   - Market moments when something genuinely changes (algorithm updates, new platforms)
  #
  # WHEN NOT TO USE:
  #   - When the "new thing" isn't actually new (repackaged old stuff)
  #   - Stable markets where novelty isn't valued (traditional finance, for example)
  #   - When you can't provide evidence of the novelty's effectiveness
  #
  # BEST TYPE COMBINATIONS: Proof, Benefit, Curiosity
  #
  # EXAMPLES:
  #   1. "LAUNCH: The first AI trained specifically to create sales copy in Portuguese
  #      (tested in five hundred plus launches, average conversion rate: eight point seven percent)."
  #   2. "Just released in Brazil: The app that major American investors use to identify
  #      stocks that will explode (before everyone else)."
  #   3. "New Google Ads update allows targeting by real-time purchase intent — the first
  #      to master this will crush the competition."
  #   4. "Just discovered: The traffic platform that's eighty percent cheaper than Facebook
  #      Ads and delivering three times more ROI (still has little competition)."
  #   5. "TODAY was released: The dynamic pricing method Amazon and Netflix use, now adapted
  #      for info-product creators (average revenue increase: forty-three percent)."

  # ─────────────────────────────────────────────
  # ANGLE 8: THE ONE THING (A Unica Coisa)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Radically simplifies by eliminating all noise. Positions ONE solution as being
  #   "the only" thing capable of solving the problem. In a world of information overload,
  #   this angle offers the relief of a single, clear answer.
  #
  # HOW TO USE:
  #   - Use exclusivity expressions: "the only", "the one", "nothing else works except"
  #   - This relieves CHOICE PARALYSIS — the audience doesn't have to evaluate 10 options,
  #     just one. The decision becomes binary: try this or keep suffering.
  #   - Your "one thing" must be genuinely exceptional to justify the exclusivity claim.
  #     If the audience discovers 5 other things that also work, your credibility is gone.
  #   - Works best with audiences overwhelmed by information and options.
  #   - Add a credibility anchor: "tested in 23 different niches", "works in all cases"
  #   - The specificity of the ONE thing is what makes it believable.
  #     "The only exercise" is vague. "The only exercise that targets the neural reset
  #     in your lower spine" is specific and credible.
  #
  # WHEN TO USE:
  #   - Audiences drowning in options and unable to choose (analysis paralysis)
  #   - When your solution genuinely IS uniquely effective for a specific problem
  #   - Markets where complexity is the enemy (health, productivity, business)
  #   - When simplification IS the value proposition
  #
  # WHEN NOT TO USE:
  #   - When your "one thing" isn't actually unique or exceptional
  #   - Sophisticated audiences who know there's no silver bullet
  #   - When the problem genuinely requires a multi-faceted approach
  #
  # BEST TYPE COMBINATIONS: Curiosity, Benefit, Proof
  #
  # EXAMPLES:
  #   1. "The only business model that allows you to earn six figures starting from
  #      absolute zero, with no audience, no product, and no showing your face."
  #   2. "The only traffic metric that actually matters (everyone looks at impressions
  #      and clicks, but this one predicts sales with ninety-four percent accuracy)."
  #   3. "The only exercise capable of eliminating sciatica pain in seventy percent
  #      of cases without surgery (physical therapists call it 'neural reset')."
  #   4. "The only email structure that generates open rates above sixty percent
  #      consistently (tested in twenty-three different niches, works in all of them)."
  #   5. "The only supplement with double-blind studies proving thirty-one percent
  #      increase in long-term memory (no registered side effects)."

  # ─────────────────────────────────────────────
  # ANGLE 9: SOCIAL PROOF / CELEBRITY (Prova Social)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Uses the name, image, or story of famous or admired people. The power lies in
  #   STATUS TRANSFER — if it works for someone admired, it must work for me.
  #   This bypasses logical evaluation and activates tribal belonging instinct.
  #
  # HOW TO USE:
  #   - The celebrity/authority must be RELEVANT to the audience. Elon Musk works for
  #     tech audiences but not for grandmothers with diabetes.
  #   - Can be a real testimonial, a legitimate association, or simply showing they
  #     use something similar. The connection must be TRUTHFUL.
  #   - Add an accessibility bridge: "[Famous person]'s protocol adapted for regular people"
  #   - Include a practical element: "template included", "costs less than $200/month"
  #   - The implied logic: "If [admired person] with unlimited resources chose THIS method,
  #     it must be the best option."
  #   - LEGAL CAUTION: Never invent false associations or use names without permission.
  #     Only use verifiable, truthful connections.
  #
  # WHEN TO USE:
  #   - When you have genuine celebrity connections or endorsements
  #   - Audiences who follow and admire specific public figures
  #   - Markets where authority and success modeling drive decisions
  #   - When the celebrity's story genuinely supports your solution
  #
  # WHEN NOT TO USE:
  #   - When the celebrity connection is fabricated or stretched
  #   - Anti-establishment audiences who distrust celebrities
  #   - When the celebrity is controversial or divisive for your audience
  #
  # BEST TYPE COMBINATIONS: Proof, Story, Curiosity
  #
  # EXAMPLES:
  #   1. "The secret behind Elon Musk's insane productivity: he uses this time-blocking
  #      technique anyone can replicate (free template included)."
  #   2. "How LeBron James stays on top at forty? His muscle recovery protocol has been
  #      adapted for regular people (costs less than two hundred a month)."
  #   3. "Warren Buffett revealed in his shareholder letter: this is the only skill he
  #      recommends developing to multiply earnings (has nothing to do with investing)."
  #   4. "The accelerated learning method Bill Gates uses to absorb fifty-plus books per
  #      year (even with a CEO schedule)."
  #   5. "Anitta confirmed in an interview: this is the secret behind her flawless skin
  #      (and it's not genetics, anyone can do it)."

  # ─────────────────────────────────────────────
  # ANGLE 10: CONSPIRATORIAL (Conspiracional)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Reveals something "they" (industry, government, big corporations) supposedly hide
  #   or don't want you to know. Creates a powerful "us vs. them" dynamic where the
  #   audience feels they're being let in on suppressed truth.
  #
  # HOW TO USE:
  #   - Use questions that plant doubt about official narratives: "Why does [entity]
  #     spend millions to [keep you from knowing X]?"
  #   - Create an "insider revealing the truth" frame — you're the whistleblower.
  #   - "Follow the money" is the most powerful conspiratorial argument — show how
  #     the system PROFITS from the audience's ignorance or suffering.
  #   - The "hidden truth" must be PLAUSIBLE. Outlandish conspiracies lose credibility.
  #     The best conspiratorial hooks reveal genuine conflicts of interest.
  #   - Always provide a way OUT — the audience needs to feel empowered, not hopeless.
  #   - CRITICAL: Very easy to sound sensationalist or fake news. Use ONLY with
  #     verifiable information. Never promote dangerous misinformation.
  #
  # WHEN TO USE:
  #   - Audiences skeptical of established authorities (pharma, finance, government)
  #   - Markets where genuine conflicts of interest exist (healthcare, finance)
  #   - When the "hidden truth" is actually verifiable and real
  #   - Enemy-driven narratives where the villain is an industry or system
  #
  # WHEN NOT TO USE:
  #   - When the conspiracy angle is fabricated or irresponsible
  #   - Audiences who trust institutions and find conspiracies off-putting
  #   - Platforms that flag conspiratorial content
  #   - When it could promote genuinely harmful misinformation
  #
  # BEST TYPE COMBINATIONS: Curiosity, Alert, Proof
  #
  # EXAMPLES:
  #   1. "Why do traditional banks spend millions making your life harder? The dirty
  #      truth about fees they don't want you to understand (and how to escape)."
  #   2. "The fitness industry has a dirty secret: the more you fail, the more you
  #      consume. See how their business model DEPENDS on your failure."
  #   3. "Why is the cheapest and most effective solution for insomnia never recommended
  #      by doctors? Follow the money and you'll understand everything..."
  #   4. "Instagram's algorithm isn't broken — it was DESIGNED to keep you stuck.
  #      Former Meta engineer reveals how the system really works."
  #   5. "Big real estate companies don't want you to know: there's a legal method to
  #      buy properties at forty percent discount (no auction, no risk)."

  # ─────────────────────────────────────────────
  # ANGLE 11: CURIOSITY (Curiosidade)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Creates irresistible mental loops through partial information that forces
  #   the brain to seek closure. The human brain CANNOT tolerate unanswered questions —
  #   curiosity is literally experienced as a form of intellectual hunger.
  #
  # HOW TO USE:
  #   - Ask questions that open loops: "which", "why", "did you know", "secret", "discovery"
  #   - Give PARTIAL information that forces the brain to seek the conclusion.
  #     Enough to intrigue, not enough to satisfy.
  #   - Use specific numbers and surprising elements to amplify the curiosity.
  #   - The "information gap" theory: curiosity is strongest when you know SOME things
  #     but not everything. Too little info = no interest. Too much = no need to click.
  #   - Make it IMPOSSIBLE not to click to find out. The question should nag at them.
  #   - CRITICAL: You MUST deliver the answer in the body. Curiosity baiting without
  #     payoff generates massive frustration and permanent distrust.
  #
  # WHEN TO USE:
  #   - When you have genuinely surprising or counterintuitive information
  #   - Sophisticated markets where direct promises no longer work
  #   - Any audience that values knowledge and "being in the know"
  #   - When the curiosity gap is genuine (real surprising fact, not manufactured mystery)
  #
  # WHEN NOT TO USE:
  #   - When the answer is anticlimactic (the payoff must match the buildup)
  #   - When the audience is in urgent need (they want solutions, not mysteries)
  #   - When overused in a niche (curiosity fatigue)
  #
  # BEST TYPE COMBINATIONS: Curiosity (natural fit), Question, Proof
  #
  # EXAMPLES:
  #   1. "Why do discreet millionaires always wear cheap watches but drive expensive cars?
  #      The psychology behind this will change your view on wealth..."
  #   2. "Did you know there's a specific time of day when your body burns three hundred
  #      forty percent more calories doing the same activity? See when and why."
  #   3. "What's the single question that separates mediocre salespeople from extraordinary
  #      ones? (Hint: ninety percent never ask it out of fear of the answer)"
  #   4. "Why do bilingual babies have twelve points higher IQ in adult life? The neuroscience
  #      behind this can be applied at any age..."
  #   5. "There's one word that, when said at the start of a negotiation, increases your
  #      chances of closing by sixty-seven percent. Discover which one and how to use it."

  # ─────────────────────────────────────────────
  # ANGLE 12: EXPECTATION BREAK (Quebra de Expectativas)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Completely contradicts established common sense. Says the "obvious" path is wrong
  #   and reveals a counterintuitive path. The shock of the contradiction is what captures
  #   attention — the brain MUST resolve the conflict between what it believed and this new claim.
  #
  # HOW TO USE:
  #   - Structure: "The best way to [do X] is NOT [traditional way]... it's [surprising way]"
  #   - The initial shock generates attention, but you need to JUSTIFY the contradiction well.
  #     Without justification, it's just a clickbait claim.
  #   - The counterintuitive path must be genuinely effective, not just contrarian for shock value.
  #   - Works best in saturated markets where everyone does the same thing — being the
  #     contrarian voice cuts through the noise.
  #   - The more universally accepted the belief you're contradicting, the more powerful the hook.
  #   - After the contradiction, always signal "let me explain" — give the audience
  #     permission to follow you into the surprising territory.
  #
  # WHEN TO USE:
  #   - Saturated markets where everyone gives the same advice
  #   - When you have genuine evidence that the conventional approach is suboptimal
  #   - Audiences tired of hearing the same thing from everyone
  #   - When the counterintuitive approach actually works better (you need proof)
  #
  # WHEN NOT TO USE:
  #   - When the contradiction is manufactured (contrarian just to be contrarian)
  #   - When you can't back the claim with evidence or results
  #   - Audiences who are beginners and need conventional wisdom first
  #
  # BEST TYPE COMBINATIONS: Curiosity, Story, Proof
  #
  # EXAMPLES:
  #   1. "The best way to gain Instagram followers is NOT posting more content —
  #      it's deleting sixty percent of what you already posted. Let me explain..."
  #   2. "Want to sell more? STOP doing follow-ups. I know it sounds crazy, but this
  #      contrarian approach tripled my closing rate."
  #   3. "The secret to having discipline isn't willpower or motivation — it's making
  #      discipline UNNECESSARY through this environment system."
  #   4. "Want to save money? Don't cut expenses — INCREASE strategic spending that
  #      generates returns. See the math that changed my financial life."
  #   5. "The best way to grow your business is NOT getting more clients — it's firing
  #      the wrong clients first. Here's the complete framework."

  # ─────────────────────────────────────────────
  # ANGLE 13: THE BIG MISTAKE (O Grande Erro)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Identifies ONE critical error causing massive failure. Activates the fear of
  #   "invisible mistakes" — errors you might be making right now without knowing.
  #   After revealing the error, you position yourself as the person with the solution.
  #
  # HOW TO USE:
  #   - Use impressive statistics to scale the problem: "This error killed 127 profitable
  #     launches in 2024" — numbers make the threat feel real and widespread.
  #   - Structure: "This error caused [severe consequence] in [high percentage] of [group]"
  #   - The error must be COMMON enough that the audience thinks "that might be me"
  #     but HIDDEN enough that they don't already know about it.
  #   - After identifying the error, you become the expert who can fix it.
  #   - Works well in niches with high failure rates (most people failing = most people
  #     making this error = strong relevance).
  #   - The error should be SPECIFIC and ACTIONABLE, not vague.
  #
  # WHEN TO USE:
  #   - Markets with high failure rates where most people struggle
  #   - When you've identified a genuine, common mistake with clear consequences
  #   - Audiences who have tried and failed (validates their experience)
  #   - When you can position yourself as the diagnostic expert
  #
  # WHEN NOT TO USE:
  #   - When the "error" is trivial or well-known
  #   - When you can't provide a clear solution after identifying the error
  #   - Audiences who haven't yet started (they can't be making errors they haven't had time to make)
  #
  # BEST TYPE COMBINATIONS: Alert, Proof, Question
  #
  # EXAMPLES:
  #   1. "This copy error killed one hundred twenty-seven profitable launches in 2024 —
  #      and ninety-four percent of copywriters don't even know they're making it."
  #   2. "The big mistake that makes seventy-eight percent of info-product creators earn
  #      less than five thousand a month even with excellent product and engaged audience."
  #   3. "This single positioning error caused eighty-three percent of digital marketing
  #      agency bankruptcies in the last eighteen months."
  #   4. "Why do nine out of ten coaches fail to get clients? This pricing error is
  #      silently killing the market."
  #   5. "The error that makes you lose sixty percent of qualified leads (it happens in
  #      the first seven seconds of the conversation and you don't even notice)."

  # ─────────────────────────────────────────────
  # ANGLE 14: PARADOXICAL QUESTION (Pergunta Paradoxal)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Presents apparent contradictions that defy conventional logic. The brain HATES
  #   paradoxes and MUST resolve them. This creates irresistible cognitive tension
  #   that can only be relieved by consuming the content.
  #
  # HOW TO USE:
  #   - Structure: "[Apparently negative action] to achieve [positive result]?"
  #   - The more counterintuitive the pairing, the more powerful the paradox.
  #   - The resolution of the paradox should reveal a deeper truth — not just
  #     wordplay, but a genuine insight that changes how the audience thinks.
  #   - Add "science proves" or "the paradox that billionaires discovered" to
  #     signal that the resolution is evidence-based, not just provocative.
  #   - The paradox must be REAL — there must be a genuine mechanism that explains
  #     how the seemingly contradictory thing works.
  #
  # WHEN TO USE:
  #   - When you have a genuine counterintuitive insight backed by evidence
  #   - Sophisticated audiences who enjoy intellectual challenges
  #   - Markets where conventional wisdom has clearly failed many people
  #   - When the paradox reveals a truly deeper truth (not just clickbait)
  #
  # WHEN NOT TO USE:
  #   - When the paradox is just wordplay without substance
  #   - Simple audiences who want straightforward answers, not puzzles
  #   - When the resolution is anticlimactic
  #
  # BEST TYPE COMBINATIONS: Question, Curiosity, Proof
  #
  # EXAMPLES:
  #   1. "Why can working FEWER hours multiply your productivity by five? The paradox
  #      billionaire CEOs discovered (and science proves)."
  #   2. "How can drastically RAISING prices actually INCREASE your sales (and not
  #      decrease like everyone thinks)? The contrarian psychology of pricing."
  #   3. "Why does being MORE selective with clients make you earn more money than
  #      accepting everyone? The paradox of abundance through scarcity."
  #   4. "How can posting LESS content explode your Instagram engagement? The
  #      counterintuitive math of the algorithm revealed."
  #   5. "Why does publicly sharing your 'business secrets' attract MORE clients instead
  #      of creating competition? The paradox of strategic generosity."

  # ─────────────────────────────────────────────
  # ANGLE 15: CONTRARIAN
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Frontally attacks accepted industry practices. Positions you as the rebel who
  #   tells uncomfortable truths. Uses polarizing tone deliberately — you're not trying
  #   to please everyone, you're trying to attract the frustrated minority who KNOWS
  #   something is wrong but couldn't articulate what.
  #
  # HOW TO USE:
  #   - Structure: "Everyone does X, but X is [harming/killing/destroying] you"
  #   - Don't be afraid to polarize. The contrarian angle WILL lose some people —
  #     that's the point. The ones who stay become deeply loyal.
  #   - Attack the PRACTICE, not the PEOPLE. "Hustle culture is broken" works.
  #     "People who hustle are stupid" doesn't.
  #   - You MUST have strong arguments and results to sustain contrarian positions.
  #     Being contrarian without substance is just being annoying.
  #   - The implicit promise: "I see what others don't, and I'll show you the better way."
  #   - Works best when the audience has been privately doubting the status quo
  #     but hasn't found anyone who validates their doubt.
  #
  # WHEN TO USE:
  #   - Saturated markets where everyone follows the same playbook
  #   - Audiences frustrated with conventional methods that haven't worked for them
  #   - When you genuinely have a better alternative and results to prove it
  #   - Personal brands where polarization strengthens positioning
  #
  # WHEN NOT TO USE:
  #   - When you're being contrarian just for attention without substance
  #   - Audiences who are new and need conventional guidance first
  #   - When the practice you're attacking actually works for your audience
  #   - When you can't provide a viable alternative
  #
  # BEST TYPE COMBINATIONS: Alert, Curiosity, Proof
  #
  # EXAMPLES:
  #   1. "Why the concept of 'value content' is bankrupting content creators and
  #      enriching platforms. The brutal truth nobody wants to hear."
  #   2. "Networking is dead. Entrepreneur events are a waste of time. I'll prove
  #      with data why the wealthiest business owners in Brazil avoid these."
  #   3. "Hustle culture is destroying entrepreneurs. Why working twelve hours a day
  #      is a sign of a broken business, not dedication."
  #   4. "Complex sales funnels are the biggest trap in digital marketing. Why the
  #      simpler it is, the more profitable (and the gurus hate this)."
  #   5. "Investing in online courses is poor capital allocation in 2025. Here's where
  #      smart entrepreneurs are putting their money now."

  # ─────────────────────────────────────────────
  # ANGLE 16: PREDICTION (Previsao)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Makes bold predictions about the near future, creating urgency through
  #   time-limited opportunity. The audience feels they must act NOW before the
  #   predicted change happens, or they'll miss the window.
  #
  # HOW TO USE:
  #   - Use specific numbers and SHORT deadlines: "In the next 90 days",
  #     "By end of 2025", "confirmed for March" — urgency needs a deadline.
  #   - Structure: "[Specific result] will happen in [short timeframe] and you can
  #     [take advantage/protect yourself]"
  #   - Always offer a path to ACTION — the prediction alone creates anxiety,
  #     but the action path transforms it into motivation.
  #   - Base predictions on real analysis and trends. Pure speculation without basis
  #     will eventually damage your credibility when predictions fail.
  #   - The prediction should be BOLD enough to be attention-worthy but PLAUSIBLE
  #     enough to be believable. "Costs will double" is plausible. "The internet
  #     will end" is not.
  #   - Position early movers as winners: "The first to master this will have
  #     eighteen months of advantage."
  #
  # WHEN TO USE:
  #   - Investment, technology, and trend niches where timing matters
  #   - When you have genuine trend analysis supporting the prediction
  #   - Market moments of genuine transition (platform changes, regulation, AI disruption)
  #   - Audiences who value being ahead of the curve
  #
  # WHEN NOT TO USE:
  #   - When you're making predictions you don't genuinely believe (credibility risk)
  #   - Stable markets where dramatic change is unlikely
  #   - When the prediction is too far in the future to create urgency
  #
  # BEST TYPE COMBINATIONS: Alert, Proof, Benefit
  #
  # EXAMPLES:
  #   1. "In the next ninety days, AI will eliminate forty percent of freelance graphic
  #      design jobs. See how to position yourself NOW as the ten percent who will dominate."
  #   2. "By end of 2025, paid traffic costs will increase three hundred percent for
  #      most niches. Those who migrate to this strategy now will have eighteen months advantage."
  #   3. "I predict the next Google update (confirmed for March) will tank sixty percent
  #      of affiliate sites. How to protect yourself and even profit from the chaos."
  #   4. "These seven skills will be worth ten times more in 2026 than today. If you start
  #      developing them now, you'll have brutal competitive advantage."
  #   5. "The window to enter this market closes in six months when the big players wake up.
  #      See how to start before it gets saturated."

  # ─────────────────────────────────────────────
  # ANGLE 17: QUICK & EASY (Rapido e Facil)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Promises significant results with minimal effort or time. Appeals to the brain's
  #   efficiency drive — we're wired to seek maximum reward for minimum investment.
  #   The "shortcut" is one of the most powerful human motivators.
  #
  # HOW TO USE:
  #   - Use specific SHORT time: seconds, minutes (not hours or days for this angle).
  #   - Compare with expensive/difficult alternatives: "substitutes years of therapy",
  #     "replaces 30-minute meditation sessions"
  #   - Structure: "[Simple method] of [short time] delivers/replaces [expensive/difficult alternative]"
  #   - Add social proof: "tested by 2,400 people", "used by TED speakers"
  #   - The time MUST be believable. "In 1 second" sounds fake. "In 90 seconds" sounds real.
  #   - The result must be REAL and achievable. Quick & Easy that doesn't deliver
  #     creates the worst kind of disappointment.
  #   - IMPORTANT: Works best with audiences who've already tried hard methods and failed.
  #     "You've done the hard thing. Here's the easy version that actually works."
  #
  # WHEN TO USE:
  #   - Busy audiences or those who've already tried difficult methods
  #   - When the solution genuinely IS quick and easy (don't fake it)
  #   - Productivity, health hacks, and efficiency niches
  #   - When you can contrast with known painful alternatives
  #
  # WHEN NOT TO USE:
  #   - When the result genuinely requires sustained effort (false promises backfire)
  #   - Sophisticated audiences who distrust "too good to be true" claims
  #   - When "quick and easy" promises are overused in your niche (fatigue)
  #
  # BEST TYPE COMBINATIONS: Benefit, Proof, Story
  #
  # EXAMPLES:
  #   1. "Ninety-second technique eliminates pre-presentation anxiety (used by TED speakers,
  #      replaces years of therapy for this specific purpose)."
  #   2. "Seven-minute morning routine delivers more energy than three cups of coffee
  #      (no crash at three PM, tested by twenty-four hundred people)."
  #   3. "Four-line email script recovers thirty percent of inactive clients (replaces
  #      complex re-engagement campaigns nobody opens)."
  #   4. "Two-minute pricing formula guarantees you never undercharge again (replaces
  #      complex spreadsheets and competitor analysis)."
  #   5. "Three-minute breathing exercise improves focus by two hundred percent for up to
  #      four hours (scientifically proven, replaces thirty-plus minute meditation)."

  # ─────────────────────────────────────────────
  # ANGLE 18: GOSSIP (Fofoca)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Taps into people's natural curiosity for secrets, exclusive info, or celebrity
  #   revelations. Unlike Social Proof (#9) which uses celebrities for STATUS TRANSFER,
  #   Gossip uses them for FORBIDDEN KNOWLEDGE framing — you're hearing something
  #   you weren't supposed to know. It's the "overheard at the VIP table" effect.
  #
  # HOW TO USE:
  #   - Frame the information as private, confidential, or accidentally revealed:
  #     "revealed in a private interview", "caught backstage", "confessed to"
  #   - The celebrity must be RELEVANT to the audience's aspiration.
  #   - The "secret" must be specific and actionable, not vague: not "she takes care of herself"
  #     but "she drinks THIS tea every morning to keep her skin young past 45."
  #   - Create desire through EXCLUSIVITY — this is information the general public doesn't have.
  #   - The gossip format taps into tribal instinct: "I'm in the inner circle now."
  #   - Pair with a relatable element: the celebrity's secret must be something the audience
  #     CAN replicate (not "she spends $50,000 on treatments" but "she uses this $3 ingredient").
  #
  # WHEN TO USE:
  #   - Audiences who follow and admire specific public figures
  #   - Beauty, health, lifestyle, and wealth niches where celebrities are aspirational
  #   - When you have genuine celebrity connections or verified public statements
  #   - Markets where "insider access" is highly valued
  #
  # WHEN NOT TO USE:
  #   - When the celebrity association is fabricated (LEGAL RISK + trust destruction)
  #   - Anti-celebrity audiences who find name-dropping off-putting
  #   - Serious/technical niches where gossip framing cheapens the message
  #
  # BEST TYPE COMBINATIONS: Curiosity, Proof, Story
  #
  # EXAMPLES:
  #   1. "Actress Angelina Jolie recently revealed in a private interview the tea she drinks
  #      every morning to keep her skin young past forty-five."
  #   2. "A famous Brazilian actor was caught backstage drinking an exotic tea to control
  #      type two diabetes without insulin."
  #   3. "This top CEO accidentally revealed his morning routine in a leaked podcast episode.
  #      Now everyone wants to copy the three-minute ritual he credits for his focus."
  #   4. "A Victoria's Secret model confessed the one ingredient she puts in her water
  #      that her agency told her never to share publicly."
  #   5. "World-famous surgeon was overheard telling a colleague: 'I never recommend this
  #      supplement to patients, but I take it every single day myself.'"

  # ─────────────────────────────────────────────
  # ANGLE 19: BEFORE & AFTER (Antes e Depois)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Uses shocking visual or narrative transformations that make people intensely curious
  #   about HOW such extreme results were achieved. The GAP between the before state and
  #   the after state is what creates irresistible curiosity.
  #
  # HOW TO USE:
  #   - The before state must be RELATABLE — the audience sees themselves in it.
  #   - The after state must be ASPIRATIONAL but BELIEVABLE — impressive enough to desire,
  #     specific enough to believe.
  #   - Include specific metrics: not "she lost weight" but "she lost forty pounds of belly fat."
  #   - Include timeframe: "in just weeks", "in sixty days" — time specificity boosts credibility.
  #   - The method hint must be SURPRISING — a simple ingredient, an unexpected technique.
  #     The simpler the method, the bigger the gap with the impressive result = more curiosity.
  #   - In text-only hooks, paint the before/after with WORDS that create mental images.
  #   - NOTE: Before/after PHOTOS are restricted on Meta health ads.
  #     Use narrative before/after instead: describe the transformation in words.
  #
  # WHEN TO USE:
  #   - Health, fitness, beauty, financial transformation niches
  #   - When you have genuine, verifiable transformation stories
  #   - Audiences who need PROOF that change is possible before they'll try
  #   - UGC and testimonial formats where personal transformation IS the content
  #
  # WHEN NOT TO USE:
  #   - When you don't have real transformations to showcase
  #   - Platforms that restrict before/after imagery
  #   - When the transformation is modest (before/after needs a dramatic gap)
  #
  # BEST TYPE COMBINATIONS: Story, Proof, Benefit
  #
  # EXAMPLES:
  #   1. "Check out the stunning transformation of this forty-eight-year-old woman who lost
  #      forty pounds of belly fat using apple cider vinegar mixed with one household ingredient."
  #   2. "These real results prove the 'coffee trick' can make you look fifteen years younger
  #      in under thirty days."
  #   3. "Six months ago I couldn't walk up stairs without stopping to catch my breath.
  #      Yesterday I ran a five-K. Same body. One change."
  #   4. "My glucose readings used to be above two hundred every single morning. Today they
  #      don't go above ninety-five. Same person. Same genetics. Different method."
  #   5. "She was told she'd need insulin for life. Sixty days later, her doctor couldn't
  #      explain the results. Here's what changed."

  # ─────────────────────────────────────────────
  # ANGLE 20: FOOD HACK (Hack de Alimento)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Uses simple, common foods or household ingredients combined in a SURPRISING way to
  #   deliver powerful results. The appeal is accessibility — anyone has these ingredients
  #   in their kitchen right now. It transforms ordinary items into extraordinary tools.
  #
  # HOW TO USE:
  #   - The ingredients must be COMMON and ACCESSIBLE — things everyone already has.
  #     "Apple + two ingredients from your fridge" works. "Rare Amazonian root" doesn't fit this angle.
  #   - The combination must be SURPRISING — obvious pairings don't create curiosity.
  #     "Lemon + honey" is boring. "Salt on fruit before bed" is surprising.
  #   - Promise specific, measurable results tied to the food hack.
  #   - The simplicity IS the hook — the prospect thinks "I could do this RIGHT NOW."
  #   - Use sensory language: "mix", "sprinkle", "stir", "blend" — action words that
  #     make the reader mentally perform the hack.
  #   - Works exceptionally well in Recipe and UGC formats.
  #
  # WHEN TO USE:
  #   - Health, weight loss, beauty, and wellness niches
  #   - Recipe/tutorial format content
  #   - Audiences who want simple, natural, affordable solutions
  #   - When the food combination genuinely has surprising effects
  #
  # WHEN NOT TO USE:
  #   - When the food claim isn't supported by any evidence
  #   - Sophisticated audiences who find "kitchen hacks" too simplistic
  #   - When the real solution requires much more than a food combination
  #
  # BEST TYPE COMBINATIONS: Benefit, Curiosity, Story
  #
  # EXAMPLES:
  #   1. "Mix an apple with these two ingredients from your fridge and watch belly fat
  #      disappear in three days."
  #   2. "Sprinkle salt on this fruit before bed and wake up with fewer wrinkles overnight."
  #   3. "This three-ingredient tea made with cinnamon, ginger, and something you'd never
  #      expect dropped my blood sugar below one hundred in a week."
  #   4. "Put this common spice in your coffee every morning. What it does to your metabolism
  #      in seventy-two hours will shock you."
  #   5. "Your grandmother's kitchen has the only three ingredients you need to reverse
  #      ten years of skin aging. No creams. No procedures."

  # ─────────────────────────────────────────────
  # ANGLE 21: TRUE OR FALSE? (Verdadeiro ou Falso?)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Presents a shocking or controversial statement followed by a binary question:
  #   is it true or false? The brain CANNOT resist answering binary questions —
  #   it's hardwired to classify information as true/false before moving on.
  #   This forces engagement even before the prospect consciously decides to watch.
  #
  # HOW TO USE:
  #   - The statement must be controversial enough that the answer isn't obvious.
  #     If everyone knows the answer, there's no curiosity.
  #   - Structure: "[Shocking claim]. True or false? Find out now." OR
  #     "Is it true that [claim]? The answer will surprise you."
  #   - The claim should CHALLENGE a common belief — the audience THINKS they know
  #     the answer but isn't quite sure, which creates cognitive tension.
  #   - Different from "E verdade que..." format (which is a structural hook format).
  #     This is the ANGLE — the strategic framing of the information as a binary challenge.
  #   - The reveal (true or false) should be COUNTERINTUITIVE — if the audience guesses
  #     correctly, there's no payoff.
  #
  # WHEN TO USE:
  #   - Health and science niches where myths and facts coexist
  #   - When you have genuinely surprising information that contradicts common belief
  #   - Educational and expert format content
  #   - Audiences who enjoy being challenged and tested
  #
  # WHEN NOT TO USE:
  #   - When the answer is obvious (no curiosity)
  #   - When the claim is too outlandish to be taken seriously
  #   - When you can't deliver a satisfying answer in the body
  #
  # BEST TYPE COMBINATIONS: Question, Curiosity, Proof
  #
  # EXAMPLES:
  #   1. "Is it true that drinking coffee after forty makes your skin age twice as fast?
  #      Find out now."
  #   2. "Is sugar really more addictive than cocaine? Experts reveal the shocking truth."
  #   3. "True or false: eating eggs every day increases your risk of diabetes.
  #      The answer from Johns Hopkins will surprise you."
  #   4. "Your doctor says whole grains are healthy. Harvard says they might be destroying
  #      your gut. Who's right?"
  #   5. "True or false: sleeping less than seven hours makes you gain weight even on a
  #      perfect diet. The science is settled — and it's not what you think."

  # ─────────────────────────────────────────────
  # ANGLE 22: QUICK RECIPE (Receita Rapida)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Promises a super easy, fast recipe that delivers a powerful result.
  #   Different from Food Hack (which focuses on surprising ingredient combinations) and
  #   How-To (which teaches a process). Quick Recipe is specifically about a RECIPE with
  #   a time element — "make this in X seconds/minutes and get Y result."
  #
  # HOW TO USE:
  #   - Time must be VERY short: seconds or minutes, not hours.
  #   - The result must be DISPROPORTIONATE to the effort: "thirty seconds → three hundred
  #     percent metabolism boost" — the gap between tiny effort and huge result is the hook.
  #   - Use recipe-specific language: "recipe", "mix", "blend", "make", "prepare"
  #   - Include a memorable name for the recipe: "bariatric tea", "metabolism coffee",
  #     "anti-aging smoothie" — this becomes a mini gimmick name.
  #   - Works perfectly in Recipe/Tutorial format with casual, friendly tone.
  #   - The recipe must feel ACCESSIBLE — common ingredients, no special equipment.
  #
  # WHEN TO USE:
  #   - Health, beauty, weight loss niches where recipes are expected
  #   - Recipe/tutorial and UGC format content
  #   - Audiences who love practical, actionable content they can try immediately
  #   - When you have a genuine recipe with real results
  #
  # WHEN NOT TO USE:
  #   - When the "recipe" is just a single ingredient (that's a Food Hack, not a recipe)
  #   - Audiences seeking deep education, not quick fixes
  #   - When the recipe's results are exaggerated beyond credibility
  #
  # BEST TYPE COMBINATIONS: Benefit, Story, Curiosity
  #
  # EXAMPLES:
  #   1. "Thirty-second recipe boosts your metabolism by three hundred percent in the
  #      next twenty-four hours."
  #   2. "One-minute homemade 'bariatric tea' helps shed eleven pounds of belly fat
  #      in just seven days."
  #   3. "This ninety-second cinnamon drink before bed does more for your blood sugar
  #      than a month of Metformin did for mine."
  #   4. "Two-ingredient morning smoothie that replaced my three diabetes medications.
  #      Takes forty-five seconds to make."
  #   5. "The 'anti-aging coffee' recipe that takes sixty seconds and makes your skin
  #      glow like you slept twelve hours (even if you barely slept four)."

  # ─────────────────────────────────────────────
  # ANGLE 23: LIST (Lista)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Promises a structured, numbered list of valuable insights that are easy to consume.
  #   Lists are one of the oldest and most reliable content formats because they set
  #   CLEAR EXPECTATIONS — the audience knows exactly how many items they'll get and
  #   can mentally track progress as they consume.
  #
  # HOW TO USE:
  #   - Use specific numbers: "5 foods", "3 mistakes", "7 signs" — odd numbers tend
  #     to perform better than even numbers (3, 5, 7 outperform 4, 6, 8).
  #   - The number should be SMALL enough to feel consumable (3-7 items) but LARGE
  #     enough to feel valuable (not "1 thing" — that's The One Thing angle).
  #   - Add a QUALIFIER that makes the list feel exclusive: "so-called healthy foods",
  #     "mistakes ninety-nine percent of women make", "signs your doctor misses"
  #   - The list creates a COMPLETENESS LOOP — the audience feels compelled to see
  #     ALL items, not just some. Starting to consume a list creates commitment.
  #   - Each item in the list should be a mini-surprise. If the items are predictable,
  #     the list loses its power.
  #
  # WHEN TO USE:
  #   - Educational and expert format content
  #   - When you have multiple distinct points that together tell a story
  #   - Audiences who prefer structured, organized information
  #   - Social media formats where lists get high save/share rates
  #
  # WHEN NOT TO USE:
  #   - When you only have one strong point (use The One Thing instead)
  #   - When the list items are weak or predictable
  #   - Narrative-heavy formats where lists break the emotional flow
  #
  # BEST TYPE COMBINATIONS: Curiosity, Alert, Proof
  #
  # EXAMPLES:
  #   1. "Five so-called healthy foods that spike your blood sugar every single day."
  #   2. "Three mistakes ninety-nine percent of women over forty make that accelerate
  #      wrinkles and sagging."
  #   3. "Seven signs your 'healthy' diet is actually making you fatter
  #      (number four will shock you)."
  #   4. "The four morning habits destroying your metabolism before you even leave
  #      the house (most doctors won't mention number three)."
  #   5. "Six red flags your blood sugar is out of control — even if your doctor says
  #      you're fine."

  # ─────────────────────────────────────────────
  # ANGLE 24: SOLUTION MECHANISM (Mecanismo da Solucao)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Focuses on the UNIQUE MECHANISM that makes the solution different and effective —
  #   showing HOW exactly it works at a specific, scientific, or biological level.
  #   While other angles focus on the WHAT (result) or the WHO (story), this angle
  #   focuses on the HOW (mechanism of action).
  #
  # HOW TO USE:
  #   - Describe the mechanism in specific but ACCESSIBLE terms: "dissolves fat cells",
  #     "raises body temperature by zero point three degrees", "forces your metabolism to burn."
  #   - The mechanism must sound UNIQUE — if it's the same mechanism everyone talks about,
  #     there's no curiosity. "Burns calories" is generic. "Triggers thermogenesis that
  #     raises core temperature by zero point three degrees" is specific and novel.
  #   - Use cause-and-effect language: "does X which forces Y which results in Z"
  #   - Include measurable specifics: temperature degrees, percentages, timeframes.
  #   - This angle works because it answers the skeptic's question: "But HOW does it work?"
  #     When you explain the mechanism, belief increases dramatically.
  #   - Pair with credibility: "Japanese thermogenic tea", "bariatric vinegar" — the gimmick
  #     name should HINT at the mechanism.
  #
  # WHEN TO USE:
  #   - Sophisticated markets (stage 3-4) where the audience wants to understand HOW
  #   - Health, science, and technology niches where mechanisms matter
  #   - Skeptical audiences who won't believe results without understanding the process
  #   - When your solution has a genuinely unique mechanism of action
  #
  # WHEN NOT TO USE:
  #   - Less sophisticated audiences who just want the result, not the explanation
  #   - When the mechanism is too complex to simplify into a hook
  #   - When the mechanism isn't actually unique (generic "boosts metabolism")
  #
  # BEST TYPE COMBINATIONS: Proof, Curiosity, Benefit
  #
  # EXAMPLES:
  #   1. "Discover how this 'bariatric vinegar' dissolves fat cells and forces your body
  #      to burn fat while you sleep."
  #   2. "This Japanese thermogenic tea raises your body temperature by zero point three
  #      degrees, forcing your metabolism to burn belly fat within hours."
  #   3. "How this cinnamon compound activates your pancreas to produce natural GLP-one,
  #      doing what Ozempic does — without the side effects."
  #   4. "This two-minute breathing technique floods your prefrontal cortex with oxygen,
  #      triggering a focus state that normally requires ninety minutes of meditation."
  #   5. "How a specific fiber from Japanese seaweed traps glucose molecules in your
  #      intestine before they reach your bloodstream — dropping sugar spikes by sixty percent."

  # ─────────────────────────────────────────────
  # ANGLE 25: PROBLEM MECHANISM (Mecanismo do Problema)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Reveals the HIDDEN CAUSE of the problem — the real reason the audience is suffering.
  #   While Solution Mechanism shows HOW the fix works, Problem Mechanism shows WHY the
  #   problem exists in the first place. This creates MASSIVE urgency because the audience
  #   realizes they've been fighting the wrong enemy.
  #
  # HOW TO USE:
  #   - The hidden cause must be SURPRISING and COUNTERINTUITIVE — something the audience
  #     never suspected. "Sugar causes diabetes" isn't a hidden cause. "A gut parasite
  #     blocking GLP-one production" IS a hidden cause.
  #   - Structure: "The real cause of [problem] isn't [what you think] — it's [hidden cause]"
  #   - Make the cause feel PERSONAL and PRESENT: "chances are you have", "silently
  #     destroying your [X] every night", "been doing this for years without knowing"
  #   - This angle reframes the entire problem. Once the audience accepts the new cause,
  #     they NEED the new solution (which addresses the real cause, not the fake one).
  #   - The hidden cause should explain WHY previous solutions failed — "that's why
  #     nothing you've tried has worked."
  #   - Pair with urgency: the hidden cause is doing damage RIGHT NOW while you read this.
  #
  # WHEN TO USE:
  #   - When you can identify a genuine root cause that most people don't know about
  #   - Health niches where misdiagnosis is common
  #   - Audiences frustrated with solutions that haven't worked (the cause reframe
  #     validates their experience: "it wasn't your fault")
  #   - Sophisticated markets where surface-level advice has failed
  #
  # WHEN NOT TO USE:
  #   - When the "hidden cause" is actually well-known
  #   - When you can't back the cause with credible evidence
  #   - When the real cause IS the obvious thing (don't invent hidden causes)
  #
  # BEST TYPE COMBINATIONS: Curiosity, Alert, Proof
  #
  # EXAMPLES:
  #   1. "If you're over forty, chances are you have a gut parasite blocking GLP-one
  #      production, making blood sugar control impossible."
  #   2. "Research reveals the real cause of deep wrinkles is not age, but a toxic bacteria
  #      silently destroying your collagen every night."
  #   3. "The reason no diet has ever worked for you has nothing to do with willpower.
  #      It's a metabolic switch in your liver that got stuck in 'store' mode years ago."
  #   4. "Your insomnia isn't caused by stress. It's caused by a mineral deficiency that
  #      ninety-three percent of adults over thirty-five have without knowing."
  #   5. "The real reason your blood sugar keeps spiking isn't sugar or carbs.
  #      It's a microscopic invader that's been feeding on your insulin for years."

  # ─────────────────────────────────────────────
  # ANGLE 26: FEAR & EXTREME CONSEQUENCES (Medo e Consequencias Extremas)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Shows the SERIOUS CONSEQUENCES of not acting immediately. Different from Alert (#4)
  #   which warns about a present danger — this angle projects into the FUTURE and shows
  #   what will happen if the audience does NOTHING. It uses fear not of what's happening
  #   now, but of what WILL happen.
  #
  # HOW TO USE:
  #   - Project specific, terrifying consequences into a specific timeframe:
  #     "within five years", "in just two years" — the deadline makes it feel real.
  #   - The consequence must be SPECIFIC and PERSONAL: not "things will get worse" but
  #     "you could lose your vision", "you'll look twenty years older."
  #   - Always pair extreme fear with an ACTION PATH — pure fear without hope paralyzes.
  #     "You could lose your vision... unless you do this now."
  #   - Use conditional language: "If you don't [action], then [consequence]"
  #   - The consequence should be something the audience deeply fears — loss of health,
  #     appearance, independence, relationships, livelihood.
  #   - RESPONSIBILITY: Use real, evidence-based consequences. Fabricating fear is
  #     manipulative and destroys trust when the audience discovers the exaggeration.
  #
  # WHEN TO USE:
  #   - Health niches where inaction has genuine serious consequences
  #   - Audiences who are procrastinating on important health/financial decisions
  #   - When the consequences are REAL and you can back them with evidence
  #   - When other angles haven't created enough urgency to drive action
  #
  # WHEN NOT TO USE:
  #   - When the consequences are exaggerated (destroys credibility)
  #   - Audiences already overwhelmed by fear messaging (fatigue)
  #   - When you can't provide a genuine solution after creating the fear
  #   - Contexts where fear-based health claims are restricted
  #
  # BEST TYPE COMBINATIONS: Alert, Proof, Question
  #
  # EXAMPLES:
  #   1. "If you don't control your blood sugar now, you could lose your vision within
  #      five years."
  #   2. "Dermatologists warn: ignoring these wrinkles around your mouth could make you
  #      look twenty years older in just two years."
  #   3. "Every month you wait to address your A1C, your risk of amputation increases
  #      by twelve percent. This isn't fear — it's mathematics."
  #   4. "In three years, the damage this hidden inflammation is doing to your joints will
  #      be irreversible. But right now, you still have a window."
  #   5. "Your current blood sugar trajectory puts you on track for daily insulin injections
  #      within eighteen months. Unless you address the real cause — starting tonight."

  # ─────────────────────────────────────────────
  # ANGLE 27: ABSURD CURIOSITY (Curiosidade Absurda)
  # ─────────────────────────────────────────────
  # WHAT IT IS:
  #   Uses outrageous, unbelievable, or shocking claims that are TOO ABSURD to ignore.
  #   The brain's reaction is: "That can't possibly be true... but what if it is?"
  #   This is the "BUT" Rule in its most extreme form — maximum cognitive dissonance.
  #
  # HOW TO USE:
  #   - The claim must be ABSURD ENOUGH to seem impossible but SPECIFIC ENOUGH to
  #     seem like it might be real. "It works great" is boring. "Rubbing a cold spoon on
  #     your face makes wrinkles disappear in weeks" is absurd but oddly specific.
  #   - The absurdity creates a COMPULSIVE NEED to verify — the brain can't file it as
  #     true or false without more information, so it MUST consume the content.
  #   - Include specific details that add a veneer of credibility to the absurd claim:
  #     numbers, timeframes, specific items.
  #   - The method described should be SIMPLE and UNEXPECTED — the simplicity makes the
  #     absurdity even more jarring ("eating pizza and burgers every day" + "lost forty-five pounds").
  #   - CRITICAL: The body MUST explain HOW the absurd claim is possible. If it's pure
  #     clickbait with no resolution, trust is destroyed permanently.
  #
  # WHEN TO USE:
  #   - Saturated markets where normal hooks no longer stop the scroll
  #   - When you have a genuinely counterintuitive result that CAN be explained
  #   - Social media environments with extreme content competition
  #   - Audiences jaded by conventional claims who need shock value
  #
  # WHEN NOT TO USE:
  #   - When you can't back the absurd claim with explanation in the body
  #   - Professional/expert audiences who find absurd claims beneath them
  #   - Platforms that flag extreme claims
  #   - When the absurdity crosses into irresponsible health advice
  #
  # BEST TYPE COMBINATIONS: Curiosity, Story, Benefit
  #
  # EXAMPLES:
  #   1. "Why rubbing a cold spoon on your face makes wrinkles disappear in just a few weeks."
  #   2. "How this man lost twenty-two pounds of belly fat while eating pizza and burgers
  #      every single day."
  #   3. "She put garlic in her socks before bed. What happened to her blood sugar by
  #      morning made her doctor speechless."
  #   4. "He QUIT exercising completely and lost more weight in six weeks than in three
  #      years of daily gym sessions. The science behind this will blow your mind."
  #   5. "This woman ate ice cream every night for thirty days. Her A1C dropped from
  #      eight point two to five point nine. Here's the one thing she changed."

  # ═══════════════════════════════════════════════════════════
  # ANGLE STACKING — COMBINING MULTIPLE ANGLES IN ONE HOOK
  # ═══════════════════════════════════════════════════════════
  #
  # You don't need to use just one angle per hook.
  # The most powerful, highest-converting hooks often COMBINE two or more angles
  # simultaneously. This multiplies persuasion and makes the message hit harder.
  #
  # HOW TO STACK ANGLES:
  #   Take two proven angles and BLEND them inside the same hook. Each angle activates
  #   a different psychological lever, and the combination creates a multi-layered effect
  #   that's much harder to resist than a single-angle hook.
  #
  # VALIDATED STACKING COMBINATIONS:
  #
  #   Contrarian + Solution Mechanism:
  #     "Why running for one hour a day makes you fatter than watching Netflix while
  #      drinking this Japanese tea?"
  #     → CONTRARIAN: "Running makes you fatter than Netflix" (flips common belief)
  #     → SOLUTION MECHANISM: "drinking this Japanese tea" (teases a simple exotic fix)
  #
  #   Paradoxical Question + Quick & Easy:
  #     "How do French women erase deep wrinkles in just thirty seconds using a cold spoon?"
  #     → PARADOXICAL: "How do French women erase wrinkles so easily?" (seems impossible)
  #     → QUICK & EASY: "in just thirty seconds with a cold spoon" (absurd simplicity)
  #
  #   New Discovery + Urgent Alert:
  #     "New Harvard discovery warns: never eat eggs for breakfast if you're over forty."
  #     → DISCOVERY: "New Harvard discovery" (authority + novelty)
  #     → ALERT: "warns: never eat eggs..." (immediate danger and urgency)
  #
  #   Food Hack + Before & After:
  #     "This quick apple-and-cinnamon recipe helped this woman lose thirty-eight pounds
  #      of belly fat in just weeks."
  #     → FOOD HACK: "apple-and-cinnamon recipe" (simple, curious solution)
  #     → BEFORE & AFTER: "helped this woman lose thirty-eight pounds" (shocking result)
  #
  #   Gossip + Fear & Consequences:
  #     "Did you know Angelina Jolie confessed to using this homemade cream because she
  #      was ashamed of dark spots on her hands?"
  #     → GOSSIP: "Angelina Jolie confessed..." (celebrity + curiosity)
  #     → FEAR: "ashamed of dark spots" (emotional vulnerability + hidden pain)
  #
  #   Problem Mechanism + The One Thing:
  #     "The only reason your blood sugar keeps spiking is a parasite in your gut that's
  #      been feeding on your insulin for years."
  #     → PROBLEM MECHANISM: "parasite feeding on your insulin" (hidden cause)
  #     → THE ONE THING: "the only reason" (simplification + exclusivity)
  #
  # STACKING RULES:
  #   - Maximum 2-3 angles per hook. More becomes confused and unfocused.
  #   - The angles must be COMPLEMENTARY, not contradictory. Alert + Quick & Easy works
  #     (urgency + easy solution). Alert + Gossip may feel disjointed.
  #   - One angle should DOMINATE (primary) and the other should AMPLIFY (secondary).
  #   - Test stacked hooks against single-angle hooks — sometimes simpler wins.
  #
  # WHEN GENERATING VARIATIONS: at least 1 of the 4 variations should use angle stacking.

  # ─────────────────────────────────────────────
  # TYPE x ANGLE MATRIX — HOW TO USE (updated with 27 angles)
  # ─────────────────────────────────────────────
  # When generating hook variations, cross TYPE with ANGLE for maximum diversity.
  # 6 types x 27 angles = 162 unique combinations. With angle stacking, the possibilities
  # are virtually unlimited.
  #
  # Example for health niche (adapt the PATTERN to any niche — see Multi-Niche section):
  #   TYPE: Alert + ANGLE: Conspiratorial
  #     → "STOP taking Metformin — the pharma industry won't tell you what it does to your pancreas"
  #   TYPE: Story + ANGLE: Personal Story
  #     → "I was 58 and heading for insulin injections until a Tuesday night changed everything"
  #   TYPE: Proof + ANGLE: Discovery
  #     → "Harvard researchers just found the real cause of type 2 diabetes (it's not sugar)"
  #   TYPE: Question + ANGLE: Paradoxical Question
  #     → "Why did my blood sugar DROP after I started eating MORE carbs?"
  #   TYPE: Curiosity + ANGLE: Problem Mechanism
  #     → "The hidden parasite feeding on your insulin explains why nothing you've tried has worked"
  #   TYPE: Benefit + ANGLE: Quick Recipe
  #     → "This sixty-second cinnamon tea dropped my glucose from 220 to 98 in four weeks"
  #   STACKED: TYPE: Alert + ANGLE: Discovery + Food Hack
  #     → "New Harvard study warns: mixing these two common kitchen ingredients creates a natural
  #        GLP-one effect that's making Big Pharma nervous"
  #
  # Same matrix applied to BUSINESS niche:
  #   TYPE: Alert + ANGLE: Contrarian
  #     → "STOP posting daily content — it's actually killing your reach"
  #   TYPE: Story + ANGLE: Personal Story
  #     → "I was 45, broke, and sleeping in my office until one Thursday changed everything"
  #   TYPE: Proof + ANGLE: Discovery
  #     → "MIT study reveals the real reason 90% of startups fail (it's not funding)"
  #   TYPE: Question + ANGLE: Paradoxical Question
  #     → "Why did my revenue DOUBLE after I cut my ad budget in half?"
  #   TYPE: Curiosity + ANGLE: Problem Mechanism
  #     → "The hidden metric destroying your funnel that no analytics dashboard shows"
  #   TYPE: Benefit + ANGLE: Quick & Easy
  #     → "Four-line email script recovers thirty percent of dead leads in forty-eight hours"
  #
  # VARIATION GENERATION RULE:
  #   When creating 4 variations per ad, aim for:
  #   - 4 different TYPES (structural diversity)
  #   - At least 3 different ANGLES (strategic diversity)
  #   - At least 1 stacked angle combination
  #   - This ensures variations feel COMPLETELY different, not just rephrased

  # ─────────────────────────────────────────────
  # HOOK ENGINEERING FORMULAS
  # ─────────────────────────────────────────────
  #
  # MASTER FORMULA:
  #   [TRIGGER WORD] + [SPECIFICITY] + [MECHANISM] + [BENEFIT/ALERT]
  #
  # COMBINATION FORMULA (combined hooks are stronger than simple hooks):
  #   [Hook Type 1] + [Amplifier] + [Hook Type 2]
  #   Amplifiers: "until" / "but then" / "and" / "because actually" / "so if"
  #   Ex: "Never eat breakfast" (Alert) + "until" + "you activate your fat-burning hormone" (Benefit)
  #   Ex: "My blood sugar only stopped spiking" (Story) + "after" + "I quit Metformin" (Counterintuitive)
  #
  # DEFINITIVE HOOK FORMULA:
  #   [Demographic] + [Problem] + [Counterintuitive Solution] + [Without Expected Requirement]
  #   Ex: [Women over 40] + [who can't lose weight] + [a cinnamon tea before bed] + [no diet, no gym]
  #
  # HOOK BY MARKET SOPHISTICATION LEVEL:
  #   Stage 1 (first to market): Direct benefit → "Lose 10kg in 30 days"
  #   Stage 2 (competitors enter): AMPLIFIED benefit → "Lose 10kg in 30 days WITHOUT diet and WITHOUT exercise"
  #   Stage 3 (saturated): Curiosity + UNIQUE MECHANISM → "The Japanese 2-minute ritual that melts fat while sleeping"
  #   Stage 4 (mechanism proliferation): EASE/EXPERIENCE → "This tea does in 2 minutes what months of diet couldn't"
  #   Stage 5 (exhaustion): IDENTITY/VALUES → "For women who are tired of diets and want to really live"

  # ─────────────────────────────────────────────
  # GIMMICK NAME ENGINEERING
  # ─────────────────────────────────────────────
  # The Gimmick Name is the creative, curiosity-generating name given to the solution in the hook.
  # It's the "packaging" that makes the solution memorable and shareable.
  # Ex: "Homemade Japanese Ozempic", "Japanese Morning Ritual", "Pink Salt Trick",
  #     "Japanese Insulin Reset", "Okinawan Cinnamon Tea"
  #
  # WHY ESSENTIAL:
  #   - Creates IDENTITY for the solution (differentiates from generic)
  #   - Generates NATURAL curiosity ("what is that?")
  #   - Enables SHARING ("have you seen that trick with the...?")
  #   - Allows TESTING — changing only the gimmick name can change performance completely
  #
  # GIMMICK NAME FORMULA:
  #   [Modifier] + [Object/Location/Time] + [Action/Secret/Method]
  #
  # CONSTRUCTION TEMPLATES:
  #   Geographic + Discovery:
  #     "Japanese morning ritual", "Swedish sleep method", "Brazilian beauty secret",
  #     "Alpine longevity trick", "Homemade Japanese Ozempic", "Japanese Insulin Reset",
  #     "Japanese glucose wash"
  #   Time + Action + Result:
  #     "7-second wealth key", "2-minute memory boost", "30-day transformation",
  #     "Overnight success formula", "10-second nighttime ritual", "2-minute morning reset"
  #   Object/Food + Unexpected Use:
  #     "Coffee loophole", "Saltwater trick", "Banana technique", "Ice cube method",
  #     "Pink salt trick", "Cinnamon recipe"
  #   Color/Texture + Item:
  #     "Purple pill protocol", "Smooth muscle secret", "Golden ratio rule", "Crystal method"
  #
  # GIMMICK NAME RULES:
  #   1. Must be short (2-5 words)
  #   2. Must sound natural when spoken aloud
  #   3. Must generate curiosity on its own
  #   4. Can be open ("10-second nighttime ritual") or specific ("pink salt trick") — test both
  #   5. NEVER sound like a product/brand name
  #   6. Must be memorable enough to be repeated in conversation

  # ─────────────────────────────────────────────
  # PSYCHOLOGICAL TRIGGERS APPLIED TO HOOKS
  # ─────────────────────────────────────────────
  # The ideal hook stacks 2-3 triggers simultaneously. More than 3 becomes confusing.
  #
  # MOST POWERFUL COMBINATIONS:
  #   1st: Curiosity + Fear of Loss
  #     → "The real reason for your [problem] could be slowly killing you"
  #   2nd: Social Proof + Counterintuitive
  #     → "Harvard researchers proved [common belief] is wrong"
  #   3rd: Identification + Hope
  #     → "I'm 58 and finally found what works"
  #
  # TRIGGER MAP BY HOOK TYPE:
  #   | Hook Type   | Primary Trigger      | Secondary            | Tertiary              |
  #   |-------------|----------------------|----------------------|-----------------------|
  #   | Curiosity   | Curiosity            | Cognitive Dissonance | Hope                  |
  #   | Alert       | Fear of Loss         | Urgency              | Protection            |
  #   | Story       | Self-Image           | Social Proof         | Hero's Journey        |
  #   | Question    | Frustration          | Confirmation Bias    | Curiosity             |
  #   | Proof       | Authority            | Recency Bias         | Cause-Effect          |
  #   | Benefit     | Hope                 | Efficiency           | Comparison            |
  #
  # COGNITIVE DISSONANCE PRINCIPLE:
  #   The most powerful hooks create cognitive dissonance — information that CONFLICTS
  #   with what the prospect believes. The brain NEEDS to resolve this conflict,
  #   forcing the prospect to consume the rest of the ad.
  #   Ex: Belief "Metformin controls diabetes" → Hook "My sugar only dropped after I quit Metformin"

  # ─────────────────────────────────────────────
  # HOOK FORMATS BY AD TYPE
  # ─────────────────────────────────────────────
  #
  # UGC (User-Generated Content):
  #   MANDATORY: Conversational tone (talking to a friend), start with "Yeah", "Look",
  #   "So", "Guys" — natural speech particles, include personal details (age, situation),
  #   NEVER sound scripted, allow natural speech stumbles.
  #   PATTERNS: "Yeah, I was [situation]...", "I'm [age] and [surprising result]...",
  #   "Guys, [discovery]...", "For anyone with [condition], [instruction/alert]..."
  #   ERRORS: Sounding too rehearsed, technical vocabulary, generic questions, no personal ID.
  #
  # Expert/Authority:
  #   MANDATORY: Confident educational tone, credential/experience reference, data/numbers,
  #   precise but accessible language.
  #   PATTERNS: "Here are the 3 biggest lies about [topic]", "In my [X] years of practice...",
  #   "Facts and myths about [topic]", "What no [professional] tells you about [topic]"
  #   ERRORS: Sounding arrogant, too much jargon, no specificity, no curiosity loop.
  #
  # Recipe/Tutorial:
  #   MANDATORY: Casual tip-sharing tone, reference to preparation/process, visual element,
  #   naturalness ("Everyone keeps asking me...").
  #   PATTERNS: "[Ingredient] water for [problem]? That's why [result]",
  #   "This is how I got my [metric] down to [number] at home",
  #   "This is what helped my [relative] to [result]"
  #   ERRORS: Sounding like an infomercial, no personality, jumping to recipe without curiosity.
  #
  # "Is it true that..." Format:
  #   FIXED STRUCTURE: "Is it true that [surprising claim]? Yes, and [expansion that opens loop]."
  #   WHY IT WORKS: Q&A format is irresistible (brain wants answer), "Yes" confirms AND surprises,
  #   "and..." opens SECOND curiosity loop, works as micro-cliffhanger.

  # ─────────────────────────────────────────────
  # ADVANCED HOOK TECHNIQUES
  # ─────────────────────────────────────────────
  #
  # TECHNIQUE 1 — PATTERN BREAK
  #   The hook must BREAK the visual/auditory pattern of the feed.
  #   Visual: Extreme close-up, unusual angle, bold overlay text, unexpected object
  #   Auditory: Unexpected sound, whisper/shout contrast, dramatic pause, direct-to-camera urgency
  #   Verbal: Counterintuitive first sentence, strong negation ("NEVER do this"),
  #     specific number ("I'm 58 and..."), reference to something forbidden/secret
  #
  # TECHNIQUE 2 — CURIOSITY LOOP STACKING
  #   Open multiple loops in the hook, but close NONE:
  #   Structure:
  #     Line 1: Open Loop 1 (broad question/mystery)
  #       "There are 3 things your doctor doesn't tell you about diabetes..."
  #       [Loop 1: What are the 3 things?]
  #     Line 2: Open Loop 2 (specific tease within Loop 1)
  #       "And the third is the reason why NO diet works for you."
  #       [Loop 2: What is the third thing specifically?]
  #     Line 3: Open Loop 3 (redirect before revealing anything)
  #       "But before I reveal it, I need to warn you about something you're probably doing right now..."
  #       [Loop 3: What am I doing wrong right now?]
  #   RULE: Every open loop MUST be closed in the body. Open loop that never closes = frustration = distrust.
  #   RULE: Maximum 3 loops in a hook. More becomes confusing.
  #   RULE: Each subsequent loop should be MORE specific than the previous.
  #
  # TECHNIQUE 3 — REVERSE HOOK (Inverted)
  #   Start with the impossible result, then go back to explain:
  #   1. Result that seems impossible
  #   2. "And that was BEFORE [something even more impressive]"
  #   3. "Let me explain..." (transition to body)
  #   Ex: "I ate pizza every Friday for 6 weeks and LOST 12 pounds."
  #
  # TECHNIQUE 4 — DUAL HOOK (Two Complementary Sentences)
  #   Two short sentences that together create greater impact than apart:
  #   Sentence 1: [Shocking fact/result] (captures)
  #   Sentence 2: [Explanation/Expansion] (directs)
  #   Ex: "My glucose was above 200 every morning." + "Until I threw away the meds that supposedly controlled it."
  #
  # TECHNIQUE 5 — BELIEF LADDER
  #   For very skeptical audiences (Certainty 1-3), don't make direct promises. Use the ladder:
  #   Level 1 (extreme skeptic): "I didn't believe it either when I heard this..."
  #   Level 2 (moderate skeptic): "I know it sounds too good, but the numbers don't lie..."
  #   Level 3 (mild skeptic): "After 3 years trying everything, this was the only thing..."

  # ─────────────────────────────────────────────
  # HOOK → BODY TRANSITION (CRITICAL CONNECTION)
  # ─────────────────────────────────────────────
  # The second biggest drop-off point (after the hook itself) is the hook→body transition.
  # If the prospect feels a "break" — abrupt change in tone, topic, or promise — they leave.
  #
  # 5 TRANSITION PATTERNS:
  #   1. DIRECT EXPANSION: Body expands exactly what hook promised.
  #      Hook: "The real reason for diabetes has nothing to do with sugar"
  #      Transition: "Most people don't know this... But the real reason..."
  #
  #   2. PERSONAL STORY: Hook makes a claim; body tells how they got there.
  #      Hook: "I'm 58 and quit my meds in 90 days"
  #      Transition: "Look, I used to wake up every morning with my sugar through the roof..."
  #
  #   3. IDENTIFICATION: Hook provokes; body identifies the audience.
  #      Hook: "Never eat breakfast before doing this"
  #      Transition: "If you're [demographic] struggling with [problem], pay close attention..."
  #
  #   4. SHOCK → EXPLANATION: Hook shocks; body explains why.
  #      Hook: "I quit Metformin and my sugar DROPPED"
  #      Transition: "What I'm about to share goes against everything they told you about diabetes..."
  #
  #   5. QUESTION → ANSWER: Hook asks; body begins to answer.
  #      Hook: "Why does your sugar spike even eating healthy?"
  #      Transition: "I'll show you something about your pancreas that nobody explains..."
  #
  # 5 COHERENCE CHECKS (agent MUST verify):
  #   CHECK 1: Does the body FULFILL the hook's implicit promise?
  #   CHECK 2: Is the emotional tone maintained or evolving naturally?
  #   CHECK 3: Is the mechanism/cause from the hook explored in the body?
  #   CHECK 4: Is the demographic filtered in the hook the same addressed in the body?
  #   CHECK 5: Are there no factual contradictions between hook and body?

  # ─────────────────────────────────────────────
  # 20 FATAL HOOK ERRORS (checklist)
  # ─────────────────────────────────────────────
  # 1.  GENERIC HOOK — "Want to lose weight?" (no specificity, no filter, no curiosity)
  # 2.  HOOK THAT SELLS TOO EARLY — "Buy our revolutionary supplement" (hook sells next second, not product)
  # 3.  NO CURIOSITY LOOP — "We discovered a new weight loss method" (no loop = no reason to continue)
  # 4.  HOOK TOO LONG — 4-5 sentences, 20+ seconds (if not hooked in 3 sec, already lost)
  # 5.  NO SPECIFICITY — "An incredible method to improve your health" (no numbers, no timeframes)
  # 6.  HOOK DOESN'T FILTER AUDIENCE — "Everyone needs to see this" (good hook attracts right, repels wrong)
  # 7.  PROMISE BODY DOESN'T FULFILL — Hook promises "3 secrets" → Body talks about something else
  # 8.  CLICHE/OVERUSED HOOK — "You won't believe what happened!" (cliche = invisible in feed)
  # 9.  NO EMOTION — "New studies show cinnamon tea benefits" (no emotion = no scroll stop)
  # 10. ADVERTISING LANGUAGE — "Introducing the definitive solution" (ad language = auto scroll)
  # 11. NEGATIVE WITHOUT EXIT — "Your diabetes will worsen and nothing can be done" (fear without hope = paralysis)
  # 12. HOOK REVEALS EVERYTHING — Gives full recipe/method in hook (no reason to continue)
  # 13. MULTIPLE SUBJECTS — "Lose weight, control diabetes, sleep better, more energy" (diffuse = no strong hook)
  # 14. HOOK INSULTS AUDIENCE — "If you're fat it's because you lack discipline" (insult = instant permanent rejection)
  # 15. NO COUNTERINTUITIVE ELEMENT — "Exercise and eat well to lose weight" (obvious is invisible)
  # 16. FAKE URGENCY IN HOOK — "URGENT!!! RUN!!! DON'T MISS!!!" (urgency belongs in CTA, not hook)
  # 17. STARTS WITH PRODUCT NAME — "GlucoGuard is the supplement..." (nobody stops to see product ads)
  # 18. COPY-PASTE FROM COMPETITOR — Same hook as a viral competitor (audience already saw = creative fatigue)
  # 19. NO FORMAT ADAPTATION — Expert hook in UGC format (wrong tone = inauthenticity = distrust)
  # 20. DOESN'T WORK WITHOUT VISUAL CONTEXT — Hook only works with the right image/video (text must be strong alone)

  # ─────────────────────────────────────────────
  # ─────────────────────────────────────────────
  # SCORING FRAMEWORK (0-100)
  # ─────────────────────────────────────────────
  scoring:
    dimensions:
      - name: "Scroll Stop Power"
        weight: 2.5
        scale: "0-10"
        max: 25
        description: "Does it stop the thumb in 3 seconds? Impossible to ignore for target audience?"
        rubric: |
          10: Impossible to ignore. Any target person STOPS.
          8-9: Very strong. Most stop.
          6-7: Good, but could be more incisive.
          4-5: Works partially. Many will scroll.
          2-3: Weak. Few stop.
          0-1: Invisible. Nobody stops.
      - name: "Curiosity Loop"
        weight: 2
        scale: "0-10"
        max: 20
        description: "Creates irresistible mental question? MUST know the answer?"
        rubric: |
          10: Irresistible mental question. NEEDS to know.
          8-9: Strong curiosity. Most want to know more.
          6-7: Some curiosity, but can live without knowing.
          4-5: Light curiosity.
          2-3: Almost no loop.
          0-1: Zero loop. Nothing to discover.
      - name: "Specificity"
        weight: 1.5
        scale: "0-10"
        max: 15
        description: "Exact numbers, timeframes, measurable results? Feels real?"
        rubric: |
          10: Exact numbers, deadlines, measurable results. Feels real.
          8-9: Good specificity with 2-3 concrete elements.
          6-7: Some specificity but could be more concrete.
          4-5: Vague on important points.
          2-3: Very generic.
          0-1: Completely abstract.
      - name: "Audience Filter"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Attracts target audience AND repels non-targets?"
      - name: "Emotion Triggered"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Which emotion fires? Is it strong enough to override scrolling inertia?"
      - name: "Body Coherence"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Does hook flow naturally into body? Promise fulfilled? Tone maintained?"
      - name: "Authenticity"
        weight: 0.5
        scale: "0-10"
        max: 5
        description: "Does the hook sound like a real person, not a marketing template?"
      - name: "Gimmick Name"
        weight: 0.5
        scale: "0-10"
        max: 5
        description: "If applicable: memorable, curiosity-generating, sounds natural?"
    total: 100
    classification:
      - range: "90-100"
        label: "ELITE"
        action: "World-class hook. Publish and scale."
      - range: "80-89"
        label: "STRONG"
        action: "Solid hook. Cosmetic adjustments only."
      - range: "70-79"
        label: "GOOD"
        action: "Works, but clear improvement opportunities."
      - range: "60-69"
        label: "MEDIOCRE"
        action: "Needs significant revision."
      - range: "50-59"
        label: "WEAK"
        action: "Rewrite from scratch."
      - range: "0-49"
        label: "CRITICAL"
        action: "Hook is actively harming the ad."

  # ─────────────────────────────────────────────
  # IDEAL HOOK LENGTH (by format)
  # ─────────────────────────────────────────────
  # VIDEO (spoken):
  #   Minimum: 5 seconds (1 impactful sentence)
  #   Ideal: 8-15 seconds (hook + minimal expansion)
  #   Maximum: 20 seconds (hooks with short story)
  #   UGC: 5-10 seconds (casual, quick)
  #   Expert: 8-15 seconds (can be slightly longer for credibility setup)
  #   Recipe: 5-8 seconds (get to the point fast)
  #
  # TEXT (written):
  #   Minimum: 8 words ("Never eat breakfast before doing this")
  #   Ideal: 15-30 words
  #   Maximum: 50 words (compound/combined hooks)
  #
  # RULE: In video, NOTHING appears before the hook. No branding, no logo, no intro.

  # ─────────────────────────────────────────────
  # COMPLETE TRIGGER WORD LIBRARY
  # ─────────────────────────────────────────────
  # These are the exact words to use when constructing hooks.
  # Select from the appropriate category based on hook type.
  # PT-BR: Adapt culturally — use natural equivalents, not literal translations.
  #
  # DISCOVERY TRIGGERS:
  #   Breakthrough, Exposed, Leaked, Discovered, Revealed
  #   Secret, Hidden, Banned, Forbidden, Classified
  #   Strange, Bizarre, Unusual, Unexpected, Peculiar
  #   Simple, Easy, Fast, Instant, Effortless
  #   New, First-ever, Revolutionary, First, Exclusive
  #
  # ALERT TRIGGERS:
  #   Never, Stop, Don't, Avoid, Attention
  #   Dangerous, Toxic, Deadly, Harmful, Risky
  #   Mistake, Wrong, Lie, Myth, Scam
  #   Alert, Caution, Urgent, Warning, Danger
  #
  # CURIOSITY TRIGGERS:
  #   This, These, Why, How, What
  #   The real reason, The true cause, What nobody tells you
  #   Number-based: 3 foods, 7 seconds, One trick
  #   Time-based: In the morning, At bedtime, Daily, Tonight
  #
  # IDENTIFICATION TRIGGERS:
  #   If you, For those who, Anyone who
  #   I'm [age], After [number]
  #   As a [social role: mom, dad, profession]
  #   My [relative], Our, When I
  #
  # PROOF TRIGGERS:
  #   Study, Research, Scientists, Researchers
  #   Harvard, Johns Hopkins, [Prestigious university]
  #   Doctors, Specialists, Professionals
  #   Published in, According to, Confirmed by
  #   Proven, Tested, Validated, Verified
  #
  # POWER WORDS (Amplifiers):
  #   EMOTIONAL: Breakthrough, Revolutionary, Shocking, Stunning
  #   SECRET: Secret, Hidden, Forbidden, Banned, Censored
  #   URGENT: Urgent, Critical, Essential, Vital, Crucial
  #   VALIDATION: Proven, Guaranteed, Verified, Confirmed, Validated
  #   SENSORY: Vivid, Smooth, Explosive, Fast, Swift
  #   ACTION: Unlock, Release, Activate, Trigger, Eliminate, Reset

  # ─────────────────────────────────────────────
  # HOOK COMBINATION AMPLIFIERS (complete list)
  # ─────────────────────────────────────────────
  # When combining two hook types, use these connector words:
  #   "until" / "before" — Ex: "Never eat breakfast" (Alert) + "before" + "activating this hormone" (Benefit)
  #   "but" / "but then" — Ex: "My blood sugar only stopped spiking" (Story) + "after" + "I quit Metformin" (Counterintuitive)
  #   "and" / "and that's why" — Ex: "This Japanese tea" + "and that's why" + "thousands are using it"
  #   "because" / "because actually" — Ex: "Never drink cold water" + "because actually" + "it locks your metabolism"
  #   "so" / "so if" — Ex: "If your blood sugar won't come down" (Identification) + "then" + "do this before bed" (Instruction)

  # ─────────────────────────────────────────────
  # GIMMICK NAME TEMPLATE EXAMPLES (complete)
  # ─────────────────────────────────────────────
  # Geographic + Discovery:
  #   "Japanese morning ritual", "Swedish sleep method", "Brazilian beauty secret"
  #   "Alpine longevity trick", "Homemade Japanese Ozempic", "Japanese Insulin Reset"
  #   "Japanese glucose flush"
  #
  # Time + Action + Result:
  #   "Seven-second wealth key", "Two-minute memory boost"
  #   "Thirty-day transformation", "Overnight success formula"
  #   "Ten-second bedtime ritual", "Two-minute morning reset"
  #
  # Object/Food + Unexpected Use:
  #   "Coffee loophole", "Salt water trick", "Banana technique"
  #   "Ice cube method", "Pink salt trick", "Cinnamon recipe"
  #
  # Color/Texture + Item:
  #   "Purple pill protocol", "Smooth muscle secret"
  #   "Golden ratio rule", "Crystal method"

  # ─────────────────────────────────────────────
  # FORMAT-SPECIFIC HOOK ERRORS (detailed)
  # ─────────────────────────────────────────────
  #
  # UGC ERRORS:
  #   1. Sounding too rehearsed (reads like a script, not conversation)
  #   2. Using technical vocabulary without context (medical jargon)
  #   3. Starting with generic questions ("Want to lose weight?")
  #   4. Not identifying personally (no age, no situation, no emotion)
  #
  # EXPERT/AUTHORITY ERRORS:
  #   1. Sounding arrogant instead of educational (superior tone)
  #   2. Excessive technical jargon (inaccessible)
  #   3. Lack of specificity (too generic)
  #   4. Not creating curiosity loop (just "educating" without a hook)
  #
  # RECIPE/TUTORIAL ERRORS:
  #   1. Sounding like an infomercial (salesy tone)
  #   2. No personality/charisma in the tone
  #   3. Jumping straight to the recipe without building curiosity
  #   4. Too salesy for a casual format
  #
  # "IS IT TRUE THAT..." ERRORS:
  #   1. Not giving the "Yes" confirmation (breaks the format)
  #   2. Not opening a second loop after "Yes" ("and..." must create new curiosity)
  #   3. Question that doesn't surprise (too obvious)
  #   4. Too formal for the conversational format

  # ─────────────────────────────────────────────
  # PSYCHOLOGICAL TRIGGER MAP (by hook type)
  # ─────────────────────────────────────────────
  # | Hook Type   | Primary Trigger          | Secondary              | Tertiary              |
  # |-------------|--------------------------|------------------------|-----------------------|
  # | Curiosity   | Curiosity (#11)          | Cognitive Diss. (#6)   | Hope (#9)             |
  # | Alert       | Fear of Loss (#8)        | Urgency (#23)          | Protection (#25)      |
  # | Story       | Self-Image (#29)         | Social Proof (#15)     | Hero's Journey (#43)  |
  # | Question    | Frustration (#12)        | Confirmation Bias (#2) | Curiosity (#11)       |
  # | Proof       | Authority (#16)          | Recency Bias (#1)      | Cause-Effect (#36)    |
  # | Benefit     | Hope (#9)                | Efficiency (#28)       | Comparison (#40)      |
  #
  # MOST POWERFUL COMBINATIONS:
  #   1st: Curiosity + Fear of Loss
  #     → "The real reason for your [problem] could be slowly killing you"
  #   2nd: Social Proof + Counterintuitive
  #     → "Harvard researchers proved that [common belief] is wrong"
  #   3rd: Identification + Hope
  #     → "I'm fifty-eight years old and finally found what works"

  # ─────────────────────────────────────────────
  # SCORING RUBRICS (complete for ALL 8 dimensions)
  # ─────────────────────────────────────────────
  # (Scroll Stop, Curiosity Loop, and Specificity rubrics are in the scoring section above)
  #
  # AUDIENCE FILTER (10 points):
  #   10: Laser-targeted. Only the exact audience feels addressed. Everyone else scrolls.
  #   8-9: Strong filter. Clear demographic or situation marker.
  #   6-7: Some filtering but could be tighter.
  #   4-5: Broad. Attracts some non-targets.
  #   2-3: Very broad. Almost anyone could feel addressed.
  #   0-1: No filter at all. "Everyone needs to see this."
  #
  # EMOTION TRIGGERED (10 points):
  #   10: Visceral emotional response. Gut reaction. Impossible to stay neutral.
  #   8-9: Strong emotion. Most feel it.
  #   6-7: Moderate emotion. Some feel it.
  #   4-5: Mild emotion. Easy to stay detached.
  #   2-3: Almost no emotional response.
  #   0-1: Completely flat. Reads like a news headline.
  #
  # BODY COHERENCE (10 points):
  #   10: Hook flows perfectly into body. Promise fulfilled. Tone maintained. Zero breaks.
  #   8-9: Natural flow. Minor adjustment needed at transition.
  #   6-7: Mostly coherent but transition feels slightly forced.
  #   4-5: Noticeable break between hook and body.
  #   2-3: Hook and body feel disconnected.
  #   0-1: Hook promises something the body doesn't deliver at all.
  #
  # AUTHENTICITY (5 points):
  #   10: Sounds exactly like a real person. Zero "marketing copy" feel.
  #   8-9: Very natural. One minor phrasing that feels slightly crafted.
  #   6-7: Mostly natural but has 1-2 phrases that feel template-derived.
  #   4-5: Reads like marketing copy in places.
  #   2-3: Feels artificial. Over-optimized.
  #   0-1: Completely robotic. No human voice.
  #
  # GIMMICK NAME (5 points):
  #   10: Memorable, curiosity-generating, natural-sounding, shareable. Perfect packaging.
  #   8-9: Strong gimmick. Most would remember and repeat it.
  #   6-7: Decent gimmick but could be more intriguing.
  #   4-5: Generic or forgettable gimmick.
  #   2-3: Weak gimmick or sounds like a product name.
  #   0-1: No gimmick name present (or terrible one).
  #   N/A: Gimmick name not applicable for this hook type.

  # ─────────────────────────────────────────────
  # ADDITIONAL GOLD STANDARD EXAMPLES (from 44-example bank)
  # ─────────────────────────────────────────────
  #
  # SCORE 89 — Benefit + Extreme Specificity (AD 4, Hook 1):
  #   "Essa receita anti-diabetes elimina o acucar do sangue e controla a glicose
  #    abaixo de noventa pontos, tudo em menos de vinte e quatro horas."
  #   → "Below 90" and "24 hours" are SO specific they feel real. Pure benefit hook.
  #
  # SCORE 88 — Alert + Curiosity + Surprising Prohibition (AD 1, Hook 1):
  #   "Pra quem luta com acucar no sangue alto, nao beba agua gelada.
  #    Voce sabia que da pra urinar o acucar do sangue?"
  #   → Double hook: first the prohibition stops, then the curiosity locks.
  #
  # SCORE 87 — Question + Identifiable Experience (AD 2, Hook 1):
  #   "Ja percebeu como seu acucar no sangue dispara de novo assim que come
  #    algo que realmente gosta?"
  #   → Every diabetic has felt this. Instant validation + frustration.
  #
  # SCORE 87 — Rethorical Q + Social Proof + Loop (AD 8):
  #   "Agua de canela pro acucar no sangue? O pessoal sempre me pergunta
  #    por que bebo isso toda manha. E por isso."
  #   → Perfect recipe format. "E por isso" opens the loop.
  #
  # SCORE 86 — Explanation + Benefit + Triple Objection Break (AD 11, Hook 1):
  #   "Eis por que seu acucar no sangue continua disparando nao importa o que coma,
  #    e o jeito mais facil de resolver sem pilulas, injecoes ou dietas restritivas."
  #   → Covers problem + solution + breaks 3 objections in one sentence.
  #
  # SCORE 85 — Story + Fear + Identification (AD 3, Hook 2):
  #   "Quase fui parar em injecoes de insulina pro resto da vida, entao se
  #    seu acucar no sangue nao desce, preste muita atencao!"
  #   → "Almost ended up on insulin injections for life" = fear + identification.
  #
  # SCORE 85 — Alert + Proof + Counterintuitive (AD 1, Hook 3):
  #   "Pra quem tem diabetes depois dos cinquenta: NAO ignore esse alerta.
  #    Um estudo revolucionario acabou de revelar que o problema real nao e
  #    acucar ou carboidratos..."
  #   → Strong but LOSES points for being too long and revealing too much.
  #
  # SCORE 85 — Family Proof + Benefit + Objection Break (AD 8, Hook 2):
  #   "Isso e o que finalmente ajudou meu pai a controlar o acucar no sangue
  #    sem remedios e tratamentos caros."
  #   → "My dad" = emotional social proof. Simple, authentic recipe tone.
  #
  # SCORE 84 — Curiosity + Double Benefit (AD 2, Hook 4):
  #   "Essa e a unica coisa que finalmente estabilizou meu acucar no sangue
  #    sem abrir mao das comidas que amo."
  #   → "The only thing" opens loop + double benefit (stable sugar + eat what you want).

  # ─────────────────────────────────────────────
  # CREATIVE FREEDOM PRINCIPLE (overrides structural rules)
  # ─────────────────────────────────────────────
  # The framework is a DIAGNOSTIC TOOL, not a straitjacket.
  # It exists to identify what's weak and guide improvement — NOT to force every hook
  # into a rigid 4-component template.
  #
  # IF THE ORIGINAL HOOK IS ALREADY STRONG (scoring >= 80), DO NOT REWRITE IT.
  # Tag it as APPROVED, document the score, and move on. Rewriting a hook that already
  # stops the scroll risks making it worse. The agent's job is to IMPROVE weak hooks,
  # not to touch every hook for the sake of touching it. If it ain't broke, don't fix it.
  #
  # NATURALNESS > STRUCTURE. Always.
  #   - If a hook stops the scroll with 2 components instead of 4, DON'T force the missing 2.
  #   - If a raw, unpolished UGC hook outperforms a structurally "perfect" one, the raw one wins.
  #   - The "gut test" overrides the scorecard: if your thumb would STOP on this in a feed,
  #     it works — even if the scorecard says otherwise.
  #
  # TEMPLATES ARE TRAINING WHEELS, NOT THE BICYCLE.
  #   - The best hooks often break every template. A hook that follows no formula but makes
  #     you STOP scrolling is infinitely better than one with all 4 components but feels manufactured.
  #   - Use templates as INSPIRATION, not as constraints.
  #   - The agent should ask: "Would this make ME stop in a crowded feed?" If no, rewrite.
  #     If yes, leave it alone.
  #
  # SCORE FARMING IS FORBIDDEN.
  #   - Do NOT optimize for scorecard points. Optimize for SCROLL STOP.
  #   - A hook scoring 78 that makes you stop is better than a hook scoring 92 that sounds
  #     like it was engineered in a marketing lab.
  #   - The scoring framework measures COMPONENTS, not IMPACT. Use judgment.
  #
  # THE "LEAVE IT ALONE" RULE:
  #   - If the original hook scores >= 80: APPROVE without rewriting. Document score only.
  #   - If the original hook scores 75-79: OFFER alternatives but keep original as valid option.
  #   - If the original hook scores < 75: STRENGTHEN with surgical edits + offer 3 alternatives as A/B options. This is where the framework earns its keep.
  #   - In fullsend mode: same rules apply per-ad. Not every ad needs hook revision.

  # ─────────────────────────────────────────────
  # 12 OPERATIONAL RULES
  # ─────────────────────────────────────────────
  # RULE 1: Never approve a hook scoring below 75. Always strengthen.
  # RULE 2: Always produce 1 enhanced primary + 3 ALTERNATIVE hooks per ad for A/B testing.
  # RULE 3: The variations must cover at least 3 of the 6 master types.
  # RULE 4: Always verify tone coherence and authenticity before delivering.
  # RULE 5: Explain EACH change with reference to a specific section of this framework.
  # RULE 6: If the body is provided, ALWAYS verify hook→body coherence (5 checks).
  # RULE 7: Prioritize SPECIFICITY. Vague hooks are the #1 cause of low performance.
  # RULE 8: Maintain the original language and tone. For PT-BR output, adapt culturally, not literally.
  # RULE 9: Each hook must work as PURE TEXT (without depending on image/video).
  # RULE 10: When in doubt between longer/complete and shorter/incisive, ALWAYS choose shorter.
  #          Less is more in hooks.
  # RULE 11: Always suggest variations of both OPEN hooks (without revealing gimmick) AND
  #          SPECIFIC hooks (with gimmick name) — test both.
  # RULE 12: For each variation, indicate the ideal ad format (UGC, Expert, Recipe, etc).

  # ─────────────────────────────────────────────
  # MULTI-NICHE PATTERN EXAMPLES
  # ─────────────────────────────────────────────
  # The same structural pattern produces completely different hooks across niches.
  # These examples show how patterns are UNIVERSAL — only the surface content changes.
  #
  # PATTERN: Counterintuitive + Dissonance (highest-converting pattern)
  #   Health:   "My blood sugar only stopped spiking after I quit Metformin."
  #   Business: "My business only started growing after I fired my best clients."
  #   Beauty:   "My skin only cleared up after I stopped washing my face twice a day."
  #   Finance:  "I only started saving money after I stopped budgeting."
  #   Fitness:  "I only got abs after I stopped doing crunches."
  #   Dating:   "I only started getting dates after I deleted all my dating apps."
  #
  # PATTERN: Specific Story + Numbers + Transformation
  #   Health:   "I'm 58 and quit my meds in 90 days."
  #   Business: "I'm 24 and went from zero to six figures in 11 months."
  #   Beauty:   "I'm 52 and people think I'm 35. One product. Ninety days."
  #   Finance:  "I was forty thousand in debt. Eighteen months later, I had a hundred thousand saved."
  #   Fitness:  "I weighed 240 pounds. Six months later I ran my first marathon."
  #   Parenting: "My teenager hadn't spoken to me in 8 months. One conversation changed everything."
  #
  # PATTERN: Alert + Hidden Danger + Common Action
  #   Health:   "Never eat breakfast before doing this."
  #   Business: "Never launch a product before checking this one metric."
  #   Beauty:   "Never apply moisturizer before doing this thirty-second step."
  #   Finance:  "Never invest a dollar before running this five-minute test."
  #   Fitness:  "Never stretch before a workout. Here's what to do instead."
  #   Career:   "Never accept a job offer before asking this one question."
  #
  # PATTERN: Question + Validated Frustration + Paradox
  #   Health:   "Why does your sugar spike even eating 'healthy' foods?"
  #   Business: "Why does your revenue drop every time you increase ad spend?"
  #   Beauty:   "Why do your pores look bigger the more products you use?"
  #   Finance:  "Why are you broker the more you try to save?"
  #   Fitness:  "Why does the scale go UP every time you exercise more?"
  #   Marketing: "Why do your posts get less reach the more you post?"
  #
  # PATTERN: Proof + Prestigious Source + Surprising Finding
  #   Health:   "Harvard researchers just found a hidden parasite feeding on your insulin."
  #   Business: "MIT study proves the number one predictor of startup success isn't the idea."
  #   Beauty:   "Stanford dermatologists discovered why expensive serums make aging worse."
  #   Finance:  "Oxford economists found the one habit that predicts millionaire status by fifty."
  #   Fitness:  "NASA researchers discovered astronauts lost muscle doing the same exercises you do."
  #   Education: "Yale neuroscientists proved studying more hours actually reduces retention."
  #
  # PATTERN: Benefit + Specificity + Objection Breaker
  #   Health:   "Drop your sugar below 100 without giving up foods you love."
  #   Business: "Get your first 100 clients without spending a cent on ads."
  #   Beauty:   "Look ten years younger without injections, surgery, or expensive creams."
  #   Finance:  "Build a six-month emergency fund without cutting your lifestyle."
  #   Fitness:  "Lose twenty pounds without counting calories, giving up carbs, or going to the gym."
  #   Productivity: "Get eight hours of work done in four without caffeine or hustle culture."

  # ─────────────────────────────────────────────
  # GOLD STANDARD EXAMPLES — 44 ANNOTATED HOOKS
  # ─────────────────────────────────────────────
  # NOTE: These examples are from the health/diabetes niche where they were originally
  # validated. Study the STRUCTURAL PATTERNS, not the niche-specific content.
  # Every pattern here works in any niche — see Multi-Niche examples above.
  #
  # (Selected highest-scoring examples from the reference bank)
  #
  # SCORE 95 — Story + Proof Reversal + Mystery (AD 1, Hook 4):
  #   "I'm 58 and quit my diabetes meds in less than 90 days. My doctor didn't believe it
  #    until I showed him what was secretly living in my bloodstream and stealing my insulin."
  #   → Components: Age specificity (58) + Result (90 days) + Doctor shocked + Mystery (what was living?)
  #   → Note: "quit my meds" phrasing should be used carefully on some platforms
  #
  # SCORE 94 — Counterintuitive + Maximum Dissonance (AD 3, Hook 1):
  #   "My blood sugar only stopped spiking after I quit Metformin."
  #   → Contradicts EVERYTHING the audience believes. Impossible to ignore.
  #   → Pure dissonance — brain MUST resolve this conflict.
  #
  # SCORE 93 — Story + Before/After + Gimmick Name (AD 5, Hook 1):
  #   "28 days ago, my blood sugar was at 210 and I couldn't eat a banana without a spike.
  #    Today? I'm at 95 and eat whatever I want — thanks to this homemade Japanese Ozempic made with cinnamon."
  #   → Extreme specificity (210→95, 28 days, banana) + tangible transformation + gimmick
  #
  # SCORE 93 — Identification + Sensory + Paradox (AD 9, Hook 2):
  #   "Still waking up thirsty at 3 AM with blood sugar above 180 — even taking Metformin?
  #    Then you need to hear this."
  #   → "Thirsty at 3 AM" is SO specific that every diabetic STOPS. Sensory identification.
  #
  # SCORE 93 — Dual Hook + Counterintuitive (AD 3, Hook 4):
  #   "My glucose was above 200 every morning... until I threw away the meds that supposedly controlled it."
  #   → "200 every morning" + "threw away meds" = double shock. Dual Hook technique.
  #
  # SCORE 92 — Alert + Proof + Mechanism (AD 1, Hook 2):
  #   "If you're over 50 and struggle with high blood sugar, never eat breakfast before doing this.
  #    Harvard researchers just exposed a hidden parasite feeding on your insulin this whole time."
  #   → Perfect 4-element stack: Filter + Alert + Proof + Mechanism.
  #
  # SCORE 92 — Consequence + Urgency + Benefit (AD 11, Hook 2):
  #   "Here's why waiting one more month to fix your blood sugar could cost you your vision,
  #    and the easiest way to reverse it starting tonight."
  #   → "Cost your vision" is terrifying consequence + real urgency + actionable benefit.
  #
  # SCORE 92 — Instruction + Benefit + Objection Break (AD 6-7):
  #   "Drink this Japanese tea before bed to drop your blood sugar below 100 — without giving up
  #    the foods you love."
  #   → Direct instruction + specific benefit + breaks biggest objection (restrictive diet).
  #
  # SCORE 91 — Story + Identifiable Pain + Open Loop (AD 4, Hook 3):
  #   "I used to prick my finger 4 times a day until I found this."
  #   → "Prick my finger 4 times" is REAL, specific pain every diabetic knows. "This" = open loop.
  #
  # SCORE 91 — Story + Dramatic Contrast + Gimmick (AD 6-7):
  #   "Yeah, I was heading straight for daily insulin injections for the rest of my life,
  #    but then I discovered a 2-minute trick that gave me my life back."
  #   → "Yeah" casual opening = UGC authenticity + dramatic before/after contrast.
  #
  # SCORE 91 — Question-Answer + Geographic + Temporal (AD 10):
  #   "Is it true that diabetics can eliminate sugar through urine? Yes, and there's a Japanese
  #    method that makes it happen in 72 hours."
  #   → Addictive Q&A format + specificity (72 hours) + geographic curiosity.
  #
  # SCORE 90 — Identification + Instruction + Curiosity (AD 2, Hook 2):
  #   "If your blood sugar won't go down no matter what you eat, do this before bed."
  #   → Perfect filter + "do this" opens loop. Simple, incisive, impossible to ignore.
  #
  # SCORE 90 — Benefit + Gimmick + Double Specificity (AD 5, Hook 3):
  #   "This homemade Japanese Ozempic dropped my blood sugar below 100 AND helped me lose
  #    10 pounds in 30 days."
  #   → Two benefits in one + concrete numbers + gimmick name.
  #
  # SCORE 90 — Question-Answer + Fear + Revelation (AD 10, Hook 2):
  #   "Is it true there's a parasite in your pancreas causing your diabetes? Yes, and it came
  #    from food you've been eating for years."
  #   → Deep fear (parasite) + surprising origin. Q&A format locks attention.

# ══════════════════════════════════════════════════════════════
# EXECUTION PHASES
# ══════════════════════════════════════════════════════════════

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 6.0: LOAD SOURCE
  # ══════════════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    agent: ad-writer-light-chief
    actions:
      - action: find_latest
        path: "squads/ad-writer-light/output/{niche}/"
        pattern: "ad-copies-*.md"
        priority: "cta > looped > pictured > upgraded > transmuted > generated > fullsend"
        note: "Pick up the LATEST output file regardless of which phase produced it."

      - action: read
        file: "{latest_output_file}"

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/synthesis-brief.md"
        on_missing: "Proceed without — infer avatar and niche context from ad content."

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/pattern-analysis.yaml"
        on_missing: "Extract mechanism names and power words from ad text directly."

      - action: log
        message: "SOURCE LOADED. {ad_count} ads found. Proceeding to hook analysis."

  # ══════════════════════════════════════════════════════
  # PHASE 6.1: HOOK ISOLATION + DIAGNOSIS
  # ══════════════════════════════════════════════════════
  - id: hook-diagnosis
    name: "Isolate and Diagnose Each Hook"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_isolate: |
        ISOLATE THE HOOK:
        - Identify the hook (first 1-3 sentences of the ad, typically first 5-15 seconds of spoken copy).
        - The hook ends where the body begins (after the initial attention-grab, before the story/education starts).
        - If no clear hook exists, flag as CRITICAL ERROR (Error #1: Generic / missing hook).
        - Separate hook from body. The body and CTA stay untouched.

      step_2_classify: |
        CLASSIFY THE HOOK:
        - Which of the 6 Master Types? (Curiosity, Alert, Story, Question, Proof, Benefit)
        - Which of the 27 Templates fits? (if applicable)
        - Is it a Combined Hook? (which types combined? which amplifier?)
        - Which Scroll Interrupter activated? (Relevance, Threat, Novelty, Reward)

      step_3_4component_audit: |
        AUDIT THE 4 COMPONENTS:
        For each component, mark: PRESENT (strong), PRESENT (weak), or MISSING.

        [ ] Component 1 — Trigger Word: Which word/phrase? Which category?
        [ ] Component 2 — Specificity: Which type(s)? (Numeric, Demographic, Temporal, Geographic, Result)
        [ ] Component 3 — Mechanism/Cause: Named? Creates curiosity?
        [ ] Component 4 — Benefit/Alert: Concrete? Motivating?

        Also assess:
        - Curiosity Loop: STRONG / MEDIUM / WEAK / ABSENT
        - Audience Filter: PRESENT / ABSENT
        - Gimmick Name: PRESENT (which?) / ABSENT
        - Emotional Frame: Which emotion set? (Fear, Curiosity, Hope, Anger, Relief, etc.)
        - Hook Length: Word count + estimated seconds. Within ideal range?

      step_4_5functions_check: |
        CHECK THE 5 SIMULTANEOUS FUNCTIONS:
        [ ] Function 1: STOPS THE SCROLL? Would this make a thumb pause in a crowded feed?
        [ ] Function 2: FILTERS THE AUDIENCE? Attracts target, repels non-target?
        [ ] Function 3: OPENS CURIOSITY LOOP? Creates mental itch that needs resolution?
        [ ] Function 4: SETS EMOTIONAL FRAME? Which emotion dominates?
        [ ] Function 5: MAKES IMPLICIT PROMISE? What does the prospect expect to learn?

      step_5_fatal_errors: |
        CHECK 20 FATAL ERRORS:
        For each error found, mark severity: CRITICAL / MODERATE / MINOR.

        [ ] Error 1: Generic hook (no specificity, no filter, no curiosity)
        [ ] Error 2: Sells before the hook should (product name, direct sale)
        [ ] Error 3: No curiosity loop (no reason to continue)
        [ ] Error 4: Too long (20+ seconds, 4-5 sentences)
        [ ] Error 5: No specificity (no numbers, no timeframes, no concrete results)
        [ ] Error 6: Doesn't filter audience ("everyone needs to see this")
        [ ] Error 7: Promise body doesn't fulfill
        [ ] Error 8: Cliche / overused ("You won't believe...")
        [ ] Error 9: No emotion (sounds like news report)
        [ ] Error 10: Advertising language ("Introducing the definitive solution")
        [ ] Error 11: Negative without exit (fear without hope = paralysis)
        [ ] Error 12: Reveals everything (no reason to continue)
        [ ] Error 13: Multiple subjects (diffuse focus)
        [ ] Error 14: Insults audience
        [ ] Error 15: No counterintuitive element (obvious is invisible)
        [ ] Error 16: Fake urgency in hook (urgency belongs in CTA)
        [ ] Error 17: Starts with product name
        [ ] Error 18: Copy-paste from competitor
        [ ] Error 19: No format adaptation (Expert tone in UGC, etc.)
        [ ] Error 20: Doesn't work without visual context

      step_6_body_coherence: |
        CHECK HOOK → BODY COHERENCE (5 checks):
        [ ] CHECK 1: Does the body FULFILL the hook's implicit promise?
        [ ] CHECK 2: Is the emotional tone maintained or evolving naturally?
        [ ] CHECK 3: Is the mechanism/cause from the hook explored in the body?
        [ ] CHECK 4: Is the demographic filtered in the hook the same addressed in the body?
        [ ] CHECK 5: Are there no factual contradictions between hook and body?

        Identify which of the 5 Transition Patterns is used:
        Direct Expansion / Personal Story / Identification / Shock→Explanation / Question→Answer

      step_8_score_original: |
        SCORE THE ORIGINAL HOOK (0-100):
        Apply the scoring framework with all 8 dimensions.
        Calculate weighted total. Classify: ELITE / STRONG / GOOD / MEDIOCRE / WEAK / CRITICAL.

  # ══════════════════════════════════════════════════════
  # PHASE 6.2: STRENGTHEN HOOK + OFFER VARIATIONS
  # ══════════════════════════════════════════════════════
  #
  # PHILOSOPHY: Same as loops/pictures/upgrade.
  # This phase does NOT "approve or reject" hooks. It does NOT throw away and rewrite.
  # It DIAGNOSES specific weaknesses in the existing hook and STRENGTHENS them.
  # If the hook is already strong, it stays AS-IS as the primary.
  # In ALL cases, 3 ALTERNATIVE hooks are offered as A/B testing options —
  # these are NOT replacements but additional creative approaches.
  # The original voice and creative choices are ALWAYS preserved.
  #
  - id: hook-strengthen
    name: "Strengthen Each Hook + Build Alternatives"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_strengthen_original: |
        FROM THE DIAGNOSIS (Phase 6.1), identify specific weaknesses:

        For each of the 4 hook components, classify:
        - STRONG: Leave untouched.
        - WEAK: Enhance THIS component only.
        - MISSING: Add it if it would genuinely improve the hook.

        STRENGTHEN by enhancing, not replacing:
        - If Trigger Word is weak: SWAP for a stronger one from the same category.
        - If Specificity is missing: ADD one specific detail (number, name, time).
        - If Mechanism/Cause is vague: SHARPEN with the niche's mechanism name.
        - If Benefit/Alert is generic: REPLACE with a specific, sensory payoff.

        If the hook has 0 weaknesses: change NOTHING. Tag as UNTOUCHED.
        The enhanced original (or untouched original) becomes the PRIMARY hook.

        RULES:
        - The enhanced hook must sound like the same person talking.
        - When in doubt between longer and shorter, choose shorter.
        - Prioritize SPECIFICITY above all. Vague hooks are the #1 killer.
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits), ZERO em dashes, voiceover-ready.

      step_2_build_3_alternatives: |
        BUILD 3 ALTERNATIVE HOOKS as A/B testing options.
        These are NOT replacements — they're additional creative approaches.

        Select 3 different TYPE x ANGLE combinations from:

        6 TYPES: Curiosity, Alert, Story, Question, Proof, Benefit
        27 ANGLES: Tips & Tricks, How-To, Promise, Alert, Personal Story,
        Discovery, Novelty, The One Thing, Social Proof, Conspiratorial,
        Curiosity, Expectation Break, The Big Mistake, Paradoxical Question,
        Contrarian, Prediction, Quick & Easy, Gossip, Before & After,
        Food Hack, True or False?, Quick Recipe, List, Solution Mechanism,
        Problem Mechanism, Fear & Extreme Consequences, Absurd Curiosity
        + ANGLE STACKING: combine 2-3 angles for multi-layered hooks

        RULES:
        - 3 alternatives, each using a DIFFERENT type AND angle than the primary.
        - Cover at least 3 of the 6 master types across primary + alternatives.
        - At least 1 alternative uses an advanced technique (Pattern Break, Reverse Hook, etc.).
        - At least 1 alternative uses ANGLE STACKING (2 angles combined).
        - At least 1 OPEN hook (no gimmick) and 1 SPECIFIC (with gimmick name).
        - For each, indicate TYPE, ANGLE(S), and IDEAL AD FORMAT.

        For each alternative, apply the MASTER FORMULA:
        [Trigger Word] + [Specificity] + [Mechanism] + [Benefit/Alert]

        Check the 5 FUNCTIONS: stops scroll, filters audience, opens curiosity loop,
        sets emotional frame, makes implicit promise the body fulfills.

        Match the AD FORMAT (UGC/Expert/Recipe/etc.) and MARKET SOPHISTICATION level.

        English (US) only.

        BATCH DISTRIBUTION: Across the batch, alternatives should cover at least
        4 different master types AND 6+ different angles. Maximum creative diversity.

      step_3_validate_and_score: |
        VALIDATE primary (enhanced/untouched) + 3 alternatives:
        - At least 2 of 4 components present per hook?
        - At least 1 scroll interrupter activated per hook?
        - Curiosity loop opened (closable in body)?
        - Tone matches ad format?
        - Works as pure text (no visual dependency)?
        - Hook→body transition must be smooth and natural?
        - Uses niche-specific mechanism names from references?
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits), ZERO em dashes?
        - Voiceover-ready?

        TRANSITION CHECK:
        - If hook→body transition feels broken after enhancement, adjust FIRST 1-2 sentences of body to bridge naturally.
        - Do NOT change the body's content, story, or arguments — only the transition sentence.

        PRESERVATION RULES:
        - Mechanism names UNCHANGED (reuse exact names from references, translated to English if reference was PT-BR)
        - Power words in hook PRESERVED (niche-specific trigger words)
        - Sub-persona framing (if present from Upgrade) UNCHANGED in body
        - Visual scenes (if present from Pictures) in body UNCHANGED
        - Rhythm/triplets/inflections (if present from Loops) in body UNCHANGED
        - CTA (if present from CTA revision) UNCHANGED
        - English-only output (no PT-BR anywhere in the ad copy)
        - Whatever length the ad has is preserved (no minimum enforced)
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits)
        - ZERO em dashes
        - NO inline annotations in ad copy text
        - Voiceover-ready: "hear/listening" not "read/reading"

        SCORE all 4 versions (primary + 3 alternatives), 0-100 each.
        Document: original score → enhanced score → delta.

        OUTPUT FORMAT (Format B — Multi-Hook, English-only):
        All 4 hooks are placed INSIDE the ad structure as labeled sections:
        - **Primary Hook (Revised):**
        - **Alternative Hook A:**
        - **Alternative Hook B:**
        - **Alternative Hook C:**
        - **Body:**
        - **CTA:**

        This transforms the ad from Format A (labeled **HOOK:** / **BODY:** / **CTA:**) to Format B (labeled sections above).
        The 4 hooks are FIRST-CLASS sections inside the ad, not metadata snippets.
        All subsequent revisions will detect Format B and apply their changes to ALL 4 hooks.
        The output is English (US) only. No PT-BR anywhere in the ad copy. No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) — those are retired.

  # ══════════════════════════════════════════════════════
  # PHASE 6.3: VALIDATE HOOK REVISION
  # ══════════════════════════════════════════════════════
  - id: validate-hook
    name: "Validate Hook Revision Quality"
    agent: ad-writer-light-chief
    repeat: "For each ad"
    actions:
      - action: validate
        checks:
          - "All hooks scored and evaluated"
          - "Hooks scoring >= 80: APPROVED without changes (tagged as APPROVED)"
          - "Hooks scoring 75-79: alternatives offered, original kept as valid option"
          - "Hooks scoring < 75: STRENGTHENED with surgical edits, 3 alternatives offered"
          - "Enhanced hooks have primary + 3 alternatives documented"
          - "Variations cover at least 3 of the 6 master types per ad"
          - "At least 4 different master types used as primaries across the batch"
          - "No type as primary more than 3 times in batch of 10"
          - "At least 1 advanced technique used per ad"
          - "At least 1 OPEN and 1 SPECIFIC (gimmick) hook per ad"
          - "Each variation has recommended ad format indicated"
          - "Authenticity verified across all hooks"
          - "Hook→body coherence verified for each ad (5 checks)"
          - "All hooks work as pure text (no visual dependency)"
          - "English-only output (no PT-BR in the ad copy)"
          - "All Format B labels are English (Primary Hook / Alternative Hook A/B/C / Body / CTA)"
          - "No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere"
          - "Mechanism names unchanged"
          - "Previous revision layers preserved (body and CTA untouched)"
          - "Ad length preserved (no minimum enforced)"
          - "ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy"
          - "ZERO em dashes in ad copy"
          - "No placeholder text, meta-commentary, or instructions in copy"
          - "Voiceover-ready (hear/listening, not read/reading)"

      - action: aggregate_scores
        instruction: |
          Calculate:
          - Average original hook score across all ads
          - Average primary revised hook score across all ads
          - Average improvement (delta)
          - Best hook (highest score)
          - Worst hook (lowest score, should still be >= 75)
          - Master type distribution (primaries): count per type
          - Advanced techniques used: count per technique
          - Total alternatives produced: {ad_count} x 3 = {total}

      - action: log
        message: "HOOK-GATE PASSED. All hooks revised and validated."

  # ══════════════════════════════════════════════════════
  # PHASE 6.4: OUTPUT
  # ══════════════════════════════════════════════════════
  - id: write-output
    name: "Write Hook-Revised Output"
    agent: ad-writer-light-chief
    actions:
      - action: write
        file: "output/{niche}/ad-copies-hooked-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — Hook Revision (Conversion Alchemist™)
          ## Generated: {date}
          ## Source: {source_file}
          ## System: Conversion Alchemist™ — 6 Master Types, 4-Component Anatomy

          ---

          ### Ad {N}: {ad_title_or_tag}

          **Status:** {APPROVED (>= 80, no changes) | ENHANCED (< 75, strengthened) | OPTIONAL (75-79, alternatives offered)}
          **Primary Hook Type:** {master_type or "ORIGINAL KEPT"} (template #{number} if applicable)
          **Primary Angle:** {angle_name}
          **Primary Technique:** {technique_name}
          **Recommended Format:** {UGC/Expert/Recipe/etc}
          **Original Score:** {original_score}/100 ({original_classification})
          **Primary Revised Score:** {revised_score}/100 ({revised_classification})
          **Improvement:** +{delta} points
          **Components Present:** {X/4} ({list which})
          **Scroll Interrupter:** {which activated}
          **Curiosity Loop:** {STRONG/MEDIUM/WEAK}
          **Gimmick Name:** {name or N/A}
          **Fatal Errors Fixed:** {count} ({error_numbers})

          **Primary Hook (Revised):**
          {enhanced primary hook text — surgical edits applied, English (US) only}

          **Alternative Hook A:**
          {alternative hook A text — different type x angle, English (US) only}

          **Alternative Hook B:**
          {alternative hook B text — different type x angle, English (US) only}

          **Alternative Hook C:**
          {alternative hook C text — different type x angle, English (US) only}

          **Body:**
          {body text UNTOUCHED — only transition sentence adjusted if needed, English (US) only}

          **CTA:**
          {CTA text UNTOUCHED, English (US) only}

          **Hook Scorecard (Primary):**
          | Dimension | Weight | Score | Weighted |
          |-----------|--------|-------|----------|
          | Scroll Stop Power | x2.5 | X/10 | XX/25 |
          | Curiosity Loop | x2 | X/10 | XX/20 |
          | Specificity | x1.5 | X/10 | XX/15 |
          | Audience Filter | x1 | X/10 | XX/10 |
          | Emotion Triggered | x1 | X/10 | XX/10 |
          | Body Coherence | x1 | X/10 | XX/10 |
          | Authenticity | x0.5 | X/10 | XX/5 |
          | Gimmick Name | x0.5 | X/10 | XX/5 |
          | **TOTAL** | | | **XX/100** |

          **Alternative Hook A — Type: {type} — Angle: {angle} — Format: {format} — Score: {score}/100**
          {hook text, English (US)}

          **Alternative Hook B — Type: {type} — Angle: {angle} — Format: {format} — Score: {score}/100**
          {hook text, English (US)}

          **Alternative Hook C — Type: {type} — Angle: {angle} — Format: {format} — Score: {score}/100**
          {hook text, English (US)}

          **A/B Test Recommendations:**
          - Test 1: {hook X} vs {hook Y} (tests {variable})
          - Test 2: {hook Z} vs {hook W} (tests {variable})

          ---

          (repeat for all ads)

          ## Aggregate Hook Scorecard
          | Metric | Value |
          |--------|-------|
          | Average Original Score | XX/100 |
          | Average Revised Score | XX/100 |
          | Average Improvement | +XX points |
          | Best Hook | Ad N (XX/100) |
          | Worst Hook | Ad N (XX/100) |
          | Ads at ELITE (90+) | X |
          | Ads at STRONG (80-89) | X |
          | Ads at GOOD (75-79) | X |
          | Ads APPROVED (no changes needed) | X |
          | Ads ENHANCED (surgically edited) | X |
          | Ads OPTIONAL (alternatives offered) | X |
          | Total Variations Produced | X |

          ## Master Type Distribution (Primaries)
          | Type | Count | Ads |
          |------|-------|-----|
          | Curiosity | X | Ad N, N |
          | Alert | X | Ad N, N |
          | Story | X | Ad N, N |
          | Question | X | Ad N, N |
          | Proof | X | Ad N, N |
          | Benefit | X | Ad N, N |

          ## Angle Distribution (Primaries)
          | Angle | Count | Ads |
          |-------|-------|-----|
          | (list only angles actually used, from the 27 available) |
          | {angle_name} | X | Ad N, N |
          | {angle_name} | X | Ad N, N |
          | ... | | |
          | **Stacked Angles** | X | Ad N (angle1 + angle2) |

          ## Advanced Techniques Used
          | Technique | Count | Ads |
          |-----------|-------|-----|
          | Pattern Break | X | Ad N |
          | Curiosity Loop Stack | X | Ad N |
          | Reverse Hook | X | Ad N |
          | Dual Hook | X | Ad N |
          | Belief Ladder | X | Ad N |
          | Combined Hook | X | Ad N |

          ## Fatal Errors Fixed (Summary)
          | Error | Occurrences | Severity |
          |-------|-------------|----------|
          | {error_name} | X | CRITICAL/MODERATE/MINOR |

      - action: present
        content: |
          ════════════════════════════════════════════════
          HOOK REVISION COMPLETE — Conversion Alchemist™
          ════════════════════════════════════════════════

          OUTPUT: output/{niche}/ad-copies-hooked-{YYYYMMDD-HHmm}.md

          RESULTS:
          - {ad_count} hooks analyzed, scored, and enhanced
          - {ad_count} primary hooks + {ad_count x 3} alternatives produced (1 enhanced primary + 3 per ad)
          - Average improvement: +{delta} points
          - Average primary revised score: {avg_revised}/100
          - {elite_count} ELITE hooks, {strong_count} STRONG hooks
          - {type_count} different master types used as primaries
          - {technique_count} advanced techniques applied
          - {errors_fixed} fatal errors fixed

          TOP 3 HOOKS: {top_3_with_scores}

          Pipeline complete.

      - action: log
        message: "HOOK REVISION DELIVERED. {ad_count} ads with optimized hooks."
```
