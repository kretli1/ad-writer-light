# revise-triggers

Revise Trigger Word Vocabulary using the Conversion Alchemist™ system — 18 trigger categories, block-by-block usage map, gimmick name engineering, and optimized lexical enhancements per ad.

```yaml
task:
  id: revise-triggers
  name: "Trigger Alchemist (Phase 7)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*triggers {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} is provided (e.g., *triggers diabetes), proceed immediately.
    - If {niche} is NOT provided, list niches that have output and ASK user.
    - Once niche is confirmed, go full YOLO.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It analyzes, scores, and ENHANCES the TRIGGER WORD VOCABULARY of each ad.
    Hook structure stays intact. CTA structure stays intact. Body structure stays intact.
    Only the LEXICAL CHOICES (word selection) are enhanced — swapping weak/generic words
    for more powerful trigger words that activate stronger emotional, cognitive, and
    behavioral responses.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (three labels **HOOK:** / **BODY:** / **CTA:**) or Format B
    (4 labeled hooks + Body + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A.
    - If Format B: enhance trigger vocabulary in ALL 4 hooks + Body + CTA. All labeled sections preserved.
    - If Format A: enhance trigger vocabulary across the **HOOK:** / **BODY:** / **CTA:** sections.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    REVISES the trigger word vocabulary of each ad using the Conversion Alchemist™ system.
    Does NOT create new ads — enhances the existing word choices only.
    Every ad is scanned word-by-word against 18 trigger categories, mapped against the
    Usage Map (which categories belong in which blocks), scored 0-100, checked for
    then enhanced with stronger trigger words injected into
    weak spots and generic words swapped for more powerful alternatives.
    Hook, body, and CTA STRUCTURE stay untouched. Only the WORDS WITHIN those
    structures are upgraded.

    Trigger words are the atomic unit of persuasion — the individual words and phrases
    that activate specific psychological responses in the listener. Discovery triggers
    create curiosity. Alert triggers activate protection instinct. Sensory words create
    vivid mental images. Action words create movement. The right trigger word in the
    right block at the right moment is the difference between an ad that converts
    and one that gets scrolled past.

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
      description: "Emotional blueprint for richer trigger context"
    pattern_analysis:
      file: "data/{niche}/pattern-analysis.yaml"
      required: false
      on_missing: "Proceed without — extract mechanism names and power words from ad text"
      description: "Decoded patterns for mechanism names, enemy, and trigger words"

  outputs:
    output_ads:
      file: "output/{niche}/ad-copies-triggers-{YYYYMMDD-HHmm}.md"
      description: "Ads with enhanced trigger vocabulary, scored and optimized"

# ══════════════════════════════════════════════════════════════
# THE CONVERSION ALCHEMIST™ SYSTEM — TRIGGER WORD REVISION FRAMEWORK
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
# - The trigger word CATEGORIES stay the same. Only the surface content changes.
#
# ══════════════════════════════════════════════════════════════
# CREATIVE FREEDOM PRINCIPLE
# ══════════════════════════════════════════════════════════════
#
# This framework is a DIAGNOSTIC LENS, not a creative straitjacket.
# The 18 trigger categories, scoring, and usage map exist to IDENTIFY weaknesses —
# not to force every ad into the same vocabulary.
#
# CORE RULES OF CREATIVE FREEDOM:
#
#   1. THE AD'S VOICE IS SACRED.
#      If the original ad has a distinctive voice, tone, rhythm, or personality,
#      PRESERVE IT. Enhanced trigger words must sound like the same person chose
#      stronger words — never like a thesaurus replaced them. A casual UGC ad
#      stays casual. An expert ad stays precise. The vocabulary upgrade must be
#      INVISIBLE — the enhanced version reads like the original was always that good.
#
#   2. IF THE VOCABULARY IS ALREADY STRONG, DON'T TOUCH IT.
#      An ad that already uses powerful trigger words in the right blocks
#      needs ZERO changes. Tag it as UNTOUCHED, document the score, and move on.
#      Over-triggering kills authenticity. The agent's job is to strengthen
#      WEAK vocabulary, not to touch every word for the sake of touching it.
#
#   3. MAX THREE TO FIVE SWAPS PER BLOCK.
#      Over-triggering is the number one risk of this revision phase.
#      A body with too many "power words" reads like a marketing textbook,
#      not a real person talking. If a block already has two to three strong
#      triggers, adding more makes it WORSE, not better. Less is more.
#
#   4. AUTHENTICITY OVER TRIGGER DENSITY.
#      A sentence that sounds like a real person talking and uses one natural
#      trigger word is ALWAYS better than a sentence stuffed with five trigger
#      words that sounds artificial. The "read-aloud test" (voiceover test)
#      overrides the trigger density scorecard. If it sounds forced, pull back.
#
#   5. VARIETY ACROSS THE BATCH IS MANDATORY.
#      If all ten ads end up using the same discovery triggers and the same
#      alert triggers after revision, the batch is creatively dead. Each ad
#      should draw from DIFFERENT trigger subcategories and word banks.
#      Vary the lexical texture across the batch.
#
#   6. SENSORY WORDS ARE THE HIGHEST-PRIORITY INJECTION.
#      Category seven (Sensory Words) creates the most visceral listener response.
#      When choosing where to inject triggers, sensory words should be the FIRST
#      category considered. They transform abstract claims into concrete experiences.
#      "My health improved" becomes "I wake up without thirst, sleep through the
#      night, have energy to carry my grandson."
#
#   7. THE SCORING SYSTEM REWARDS NATURALNESS.
#      "Authenticity" is a full ten-point dimension in the scoring framework.
#      An ad that nails natural voice with moderate trigger density will outscore
#      an ad with maximum trigger density that sounds robotic. The scoring is
#      designed to REWARD restraint, not punish it.
#
#   8. KNOW WHEN TO DO LESS.
#      A short UGC testimonial does not need all eighteen categories represented.
#      A recipe-format ad does not need deep conspiracy vocabulary. A casual
#      friend-to-friend ad does not need scientific authority triggers.
#      Match the trigger vocabulary to the FORMAT and TONE — do not stretch
#      a simple format to accommodate every category. Surgical swaps over
#      unnecessary density. Less is often more.

framework:

  # ─────────────────────────────────────────────
  # WHAT ARE TRIGGER WORDS AND WHY THEY MATTER
  # ─────────────────────────────────────────────
  # Trigger words are the ATOMIC UNIT of persuasion — individual words and short
  # phrases that activate specific psychological, emotional, or behavioral responses
  # in the listener's brain BEFORE conscious processing kicks in.
  #
  # The right trigger word:
  #   - Activates the amygdala (emotional brain) before the prefrontal cortex (rational brain)
  #   - Creates involuntary mental images, emotional responses, or physical sensations
  #   - Compels the listener to keep listening (forward momentum)
  #   - Makes abstract concepts CONCRETE and VIVID
  #
  # The wrong trigger word (or generic vocabulary):
  #   - Allows the rational brain to dismiss the message
  #   - Creates no mental images, no emotional response
  #   - Lets the listener disengage without friction
  #   - Keeps everything abstract and forgettable
  #
  # GOLDEN RULE OF TRIGGER WORDS:
  #   Every word in an ad is either PULLING the listener forward or LETTING them go.
  #   There is no neutral ground. Generic words are invisible. Trigger words are magnetic.
  #   The job of this revision is to replace invisible words with magnetic ones —
  #   without making the ad sound like a thesaurus wrote it.

  # ─────────────────────────────────────────────
  # THE 18 TRIGGER WORD CATEGORIES
  # ─────────────────────────────────────────────

  # ═══════════════════════════════════════════════
  # CATEGORY 1 — DISCOVERY TRIGGERS (curiosity + surprise)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's novelty-seeking circuitry.
  # When the listener encounters a discovery trigger, the brain releases dopamine
  # in anticipation of new information. This creates the "I need to know more" response.
  #
  # SUBCATEGORY 1.1 — Revelation:
  #   Words: revealed, exposed, leaked, discovered, uncovered, unmasked,
  #          decoded, unearthed, brought to light, finally understood
  #   Function: Signal that hidden information is being made public
  #   Best in: Hooks, Enemy block, Solution block
  #
  # SUBCATEGORY 1.2 — Secret/Hidden:
  #   Words: secret, hidden, banned, forbidden, censored, suppressed,
  #          underground, classified, off-limits, behind closed doors,
  #          kept from you, they don't want you to know
  #   Function: Create forbidden-fruit effect — the brain values hidden info more
  #   Best in: Hooks, Enemy block, CTA (censorship urgency)
  #
  # SUBCATEGORY 1.3 — Novelty/Strangeness:
  #   Words: strange, bizarre, unusual, unexpected, mysterious, peculiar,
  #          unheard-of, never-before-seen, counterintuitive, little-known
  #   Function: Break pattern recognition — the brain flags unusual info as important
  #   Best in: Hooks (scroll interrupter), Solution block
  #
  # SUBCATEGORY 1.4 — Ease/Simplicity:
  #   Words: simple, easy, fast, instant, automatic, effortless, natural,
  #          straightforward, no-brainer, obvious
  #   Function: Reduce perceived complexity — brain prefers easy paths
  #   Best in: Solution block, Objection break, CTA
  #
  # WHERE DISCOVERY TRIGGERS BELONG:
  #   - Hooks (primary): Open curiosity loops with revelation/secret language
  #   - Body opening: Signal that new information is coming
  #   - Enemy block: "Discovered" the real cause, "exposed" the truth
  #   - Solution block: "Simple" method, "easy" to do
  #   - CTA: "Secret" video, "hidden" information

  # ═══════════════════════════════════════════════
  # CATEGORY 2 — ALERT TRIGGERS (protection instinct)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's threat-detection system.
  # Alert triggers hijack the amygdala's fear response, making the listener
  # hyper-attentive and unable to look away. Survival instinct overrides scrolling.
  #
  # SUBCATEGORY 2.1 — Prohibition/Command:
  #   Words: never, stop, don't, avoid, attention, warning, beware,
  #          do not, quit, cease, immediately, urgent
  #   Function: Command language triggers automatic obedience response
  #   Best in: Alert hooks, Agitation block opening
  #
  # SUBCATEGORY 2.2 — Danger/Threat:
  #   Words: dangerous, toxic, deadly, harmful, devastating, silent,
  #          invisible, lurking, insidious, corrosive, fatal, irreversible,
  #          ticking time bomb, eroding, deteriorating
  #   Function: Activate fight-or-flight response — impossible to ignore
  #   Best in: Agitation block, Enemy block, Consequence urgency in CTA
  #
  # SUBCATEGORY 2.3 — Error/Deception:
  #   Words: mistake, wrong, lie, myth, scam, fraud, illusion, trap,
  #          misleading, deceptive, false, fake, hoax, sham
  #   Function: Activate cognitive dissonance — "have I been wrong this whole time?"
  #   Best in: Alert hooks, Enemy block (invalidating old solutions)
  #
  # WHERE ALERT TRIGGERS BELONG:
  #   - Alert hooks: "Never do this", "Stop eating this", "Warning"
  #   - Agitation block: "Dangerous", "toxic", "devastating", "silent killer"
  #   - Enemy block: "The lie you were told", "the myth that keeps you sick"
  #   - Consequence CTAs: "Each day you wait, the damage worsens"

  # ═══════════════════════════════════════════════
  # CATEGORY 3 — CURIOSITY TRIGGERS (mental itch)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Create an information gap the brain MUST close.
  # Curiosity triggers exploit the brain's hatred of incomplete information.
  # Once a curiosity loop is opened, the brain experiences actual discomfort
  # until the loop is closed. This is the engine of forward momentum.
  #
  # SUBCATEGORY 3.1 — Demonstrative/Interrogative Pronouns:
  #   Words: this, that, why, how, what, which, who, where, when
  #   Function: Point at unnamed thing — brain demands identification
  #   Examples:
  #     "This common breakfast food is destroying your metabolism"
  #     "What doctors are hiding about your morning routine"
  #     "Why everything you know about [topic] is wrong"
  #   Best in: Hooks, block openings throughout body
  #
  # SUBCATEGORY 3.2 — Numbers/Quantifiers:
  #   Words: three foods, seven seconds, ninety-three percent, the number one,
  #          the single biggest, the top five, zero, one hundred percent,
  #          exactly three, only two, the first
  #   Function: Specificity creates curiosity — "which 3 foods? which 7 seconds?"
  #   RULE: All numbers MUST be spelled out as words (zero standalone numeric digits (medical acronyms like GLP-1, A1C, type 2 keep digits))
  #   Best in: Hooks, Proof block, Solution block
  #
  # SUBCATEGORY 3.3 — Temporal:
  #   Words: before bed, every morning, in the first day, in three weeks,
  #          after forty, by next month, within hours, overnight, at dawn,
  #          since childhood, for decades
  #   Function: Time specificity creates "when exactly?" curiosity + urgency
  #   Best in: Hooks, Proof block (temporal progression), Solution block
  #
  # SUBCATEGORY 3.4 — Geographic/Ethnic:
  #   Words: Japanese, Swedish, from Okinawa, ancestral, ancient, Amazonian,
  #          Mediterranean, Tibetan, from a remote village, indigenous,
  #          traditional, passed down for generations
  #   Function: Exotic origin creates mystery + implied hidden knowledge
  #   Best in: Hooks (gimmick names), Solution block, Mechanism presentation
  #
  # WHERE CURIOSITY TRIGGERS BELONG:
  #   - Hooks (primary): "This", "these three foods", "why", "what"
  #   - Body block openings: "Here's what most people don't realize..."
  #   - Proof block: specific numbers, temporal progression
  #   - Throughout body: maintain open loops with demonstrative pronouns

  # ═══════════════════════════════════════════════
  # CATEGORY 4 — IDENTIFICATION TRIGGERS (this is about ME)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Make the listener feel personally targeted.
  # Identification triggers activate the brain's self-referential processing.
  # When the listener feels "this is about ME specifically," attention becomes
  # locked and they cannot look away.
  #
  # SUBCATEGORY 4.1 — Demographic Filter:
  #   Words/Phrases: if you, for those who, for anyone over, as a [role],
  #                  I'm [age], when you're a [identity], for women/men who,
  #                  if you've ever, for people like us
  #   Function: Self-selection — the right audience thinks "that's me"
  #   Best in: Hook audience filter, Body opening
  #
  # SUBCATEGORY 4.2 — Identifiable Experiences:
  #   Words/Phrases: know that feeling, tired of, stuck in, frustrated with,
  #                  fed up with, can't seem to, no matter what you try,
  #                  been through, struggled with, dealt with, lived with
  #   Function: Mirror the listener's lived experience — instant recognition
  #   Best in: Empathy block, Body opening, Hook (story type)
  #
  # SUBCATEGORY 4.3 — Relational/Family:
  #   Words/Phrases: my family, my kids, my grandkids, my wife, my husband,
  #                  people I love, the ones who count on me, my mother,
  #                  my daughter, my partner, the people around me
  #   Function: Shift motivation from self to loved ones — deepest emotional lever
  #   Best in: Empathy block, Agitation block (Level 5 family impact),
  #            Transformation block, CTA (future projection)
  #
  # WHERE IDENTIFICATION TRIGGERS BELONG:
  #   - Hook audience filter: "If you're a [demographic] struggling with..."
  #   - Empathy block: identifiable experiences + relational words
  #   - Agitation block (Level 5): family/relational impact
  #   - Body opening: demographic filter + identifiable experiences
  #   - Transformation block: relational words (family sees the change)

  # ═══════════════════════════════════════════════
  # CATEGORY 5 — PROOF & AUTHORITY TRIGGERS (credibility)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's trust-building circuitry.
  # Proof triggers override the listener's default skepticism by signaling
  # that credible sources validate the claims being made.
  #
  # SUBCATEGORY 5.1 — Scientific Sources:
  #   Words: study, research, scientists, published, clinical, peer-reviewed,
  #          laboratory, data, findings, evidence, trial, experiment, analysis
  #   Function: Scientific vocabulary triggers automatic credibility response
  #   Best in: Proof block, Solution block (mechanism credibility)
  #
  # SUBCATEGORY 5.2 — Authority Figures:
  #   Words: doctor, specialist, Harvard, Johns Hopkins, endocrinologist,
  #          cardiologist, researcher, professor, Nobel laureate, expert,
  #          leading, world-renowned, Mayo Clinic, Stanford
  #   Function: Authority figures transfer their credibility to the claim
  #   Best in: Proof hooks, Proof block, Solution block
  #
  # SUBCATEGORY 5.3 — Social Proof:
  #   Words: thousands, millions, went viral, phenomenon, everyone's talking about,
  #          trending, shared by, testimonials, community, movement,
  #          people like you, growing every day
  #   Function: Herd behavior — "if everyone's doing it, it must work"
  #   Best in: CTA (social mirror), Proof block, Hooks
  #
  # SUBCATEGORY 5.4 — Numeric Results:
  #   Words/Phrases: from X to Y, in X days, below [threshold], X percent
  #                  more effective, dropped by, increased by, stabilized at,
  #                  went from... to..., in just [period], measurably
  #   Function: Specific numbers create tangibility and believability
  #   RULE: All numbers MUST be spelled out as words (zero standalone numeric digits (medical acronyms like GLP-1, A1C, type 2 keep digits))
  #   Best in: Proof block, Hook specificity, CTA (results promise)
  #
  # WHERE PROOF TRIGGERS BELONG:
  #   - Proof hooks: "Study from Harvard reveals..."
  #   - Proof block: all subcategories (scientific + authority + social + numeric)
  #   - Solution block: authority figures validate the mechanism
  #   - CTA: social proof ("thousands already using") + numeric results

  # ═══════════════════════════════════════════════
  # CATEGORY 6 — EMOTIONAL TRIGGERS (emotional responses)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Bypass rational processing and directly activate emotional centers.
  # Emotional triggers are the most powerful category because they activate
  # the amygdala BEFORE the prefrontal cortex can analyze. By the time the
  # rational brain kicks in, the emotional response is already established.
  #
  # SUBCATEGORY 6.1 — Impact/Shock:
  #   Words: breakthrough, revolutionary, shocking, devastating, insane,
  #          jaw-dropping, mind-blowing, unbelievable, staggering, explosive
  #   Function: Create immediate emotional spike — impossible to ignore
  #   Best in: Hooks, Solution reveal, Proof block
  #
  # SUBCATEGORY 6.2 — Mystery/Secret:
  #   Words: secret, hidden, forbidden, censored, whispered, underground,
  #          off the record, behind the scenes, what they don't tell you,
  #          the truth behind
  #   Function: Forbidden knowledge effect — brain values hidden info exponentially more
  #   Best in: Hooks, Enemy block, CTA censorship urgency
  #
  # SUBCATEGORY 6.3 — Urgency/Importance:
  #   Words: urgent, critical, essential, vital, crucial, life-changing,
  #          now or never, can't wait, time-sensitive, before it's too late,
  #          this changes everything
  #   Function: Create temporal pressure — brain prioritizes urgent info
  #   Best in: CTA, Agitation block, Hooks
  #
  # SUBCATEGORY 6.4 — Validation/Confirmation:
  #   Words: proven, guaranteed, verified, tested, real, confirmed,
  #          backed by, validated, documented, demonstrated, established
  #   Function: Reduce skepticism by confirming claims as verified
  #   Best in: Proof block, Solution block, CTA
  #   NOTE: "Guaranteed" and "proven" require context — use with specific evidence, never as absolute claims
  #
  # SUBCATEGORY 6.5 — Pain/Suffering:
  #   Words: struggle, agony, frustration, despair, guilt, shame, fear,
  #          exhaustion, helplessness, defeat, humiliation, anguish,
  #          trapped, suffocating, drowning
  #   Function: Activate pain avoidance circuitry — the brain will do anything
  #             to escape pain, especially pain it's currently feeling
  #   Best in: Empathy block, Agitation block, Body opening
  #
  # SUBCATEGORY 6.6 — Hope/Relief:
  #   Words: hope, relief, freedom, finally, solution, recover, restore,
  #          renew, breakthrough, salvation, liberation, rebirth, second chance,
  #          at last, light at the end
  #   Function: After pain activation, hope creates the pull toward action
  #   Best in: Solution block, Transformation block, CTA (emotional close)
  #
  # WHERE EMOTIONAL TRIGGERS BELONG:
  #   - Throughout the entire ad — every block uses emotional triggers
  #   - Hooks: Impact/Shock (6.1) + Mystery/Secret (6.2)
  #   - Empathy block: Pain/Suffering (6.5)
  #   - Agitation block: Pain/Suffering (6.5) + Urgency (6.3)
  #   - Enemy block: Impact/Shock (6.1) + Mystery (6.2)
  #   - Solution block: Hope/Relief (6.6) + Validation (6.4)
  #   - Proof block: Validation (6.4)
  #   - Transformation block: Hope/Relief (6.6)
  #   - CTA: Urgency (6.3) + Hope/Relief (6.6)

  # ═══════════════════════════════════════════════
  # CATEGORY 7 — SENSORY WORDS (vivid mental images)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's sensory cortex — create experiences,
  # not just information. When the listener encounters sensory words, the
  # same brain regions activate as if they were ACTUALLY experiencing the
  # sensation. This is the most powerful tool for making ads memorable.
  #
  # SUBCATEGORY 7.1 — Visual:
  #   Words: clear, bright, dark, blurry, visible, glowing, fading,
  #          sparkling, shadowy, vivid, pale, radiant, dim, crystal-clear,
  #          transparent, opaque, blinding
  #   Function: Activate visual cortex — listener "sees" the scene
  #   Best in: Transformation block, Empathy block (current state), Future projection
  #
  # SUBCATEGORY 7.2 — Tactile/Physical:
  #   Words: soft, hard, hot, cold, heavy, needle, sting, sharp, burning,
  #          numb, tingling, throbbing, crushing, feather-light, rough,
  #          smooth, pulsing, aching
  #   Function: Activate somatosensory cortex — listener "feels" physically
  #   Best in: Agitation block (pain), Empathy block, Transformation block
  #
  # SUBCATEGORY 7.3 — Gustatory/Olfactory:
  #   Words: sweet, salty, delicious, fresh, bitter, sour, savory, aromatic,
  #          rancid, mouthwatering, crispy, rich, bland, flavorful
  #   NOTE: Specific food names create COMPLETE sensory images by themselves:
  #         "Lasagna with garlic bread" triggers visual + gustatory + olfactory simultaneously
  #   Function: Activate taste/smell processing — vivid, primal response
  #   Best in: Transformation block (freedom to eat), Empathy block (restriction pain),
  #            Proof block (specific meal descriptions in results)
  #
  # SUBCATEGORY 7.4 — Temporal/Rhythmic:
  #   Words: instant, slow, gradual, sudden, daily, overnight, in a heartbeat,
  #          crawling, racing, ticking, moment by moment, week by week
  #   Function: Create temporal texture — listener experiences the passage of time
  #   Best in: Proof block (temporal progression), Agitation (slow deterioration),
  #            Transformation (progressive improvement)
  #
  # SUBCATEGORY 7.5 — Energetic/Vital:
  #   Words: energy, vitality, drained, recharged, vibrant, alive, sluggish,
  #          buzzing, explosive, depleted, wired, exhausted, renewed,
  #          boundless, unstoppable
  #   Function: Activate embodied cognition — listener "feels" energy state
  #   Best in: Transformation block, Empathy block (current state),
  #            Solution block (what the mechanism restores)
  #
  # WHERE SENSORY WORDS BELONG:
  #   - Empathy block: tactile pain, energetic depletion, visual deterioration
  #   - Agitation block: physical consequences (tactile), temporal decay
  #   - Transformation block: ALL five sensory subcategories (the richest block)
  #   - Proof block: sensory before/after descriptions
  #   - CTA future projection: visual + energetic + gustatory

  # ═══════════════════════════════════════════════
  # CATEGORY 8 — ACTION WORDS (movement, transformation, power)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Create a sense of MOVEMENT and AGENCY.
  # Action words transform passive description into dynamic narrative.
  # They make the listener feel that change is happening NOW, not someday.
  #
  # SUBCATEGORY 8.1 — Activation Verbs:
  #   Words: unlock, release, activate, trigger, ignite, awaken, switch on,
  #          jumpstart, spark, unleash, fire up, power up, turn on, kickstart
  #   Function: Create a sense of latent potential being released
  #   Best in: Solution block, CTA ("unlock what's already yours")
  #
  # SUBCATEGORY 8.2 — Elimination Verbs:
  #   Words: eliminate, cleanse, destroy, eradicate, purge, purify, flush,
  #          wipe out, clear, dissolve, neutralize, remove, expel, banish
  #   Function: Create a sense of the enemy being defeated
  #   Best in: Enemy block (what the solution does to the enemy), Mechanism block
  #
  # SUBCATEGORY 8.3 — Potentiation Verbs:
  #   Words: turbocharge, amplify, accelerate, maximize, multiply, boost,
  #          supercharge, intensify, double, triple, skyrocket, surge, enhance
  #   Function: Create a sense of exponential improvement
  #   Best in: Solution block (what the mechanism boosts), Proof block (results)
  #
  # SUBCATEGORY 8.4 — Transformation Verbs:
  #   Words: transform, reverse, restore, recover, regenerate, reset,
  #          rebuild, renew, revive, reboot, reclaim, recalibrate, rewire
  #   Function: Create a sense of fundamental change — not just improvement, but rebirth
  #   Best in: Transformation block, Solution block, CTA
  #
  # WHERE ACTION WORDS BELONG:
  #   - Solution block: activation verbs (what the mechanism does)
  #   - Enemy block (mechanism of defeat): elimination verbs
  #   - Mechanism block: activation + elimination combined
  #   - Transformation block: transformation verbs
  #   - CTA: activation ("unlock") + transformation ("restore")

  # ═══════════════════════════════════════════════
  # CATEGORY 9 — URGENCY & SCARCITY TRIGGERS
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Compress the decision timeline.
  # Urgency triggers override the brain's default "I'll think about it later"
  # response by creating perceived time pressure.
  #
  # SUBCATEGORY 9.1 — Temporal Urgency:
  #   Words/Phrases: now, today, immediately, next twenty-four hours,
  #                  last chance, before midnight, right now, this instant,
  #                  while you still can, before it expires, limited time
  #   Function: Create time-based pressure to act
  #   Best in: CTA, Agitation block (temporal consequences)
  #
  # SUBCATEGORY 9.2 — Scarcity Urgency:
  #   Words/Phrases: limited, few, last, running out, exclusive access,
  #                  only X spots left, almost gone, while supplies last,
  #                  first come first served, closing soon
  #   Function: Create quantity-based pressure — fear of missing out
  #   Best in: CTA, Closing
  #
  # SUBCATEGORY 9.3 — Censorship/Removal Urgency:
  #   Words/Phrases: taken down, removed, censored, suppressed, industry pressure,
  #                  they keep taking it down, mysteriously disappears,
  #                  won't last long, tried to silence, reported
  #   Function: Combine urgency with conspiracy — creates rebellion + time pressure
  #   Best in: CTA (most powerful urgency type), Enemy block
  #
  # SUBCATEGORY 9.4 — Consequence Urgency:
  #   Words/Phrases: each day you wait, damage worsens, irreversible, permanent,
  #                  getting worse as you read this, the longer you wait,
  #                  compounding, accumulating, point of no return
  #   Function: Make inaction feel more dangerous than action
  #   Best in: Agitation block (consequence dimension), CTA
  #
  # ─────────────────────────────────────────────────
  # MANDATORY REASON RULE (NON-NEGOTIABLE) — applies to ALL of Category 9:
  #   EVERY urgency/scarcity trigger you inject MUST be paired with a credible,
  #   clear, easy-to-explain WHY. Never drop a bare scarcity/urgency word ("limited",
  #   "closing soon", "they keep taking it down") without an adjacent reason the
  #   listener can grasp in one breath and find plausible.
  #     - 9.1 Temporal: state WHY the deadline exists (access window closes, launch test ends).
  #     - 9.2 Scarcity: state WHY supply is limited (hand-made batches, weekly onboarding cap, supplier allocation).
  #     - 9.3 Censorship: state WHY it gets removed (platform flags the claim, industry pressure, reported).
  #     - 9.4 Consequence: state WHY it worsens (damage compounds, point of no return nears).
  #   If no credible reason can be stated for a claim, DELETE the claim — do not ship
  #   reason-less urgency. `[[feedback_justified_scarcity_urgency]]`
  # ─────────────────────────────────────────────────
  #
  # WHERE URGENCY TRIGGERS BELONG:
  #   - Agitation block: consequence urgency (9.4) — "each day you wait..."
  #   - CTA (primary): all four types, stacked (minimum two types)
  #   - Most powerful CTA combo: Censorship/Removal (9.3) + Consequence (9.4)

  # ═══════════════════════════════════════════════
  # CATEGORY 10 — EASE & ACCESSIBILITY TRIGGERS
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Eliminate perceived barriers to action.
  # The brain constantly calculates effort-vs-reward. Ease triggers shift
  # this calculation dramatically in favor of action by reducing perceived effort
  # to near zero.
  #
  # SUBCATEGORY 10.1 — Ease of Execution:
  #   Words/Phrases: simple, two minutes, three steps, at home, from your couch,
  #                  my grandma can do it, no experience needed, just one thing,
  #                  literally takes seconds, plug and play, set it and forget it
  #   Function: Collapse perceived effort to near zero
  #   Best in: Objection break block, CTA risk reversal, Solution block
  #
  # SUBCATEGORY 10.2 — Financial Accessibility:
  #   Words/Phrases: free, costs less than coffee, three-dollar ingredients,
  #                  already have at home, zero cost, pennies a day,
  #                  cheaper than your morning latte, no investment needed
  #   Function: Eliminate financial barrier — "I can afford this"
  #   Best in: CTA risk reversal, Objection break, Solution block
  #
  # SUBCATEGORY 10.3 — Requirement Elimination:
  #   Words/Phrases: no diet, no gym, no exercise, no pills, no side effects,
  #                  no commitment, no credit card, no email required,
  #                  no special equipment, no prior knowledge, no subscription
  #   Function: Systematically remove every "but what about..." objection
  #   Best in: Objection break block, CTA risk reversal
  #
  # WHERE EASE TRIGGERS BELONG:
  #   - Objection break block: ease of execution + requirement elimination
  #   - CTA risk reversal: financial accessibility + requirement elimination
  #   - Solution block: ease of execution ("simple method")

  # ═══════════════════════════════════════════════
  # CATEGORY 11 — EXCLUSIVITY & STATUS TRIGGERS
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's social hierarchy circuitry.
  # Exclusivity triggers make the listener feel they are part of a select
  # group — or that they COULD be, if they act. This triggers both FOMO
  # and aspirational identity.
  #
  # WORDS:
  #   exclusive, VIP, selected, chosen, insider, elite, premium, pioneer,
  #   first, early adopter, inner circle, founding member, by invitation only,
  #   not for everyone, handpicked, privileged
  #
  # PHRASES:
  #   "This isn't for everyone..."
  #   "Only if you're serious..."
  #   "If you're still listening, you're ready..."
  #   "Most people won't do this. But you're not most people."
  #   "This is for the ones who are done settling."
  #
  # WHERE EXCLUSIVITY TRIGGERS BELONG:
  #   - CTA exclusivity frame: qualify the listener before the action instruction
  #   - Closing: "If you're still here, you're different"
  #   - Solution block: "This isn't widely available..."

  # ═══════════════════════════════════════════════
  # CATEGORY 12 — CONSPIRACY & REBELLION TRIGGERS
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Activate the brain's tribal and justice circuits.
  # Conspiracy triggers create an "us vs. them" dynamic where the listener
  # becomes an ally in a fight against a powerful enemy. This is one of the
  # strongest engagement triggers because it combines identity, anger, and purpose.
  #
  # SUBCATEGORY 12.1 — Conspiracy Vocabulary:
  #   Words: hide, suppress, censor, industry, Big Pharma, system, billions,
  #          profits, cover-up, agenda, lobby, payoff, silence, control,
  #          monopoly, cartel, collusion, rigged
  #   Function: Create a powerful external enemy that justifies action
  #   Best in: Enemy block, CTA censorship urgency
  #
  # SUBCATEGORY 12.2 — Rebellion Vocabulary:
  #   Words: challenge, fight, expose, break free, escape, truth, genuine,
  #          real, authentic, unfiltered, raw, uncensored, rebel, defy,
  #          stand up, refuse, resist, reclaim
  #   Function: Transform the listener from passive consumer to active rebel
  #   Best in: CTA (clicking = act of rebellion), Enemy block
  #
  # WHERE CONSPIRACY TRIGGERS BELONG:
  #   - Enemy block: conspiracy vocabulary (who profits from your suffering)
  #   - CTA censorship urgency: "They keep taking this down..."
  #   - CTA common enemy technique: "Click as an act of defiance"

  # ═══════════════════════════════════════════════
  # CATEGORY 13 — AMPLIFIERS & CONNECTORS
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Intensify existing triggers and maintain forward momentum.
  # Amplifiers multiply the power of adjacent words. Connectors create
  # logical and emotional bridges that keep the listener moving forward.
  #
  # SUBCATEGORY 13.1 — Intensity Amplifiers:
  #   Words: extremely, incredibly, literally, completely, absolutely,
  #          utterly, totally, genuinely, truly, so...that, ridiculously,
  #          insanely, wildly, overwhelmingly
  #   Function: Multiply the emotional charge of the word they modify
  #   Best in: Anywhere — applied to other trigger words for extra power
  #   WARNING: Overuse kills credibility. Max two to three per block.
  #
  # SUBCATEGORY 13.2 — Contrast Connectors:
  #   Words: but, however, while, instead of, different from, until,
  #          on the other hand, yet, except, unlike, contrary to, whereas
  #   Function: Create cognitive contrast — brain pays attention to pivots
  #   Best in: Enemy → Solution transition, Agitation → Hope transition
  #
  # SUBCATEGORY 13.3 — Consequence Connectors:
  #   Words: so, therefore, that's why, which means, resulting in,
  #          because of this, as a result, consequently, this is why,
  #          and that's exactly why
  #   Function: Create cause-effect chains — listener follows the logic naturally
  #   Best in: Solution block (why the mechanism works), CTA (why you should act)
  #
  # SUBCATEGORY 13.4 — Temporal Amplifiers:
  #   Words: finally, already, now, suddenly, since then, at last, eventually,
  #          for the first time, from that moment, immediately after, right away
  #   Function: Create temporal landmarks that mark turning points in the narrative
  #   Best in: Solution block ("finally"), Transformation block ("since then"),
  #            Proof block ("from that moment")
  #
  # WHERE AMPLIFIERS BELONG:
  #   - Throughout the entire ad — they MODIFY other triggers
  #   - But MAX two to three per block to preserve naturalness
  #   - Contrast connectors at every block transition (Empathy→Agitation, Enemy→Solution)
  #   - Consequence connectors in Solution and CTA blocks
  #   - Temporal amplifiers at narrative turning points

  # ═══════════════════════════════════════════════
  # CATEGORY 14 — TRANSITION PHRASES (by function)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Maintain forward momentum between blocks.
  # Transition phrases are the "invisible glue" that prevents the ad from
  # feeling like disconnected sections. Each transition phrase has a specific
  # FUNCTION — it does not just connect, it PULLS the listener forward.
  #
  # FUNCTION GROUP 14.1 — Introduce Problems:
  #     "Here's the thing..."
  #     "What nobody tells you is..."
  #     "The truth is..."
  #     "Here's what really happens..."
  #     "But there's something else going on..."
  #     "What most people don't realize is..."
  #
  # FUNCTION GROUP 14.2 — Present Solutions:
  #     "But here's the good news..."
  #     "That's when I discovered..."
  #     "Everything changed when..."
  #     "The solution was surprisingly simple..."
  #     "But here's where it gets interesting..."
  #     "What I found was the opposite of everything I'd been told..."
  #
  # FUNCTION GROUP 14.3 — Build Credibility:
  #     "And the science backs it up..."
  #     "Don't just take my word for it..."
  #     "Researchers at [institution] found..."
  #     "The results speak for themselves..."
  #     "Even my doctor was surprised..."
  #     "Studies published in [journal] show..."
  #
  # FUNCTION GROUP 14.4 — Handle Objections:
  #     "I know what you're thinking..."
  #     "If you're skeptical, I get it..."
  #     "Look, when I first heard about it, I didn't believe it either..."
  #     "Before you say 'but I can't...'..."
  #     "You must be wondering..."
  #     "It might sound too good to be true, but..."
  #
  # FUNCTION GROUP 14.5 — Create Urgency:
  #     "But here's the catch..."
  #     "And I need to warn you..."
  #     "The problem is, this won't last..."
  #     "Every day you wait..."
  #     "I'm not sure how long this will be available..."
  #     "Fair warning..."
  #
  # FUNCTION GROUP 14.6 — Transition to CTA:
  #     "So here's the deal..."
  #     "That's exactly why..."
  #     "After so many people asked..."
  #     "So I need you to do something..."
  #     "I decided to share..."
  #     "That's why I insist..."
  #
  # FUNCTION GROUP 14.7 — Introduce Proof/Results:
  #     "And it works. See..."
  #     "The results shocked me..."
  #     "In the first week..."
  #     "I didn't believe it until I saw my numbers..."
  #     "You know what happened next?"
  #     "And here's what blew my mind..."
  #
  # FUNCTION GROUP 14.8 — Introduce Transformation:
  #     "You know what's funny?"
  #     "And here's the crazy part..."
  #     "And the most incredible thing?"
  #     "Now?"
  #     "Fast forward to today..."
  #     "And the best part?"
  #
  # WHERE TRANSITION PHRASES BELONG:
  #   - Between EVERY pair of body blocks
  #   - At the opening of each new section
  #   - NEVER more than one transition phrase per block boundary
  #   - Must feel NATURAL — not formulaic

  # ═══════════════════════════════════════════════
  # CATEGORY 15 — ENEMY & ROOT CAUSE VOCABULARY
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Give the enemy a vivid, specific, visceral identity.
  # Generic enemies ("toxins", "bad habits") create no emotional response.
  # Specific, vivid enemy vocabulary makes the listener FEEL the enemy
  # as a tangible threat they can visualize and hate.
  #
  # SUBCATEGORY 15.1 — Internal Biological Enemies:
  #   Words/Phrases: hidden parasite, dormant virus, blocked pathway,
  #                  depleted hormone, metabolic lock, chronic inflammation,
  #                  gut dysbiosis, rogue cells, damaged receptors,
  #                  hormonal hijack, enzymatic shutdown, neural blockage
  #   Best in: Enemy block (health/wellness niches)
  #
  # SUBCATEGORY 15.2 — External Enemies:
  #   Words/Phrases: environmental toxin, food additive, hidden ingredient,
  #                  medication side effect, modern lifestyle, processed chemical,
  #                  industrial pollutant, artificial sweetener, preservative,
  #                  endocrine disruptor, microplastic
  #   Best in: Enemy block (external cause narrative)
  #
  #   NICHE ADAPTATION:
  #   - Business: outdated strategy, algorithm change, market manipulation,
  #     hidden fee, platform update, industry disruption, data silo
  #   - Relationships: toxic pattern, attachment wound, cultural programming,
  #     past trauma echo, communication block, trust erosion
  #   - Beauty: ingredient toxicity, wrong pH, internal inflammation,
  #     collagen degradation trigger, hormonal imbalance, UV damage cascade
  #   - Fitness: metabolic lock, cortisol cycle, leptin resistance,
  #     gut bacteria imbalance, sleep disruption cascade, insulin spike loop
  #   - Finance: hidden fee, compound interest trap, inflation erosion,
  #     behavioral bias, lifestyle creep, debt spiral, tax leakage
  #
  # SUBCATEGORY 15.3 — Enemy Action Verbs:
  #   Words: feeds on, devours, steals, hijacks, infiltrates, destroys,
  #          blocks, sabotages, disguises, corrupts, paralyzes, drains,
  #          starves, suffocates, poisons, erodes, dismantles
  #   Function: Give the enemy AGENCY — it's not passive, it's actively attacking
  #   Best in: Enemy block (describing HOW the enemy works)
  #
  # WHERE ENEMY VOCABULARY BELONGS:
  #   - Enemy block (primary): all three subcategories combined
  #   - Hooks (alert/discovery type): enemy name as curiosity trigger
  #   - Agitation block: enemy action verbs (what it's doing to you NOW)

  # ═══════════════════════════════════════════════
  # CATEGORY 16 — MECHANISM & SOLUTION VOCABULARY
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Make the solution sound scientific, novel, and inevitable.
  # The mechanism vocabulary transforms a simple solution into a credible,
  # exciting discovery that the listener has never encountered before.
  #
  # SUBCATEGORY 16.1 — Mechanism Verbs:
  #   Words: activate, trigger, eliminate, purge, reset, restore, unlock,
  #          regenerate, accelerate, reverse, rebalance, recalibrate,
  #          reboot, rewire, replenish, optimize, harmonize
  #   Function: Describe what the mechanism DOES — active, powerful, specific
  #   Best in: Solution block, Mechanism presentation
  #
  # SUBCATEGORY 16.2 — Mechanism Targets:
  #   Words/Phrases: natural production of [hormone], organ capacity,
  #                  basal metabolism, hormonal balance, regulation of [metric],
  #                  cellular repair, neural pathways, immune response,
  #                  energy production, detox pathways, absorption rate
  #   Function: Give the mechanism a specific TARGET — what it acts upon
  #   Best in: Solution block (what the mechanism restores/activates)
  #
  #   NICHE ADAPTATION:
  #   - Business: conversion rate, customer acquisition cost, revenue pipeline,
  #     lead quality, brand authority, market positioning
  #   - Fitness: metabolic rate, muscle recovery, hormonal optimization,
  #     fat oxidation, workout efficiency, sleep quality
  #   - Finance: savings rate, investment returns, debt reduction velocity,
  #     cash flow, net worth trajectory, tax efficiency
  #
  # SUBCATEGORY 16.3 — Solution Descriptors:
  #   Words: natural, organic, ancestral, Japanese, simple, powerful, free,
  #          homemade, science-based, clinically studied, plant-based,
  #          time-tested, ancient, pure, raw, bioavailable, potent
  #   Function: Position the solution as credible + accessible + desirable
  #   Best in: Solution block, Hooks (gimmick names), CTA (value promise)
  #
  # WHERE MECHANISM VOCABULARY BELONGS:
  #   - Solution block (primary): all three subcategories combined
  #   - Hooks: solution descriptors in gimmick names
  #   - Proof block: mechanism targets (what was measured and improved)

  # ═══════════════════════════════════════════════
  # CATEGORY 17 — OBJECTION BREAK VOCABULARY
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Preemptively destroy every barrier the listener's brain
  # constructs to avoid taking action. The brain generates objections
  # automatically — objection break vocabulary intercepts them before
  # they solidify.
  #
  # SUBCATEGORY 17.1 — "Without + Objection" Phrases:
  #     "No diet", "No gym", "No pills", "No side effects",
  #     "No cost", "No commitment", "No equipment", "No experience",
  #     "No medication", "No restriction", "No waiting", "No risk"
  #   Function: Systematically eliminate each perceived barrier
  #   Best in: Objection break block, CTA risk reversal
  #
  # SUBCATEGORY 17.2 — "Don't Need" Phrases:
  #     "No experience needed", "No credit card", "No email",
  #     "Don't need to leave home", "Don't need a doctor's visit",
  #     "Don't need special tools", "Don't need anyone's help",
  #     "Don't need to change your routine"
  #   Function: Flip the effort equation — "you don't need ANYTHING extra"
  #   Best in: Objection break block, CTA
  #
  # SUBCATEGORY 17.3 — Universal Inclusion Phrases:
  #     "Works at any age", "Even my seventy-eight-year-old grandma",
  #     "No matter how long you've struggled", "Regardless of your starting point",
  #     "Whether you're twenty or eighty", "Even if you've tried everything",
  #     "Even if nothing else has worked", "If I can do it, anyone can"
  #   Function: Destroy the "it won't work for ME" objection
  #   Best in: Objection break block, Proof block (social proof)
  #
  # WHERE OBJECTION BREAK VOCABULARY BELONGS:
  #   - Objection break block (primary): all three subcategories
  #   - CTA risk reversal: "without + objection" + "don't need" phrases
  #   - Proof block: universal inclusion as social proof

  # ═══════════════════════════════════════════════
  # CATEGORY 18 — GIMMICK NAMES (formulas & vocabulary)
  # ═══════════════════════════════════════════════
  #
  # FUNCTION: Give the mechanism a memorable, curiosity-generating name
  # that sounds like a real discovery — not a marketing invention.
  # A strong gimmick name alone can be the hook of an entire ad.
  #
  # MASTER FORMULA:
  #   [Modifier] + [Object/Location/Time] + [Action/Secret/Method]
  #
  # MODIFIER BANKS:
  #   Geographic: Japanese, Swedish, Amazonian, Mediterranean, Tibetan,
  #               Okinawan, Korean, Swiss, Hawaiian, Icelandic
  #   Temporal: Ancient, Ancestral, Forgotten, Lost, Rediscovered,
  #             Traditional, Time-tested, Centuries-old, Prehistoric
  #   Descriptive: Hidden, Secret, Forbidden, Simple, Powerful, Natural,
  #                Silent, Invisible, Underground, Banned
  #   Numeric: Three-second, Seven-day, Two-ingredient, Five-minute,
  #            Single, Triple, Double, One-step
  #
  # OBJECT/BASE BANKS:
  #   Foods: cinnamon, turmeric, ginger, honey, vinegar, lemon, garlic,
  #          green tea, oat, avocado, coconut, chia, flaxseed
  #   Elements: mineral, enzyme, compound, extract, essence, elixir,
  #             tincture, oil, powder, crystal, salt
  #   Body Parts/Processes: insulin, metabolism, cortisol, leptin, thyroid,
  #                         gut flora, mitochondria, telomeres, stem cells,
  #                         circadian rhythm, hormonal cascade
  #   Objects: ritual, routine, recipe, formula, protocol, method, trick,
  #            technique, hack, system, blueprint, shortcut
  #
  # ACTION/FUNCTION BANKS:
  #   Words: Ritual, Method, Trick, Secret, Reset, Cleanse, Formula, Protocol,
  #          Hack, Fix, Switch, Flush, Detox, Boost, Breakthrough, Discovery
  #
  # ASSEMBLY EXAMPLES:
  #   [Japanese] + [Cinnamon] + [Ritual] = "Japanese Cinnamon Ritual"
  #   [Ancient] + [Gut Flora] + [Reset] = "Ancient Gut Flora Reset"
  #   [Three-Second] + [Metabolism] + [Trick] = "Three-Second Metabolism Trick"
  #   [Hidden] + [Enzyme] + [Protocol] = "Hidden Enzyme Protocol"
  #
  # QUALITY CHECKLIST FOR GIMMICK NAMES:
  #   [ ] Is it memorable? (Can you remember it after reading once?)
  #   [ ] Does it generate curiosity? ("What is that?")
  #   [ ] Does it sound credible? (Not too outlandish)
  #   [ ] Does it imply a mechanism? (Suggests HOW it works)
  #   [ ] Is it specific? (Not generic like "health method")
  #   [ ] Does it contain a modifier? (Geographic/Temporal/Descriptive)
  #
  # WHERE GIMMICK NAMES BELONG:
  #   - Hooks (primary): the gimmick name IS the curiosity trigger
  #   - Solution block: formal introduction of the mechanism name
  #   - CTA: reference to the gimmick name as the thing to discover
  #
  # CRITICAL RULE: Mechanism names MUST come FROM the input reference ads.
  # Never invent new gimmick names during trigger revision. Only STRENGTHEN
  # existing names or verify they follow the master formula.

  # ─────────────────────────────────────────────
  # USAGE MAP — WHICH CATEGORIES IN WHICH AD BLOCK
  # ─────────────────────────────────────────────
  #
  # This map defines which trigger categories SHOULD be present in each ad block.
  # During diagnosis, compare actual trigger presence against this map to identify gaps.
  #
  # HOOK:
  #   Primary: Cat 1 (Discovery), Cat 2 (Alert), Cat 3 (Curiosity),
  #            Cat 4 (Identification), Cat 5 (Proof/Authority)
  #   Secondary: Cat 18 (Gimmick Names)
  #   Expected density: HIGH — the hook is the most trigger-dense block
  #
  # BODY — EMPATHY BLOCK:
  #   Primary: Cat 4 (Identification) — especially 4.2 (experiences) + 4.3 (relational)
  #   Secondary: Cat 6.5 (Pain/Suffering), Cat 7 (Sensory — current state)
  #   Expected density: MODERATE — triggers serve connection, not persuasion
  #
  # BODY — AGITATION BLOCK:
  #   Primary: Cat 2.2 (Danger/Threat), Cat 9.4 (Consequence Urgency)
  #   Secondary: Cat 7 (Sensory — pain), Cat 6 (Fear/Pain emotions)
  #   Expected density: HIGH — agitation needs visceral trigger language
  #
  # BODY — ENEMY BLOCK:
  #   Primary: Cat 15 (Enemy Vocabulary) — all subcategories
  #   Secondary: Cat 12 (Conspiracy), Cat 1 (Discovery — "exposed", "revealed")
  #   Specific: Cat 15.3 (Enemy Action Verbs — "feeds on", "hijacks", "destroys")
  #   Expected density: HIGH — the enemy must be vivid and tangible
  #
  # BODY — SOLUTION BLOCK:
  #   Primary: Cat 16 (Mechanism Vocabulary), Cat 8 (Action Words)
  #   Secondary: Cat 6.6 (Hope/Relief), Cat 18 (Gimmick Names), Cat 10 (Ease)
  #   Expected density: HIGH — solution verbs must create movement
  #
  # BODY — PROOF BLOCK:
  #   Primary: Cat 5 (Proof/Authority) — all subcategories
  #   Secondary: Cat 5.4 (Numeric Results), Cat 6.4 (Validation), Cat 13 (Amplifiers)
  #   Expected density: MODERATE — credibility triggers, not emotional ones
  #
  # BODY — TRANSFORMATION BLOCK:
  #   Primary: Cat 7 ALL subcategories (Sensory — this is THE sensory block)
  #   Secondary: Cat 6.6 (Hope/Relief), Cat 4.3 (Relational), Cat 8.4 (Transformation Verbs)
  #   Expected density: VERY HIGH — transformation must be FELT, not just described
  #
  # BODY — OBJECTION BREAK BLOCK:
  #   Primary: Cat 17 ("Without + Objection") — all subcategories
  #   Secondary: Cat 10 (Ease/Accessibility), Cat 17.3 (Universal Inclusion)
  #   Expected density: MODERATE — systematic elimination of barriers
  #
  # CTA:
  #   Primary: Cat 9 (Urgency/Scarcity) — 2+ types stacked
  #   Secondary: Cat 10 (Ease/Risk Reversal), Cat 11 (Exclusivity),
  #              Cat 12 (Conspiracy/Censorship), Cat 14.6 (CTA Transitions),
  #              Cat 6.6 (Hope/Relief)
  #   Expected density: HIGH — CTA must trigger action

  # ─────────────────────────────────────────────
  # ─────────────────────────────────────────────
  # SCORING FRAMEWORK (0-100)
  # ─────────────────────────────────────────────
  scoring:
    dimensions:
      - name: "Trigger Density"
        weight: 2
        scale: "0-10"
        max: 20
        description: "Right trigger categories present in the right blocks (per Usage Map)?"
      - name: "Trigger Variety"
        weight: 1.5
        scale: "0-10"
        max: 15
        description: "Spread across categories, no over-reliance on one? Multiple subcategories used?"
      - name: "Sensory Vividness"
        weight: 1.5
        scale: "0-10"
        max: 15
        description: "Cat 7 usage — can you SEE, FEEL, TASTE the scenes described?"
      - name: "Emotional Activation"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Cat 6 — does the vocabulary MOVE the listener emotionally?"
      - name: "Action Verb Power"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Cat 8 — do verbs create MOVEMENT and AGENCY?"
      - name: "Naturalness"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Do the trigger words feel organic in context, not forced or out of place?"
      - name: "Authenticity"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Does it still sound like a real person, not a thesaurus or persuasion manual?"
      - name: "Gimmick Name Quality"
        weight: 0.5
        scale: "0-10"
        max: 5
        description: "Cat 18 — memorable, curiosity-generating, follows master formula?"
      - name: "Transition Smoothness"
        weight: 0.5
        scale: "0-10"
        max: 5
        description: "Cat 14 — do transitions pull the listener forward naturally?"
    total: 100
    classification:
      - range: "90-100"
        label: "ELITE"
        action: "Arsenal-level vocabulary. Deploy immediately."
      - range: "80-89"
        label: "STRONG"
        action: "Minor gaps in one to two categories. Publishable."
      - range: "70-79"
        label: "GOOD"
        action: "Some blocks using generic vocabulary. Worth enhancing."
      - range: "60-69"
        label: "MEDIOCRE"
        action: "Multiple blocks with weak word choices. Needs revision."
      - range: "50-59"
        label: "WEAK"
        action: "Vocabulary actively hurting conversion. Priority revision."
      - range: "0-49"
        label: "CRITICAL"
        action: "Generic vocabulary. Urgent revision."

# ══════════════════════════════════════════════════════════════
# EXECUTION PHASES
# ══════════════════════════════════════════════════════════════

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 7.0: LOAD SOURCE
  # ══════════════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    agent: ad-writer-light-chief
    actions:
      - action: find_latest
        path: "squads/ad-writer-light/output/{niche}/"
        pattern: "ad-copies-*.md"
        priority: "hooked > cta > body > looped > pictured > upgraded > transmuted > generated > fullsend"
        note: "Pick up the LATEST output file regardless of which phase produced it."

      - action: read
        file: "{latest_output_file}"

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/synthesis-brief.md"
        on_missing: "Proceed without — infer avatar and niche context from ad text."

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/pattern-analysis.yaml"
        on_missing: "Proceed without — extract mechanism names and power words from ad text."

      - action: log
        message: "SOURCE LOADED. {ad_count} ads found. Proceeding to trigger vocabulary analysis."

  # ══════════════════════════════════════════════════════
  # PHASE 7.1: TRIGGER VOCABULARY DIAGNOSIS (per ad)
  # ══════════════════════════════════════════════════════
  - id: trigger-diagnosis
    name: "Diagnose Trigger Vocabulary Per Ad"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_scan: |
        SCAN EVERY WORD AND PHRASE AGAINST THE 18 CATEGORIES:
        For each word/phrase in the ad, identify:
        - Which trigger category does it belong to? (1-18)
        - Which subcategory specifically?
        - Is it STRONG (powerful, specific, vivid) or GENERIC (weak, vague, forgettable)?

      step_2_map: |
        MAP WHICH CATEGORIES ARE PRESENT IN WHICH BLOCKS:
        Using the Usage Map from the framework, create a block-by-category matrix:

        | Block | Cat Present | Cat Expected | Gaps |
        |-------|-------------|--------------|------|
        | Hook | {list} | 1,2,3,4,5,18 | {missing} |
        | Empathy | {list} | 4,6.5,7 | {missing} |
        | Agitation | {list} | 2.2,9.4,7,6 | {missing} |
        | Enemy | {list} | 15,12,1,15.3 | {missing} |
        | Solution | {list} | 16,8,6.6,18,10 | {missing} |
        | Proof | {list} | 5,5.4,6.4,13 | {missing} |
        | Transformation | {list} | 7(all),6.6,4.3,8.4 | {missing} |
        | Objection Break | {list} | 17,10,17.3 | {missing} |
        | CTA | {list} | 9,10,11,12,14.6,6.6 | {missing} |

      step_3_identify_gaps: |
        IDENTIFY GAPS:
        For each block, which categories SHOULD be present (per Usage Map) but are MISSING?
        Prioritize gaps by:
        1. CRITICAL: Primary category completely absent from its expected block
        2. MODERATE: Primary category present but weak/generic
        3. MINOR: Secondary category missing (nice-to-have)

      step_4_identify_weak_spots: |
        IDENTIFY WEAK SPOTS:
        For each trigger word currently in the ad, assess:
        - Is this the STRONGEST word available in its category?
        - Is there a more powerful alternative that sounds natural in context?
        - Is this word GENERIC when a SPECIFIC alternative exists?
        Examples of generic → powerful swaps:
          "good" → "shocking", "surprising", "jaw-dropping"
          "method" → "secret ritual", "hidden protocol", "ancient trick"
          "works" → "eliminates", "destroys", "reverses", "restores"
          "bad" → "devastating", "toxic", "insidious", "corrosive"
          "important" → "critical", "vital", "life-changing", "essential"

      step_5_flag_authenticity: |
        FLAG AUTHENTICITY ISSUES (thesaurus syndrome):
        Check if the ad ALREADY has too many power words that kill natural voice.
        Signs of over-triggering:
        - Three or more amplifiers in a single sentence
        - Every noun modified by an extreme adjective
        - Sentences that sound like they came from a persuasion textbook
        - Loss of conversational tone
        If authenticity issues found: note them. The enhancement phase must
        NOT make these worse — and should ideally fix them.

      step_7_score_original: |
        SCORE THE ORIGINAL VOCABULARY (0-100):
        Apply the scoring framework with all 9 dimensions.
        Calculate weighted total. Classify: ELITE / STRONG / GOOD / MEDIOCRE / WEAK / CRITICAL.

  # ══════════════════════════════════════════════════════
  # PHASE 7.2: STRENGTHEN TRIGGER VOCABULARY (per ad)
  # ══════════════════════════════════════════════════════
  #
  # PHILOSOPHY: Same as loops/pictures/upgrade/body/cta/hook.
  # This phase does NOT "approve or reject" vocabulary. It does NOT throw away and rewrite.
  # It DIAGNOSES specific lexical weaknesses and STRENGTHENS them surgically.
  # Strong trigger words stay untouched. Weak/generic words get swapped.
  # Missing categories get injected. The original voice is ALWAYS preserved.
  # If the vocabulary is already strong, this phase makes ZERO or near-zero changes.
  #
  - id: trigger-strengthen
    name: "Strengthen Trigger Vocabulary Per Ad"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_inject_missing_categories: |
        FOR EACH BLOCK MISSING ITS RECOMMENDED TRIGGER CATEGORIES:
        - INJECT one to two trigger words/phrases from the right category
        - Weave them INTO existing text naturally — do not bolt on
        - The injection must feel like the word was always there
        - Priority order: Sensory (Cat 7) first, then Action (Cat 8),
          then Emotional (Cat 6), then Discovery (Cat 1)
        - CAPS LOCK RULE: every INJECTED word or phrase MUST be written in ALL CAPS
          in the final ad copy. This visually flags the new trigger word for the
          user's review. Multi-word phrases get the whole phrase in CAPS.

        EXAMPLES OF NATURAL INJECTION (with CAPS LOCK on injected words):
          BEFORE: "My health got worse over time"
          AFTER:  "My energy DRAINED SLOWLY, WEEK BY WEEK, until I could barely get through the day"
          → Injected: "DRAINED" (Cat 7.5 energetic), "SLOWLY, WEEK BY WEEK" (Cat 7.4 temporal)

          BEFORE: "The real problem is something in your food"
          AFTER:  "The real culprit is a HIDDEN PARASITE that FEEDS ON your insulin"
          → Injected: "HIDDEN" (Cat 1.2), "PARASITE" (Cat 15.1), "FEEDS ON" (Cat 15.3)

      step_2_swap_generic_for_powerful: |
        FOR EACH GENERIC TRIGGER WORD IDENTIFIED IN DIAGNOSIS:
        - SWAP for a more powerful alternative from the same category
        - ONLY if the swap sounds NATURAL in context
        - If the swap sounds forced, keep the original
        - CAPS LOCK RULE: every SWAPPED-IN word or phrase MUST be written in ALL CAPS
          in the final ad copy. The original (swapped-out) word is GONE — only the
          new word appears, and it appears in CAPS. Multi-word replacements get the
          whole phrase in CAPS.

        SWAP RULES:
        - The replacement must fit the ad's TONE (casual UGC ≠ expert authority)
        - The replacement must fit the BLOCK (agitation words ≠ solution words)
        - MAX three to five swaps per block — over-swapping kills authenticity
        - Test each swap with the voiceover test: "Would a real person say this?"
        - Every new/replacement word renders in CAPS LOCK in the output

        EXAMPLES OF SWAPS (with CAPS LOCK on the new word):
          BEFORE: "It was really bad and I felt tired all the time"
          AFTER:  "It was DEVASTATING and I felt DRAINED all the time"
          → Swapped: "really bad" → "DEVASTATING", "tired" → "DRAINED"

          BEFORE: "I tried a new method that worked"
          AFTER:  "I tried a BREAKTHROUGH method that TRANSFORMED everything"
          → Swapped: "new" → "BREAKTHROUGH", "worked" → "TRANSFORMED everything"

      step_3_strengthen_gimmick_names: |
        IF the gimmick name is WEAK or MISSING:
        - STRENGTHEN using the Master Formula: [Modifier] + [Object] + [Action]
        - Check the modifier banks, object banks, and action banks
        - Ensure the name is memorable, curiosity-generating, and credible
        - CRITICAL: Mechanism names come FROM the input reference ads.
          Only strengthen existing names — never invent new ones.

        IF the gimmick name is already strong: change NOTHING.

      step_5_strengthen_transitions: |
        IF transitions between blocks are WEAK or MISSING:
        - ADD transition phrases from Category 14 at block boundaries
        - Choose transitions that match the ad's function at that point:
          Problem intro → Group 14.1
          Solution reveal → Group 14.2
          Proof section → Group 14.3 or 14.7
          Objection → Group 14.4
          Urgency → Group 14.5
          CTA → Group 14.6
          Transformation → Group 14.8
        - MAX two to three added transitions per ad. Over-gluing kills flow.
        - If transitions are already smooth: change NOTHING.

      step_6_rules: |
        ENHANCEMENT RULES:
        - MAX three to five trigger swaps per block. Over-triggering kills authenticity.
        - The ad must still sound like a PERSON, not a persuasion manual.
        - If a block already has strong trigger vocabulary, change NOTHING.
        - Sensory words (Cat 7) are the highest-priority injection.
        - Preserve the ad's voice, tone, rhythm, and personality.
        - CAPS LOCK RULE (MANDATORY): every word or phrase that is INJECTED or
          SWAPPED-IN by this revision MUST appear in ALL CAPS in the final ad copy.
          Words that were NOT changed stay in their original case. This is a visual
          diff so the user can see exactly which words the trigger revision touched.
          Multi-word replacements get the entire phrase in CAPS. Applies to every
          block (hook, body, CTA) and to any added transition phrases or strengthened
          gimmick-name words.
        - EN-US only (no PT-BR output).
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy.
        - ZERO em dashes in ad copy.
        - Mechanism names from references — never invent new ones.
        - Voiceover-ready: "hear/listening" not "read/reading".
        - No inline annotations in ad copy text.

  # ══════════════════════════════════════════════════════
  # PHASE 7.3: VALIDATE TRIGGER ENHANCEMENT (per ad)
  # ══════════════════════════════════════════════════════
  - id: trigger-validate
    name: "Validate Trigger Enhancement Per Ad"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_voice_check: |
        VOICE CHECK: Does the enhanced version still sound like the same person?
        Read both versions (original and enhanced) aloud. If the enhanced version
        sounds like a different person wrote it, PULL BACK the changes that broke the voice.

      step_2_density_check: |
        DENSITY CHECK: Is the ad over-triggered?
        Count trigger words per block. If any block has more than five to seven
        triggers in a short paragraph, reduce. Authenticity must be preserved.
        The ad must sound natural, not like a trigger word checklist.

      step_3_coverage_check: |
        COVERAGE CHECK: Do all blocks have their recommended categories?
        Re-run the block-by-category matrix from Phase 7.1.
        Verify that the injections and swaps filled the gaps identified.
        Note any remaining gaps that could not be filled without breaking voice.


      step_5_seamlessness_check: |
        SEAMLESSNESS CHECK: Does the enhanced version read like the original
        was always that good? The changes should be INVISIBLE.
        If any enhancement stands out as "obviously added," smooth it or remove it.

      step_6_standard_checks: |
        STANDARD CHECKS:
        - English (US) only — no PT-BR output
        - Mechanism names: preserved from references, not invented
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy
        - ZERO em dashes in ad copy
        - Voiceover-ready: "hear/listening" not "read/reading"
        - No inline annotations in ad copy text
        - No placeholder text or meta-commentary in copy

      step_7_caps_lock_check: |
        CAPS LOCK CHECK (MANDATORY):
        - Every INJECTED trigger word/phrase must appear in ALL CAPS in the output
        - Every SWAPPED-IN trigger word/phrase must appear in ALL CAPS in the output
        - Words that were NOT changed by this revision stay in their original case
        - Mechanism names and medical acronyms (GLP-1, A1C, type 2, etc.) stay in
          their normal form and are NOT treated as swapped words even if they appear
          near CAPS words
        - If the diff between original and enhanced shows a changed word that is
          NOT in CAPS → FIX by uppercasing that word before writing output
        - If a word is in CAPS but was NOT changed from the original → FIX by
          restoring its original case
        - The final output must read as a clean visual diff: CAPS = touched by
          this revision, normal case = untouched

  # ══════════════════════════════════════════════════════
  # PHASE 7.4: SCORE ENHANCED VOCABULARY (per ad)
  # ══════════════════════════════════════════════════════
  - id: trigger-score
    name: "Score Enhanced Vocabulary Per Ad"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_score: |
        SCORE THE ENHANCED VOCABULARY (0-100):
        Apply the scoring framework with all 9 dimensions to the enhanced version.
        Calculate weighted total. Classify: ELITE / STRONG / GOOD / MEDIOCRE / WEAK / CRITICAL.

      step_2_document_delta: |
        DOCUMENT THE IMPROVEMENT:
        - Original score → Enhanced score → Delta
        - The score measures IMPROVEMENT, not pass/fail.
        - If the original was already strong (80+) and the delta is small or zero,
          that's a SUCCESS — it means the vocabulary didn't need much work.

      step_3_count_changes: |
        COUNT AND CATEGORIZE CHANGES:
        - Trigger words injected: count per category
        - Swaps made: count (generic → powerful)
        - Blocks enhanced: count
        - Blocks enhanced: list which blocks were touched
        - Trigger category coverage: X/18 categories present in the ad

  # ══════════════════════════════════════════════════════
  # PHASE 7.5: OUTPUT
  # ══════════════════════════════════════════════════════
  - id: write-output
    name: "Write Trigger-Revised Output"
    agent: ad-writer-light-chief
    actions:
      - action: write
        file: "output/{niche}/ad-copies-triggers-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — Trigger Word Revision (Conversion Alchemist™)
          ## Generated: {date}
          ## Source: {source_file}
          ## System: Conversion Alchemist™ — 18-Category Trigger Vocabulary

          ---

          ### Ad {N}: {ad_title_or_tag}

          **Status:** {UNTOUCHED (vocabulary already strong) | ENHANCED (triggers injected/swapped)}
          **Original Score:** {original_score}/100 ({original_classification})
          **Enhanced Score:** {enhanced_score}/100 ({enhanced_classification})
          **Improvement:** +{delta} points
          **Trigger Injections:** {count} ({categories_injected})
          **Swaps Made:** {count} (generic to powerful)
          **Blocks Enhanced:** {list}
          **Blocks Enhanced:** {list_of_blocks}
          **Trigger Category Coverage:** {X}/18 categories present

          #### Trigger Category Map
          | Block | Categories Present | Coverage |
          |-------|-------------------|----------|
          | Hook | {category_numbers} | {X/expected} |
          | Empathy | {category_numbers} | {X/expected} |
          | Agitation | {category_numbers} | {X/expected} |
          | Enemy | {category_numbers} | {X/expected} |
          | Solution | {category_numbers} | {X/expected} |
          | Proof | {category_numbers} | {X/expected} |
          | Transformation | {category_numbers} | {X/expected} |
          | Objection Break | {category_numbers} | {X/expected} |
          | CTA | {category_numbers} | {X/expected} |

          {Ad text (English-only) preserving input format:
           - If Format A: **HOOK:** / **BODY:** / **CTA:** with trigger vocabulary ENHANCED
           - If Format B: all 4 hook slots + **Body:** + **CTA:** with trigger vocabulary ENHANCED in ALL sections}

          **Trigger Scorecard:**
          | Criterion | Weight | Score | Weighted |
          |-----------|--------|-------|----------|
          | Trigger Density | x2 | X/10 | XX/20 |
          | Trigger Variety | x1.5 | X/10 | XX/15 |
          | Sensory Vividness | x1.5 | X/10 | XX/15 |
          | Emotional Activation | x1 | X/10 | XX/10 |
          | Action Verb Power | x1 | X/10 | XX/10 |
          | Naturalness | x1 | X/10 | XX/10 |
          | Authenticity | x1 | X/10 | XX/10 |
          | Gimmick Name Quality | x0.5 | X/10 | XX/5 |
          | Transition Smoothness | x0.5 | X/10 | XX/5 |
          | **TOTAL** | | | **XX/100** |

          ---

          (repeat for all ads)

          ## Aggregate Trigger Scorecard
          | Metric | Value |
          |--------|-------|
          | Average Original Score | XX/100 |
          | Average Enhanced Score | XX/100 |
          | Average Improvement | +XX points |
          | Best Vocabulary | Ad N (XX/100) |
          | Worst Vocabulary | Ad N (XX/100) |
          | Ads at ELITE (90+) | X |
          | Ads at STRONG (80-89) | X |
          | Ads at GOOD (70-79) | X |
          | Ads UNTOUCHED (already strong) | X |
          | Ads ENHANCED (triggers injected/swapped) | X |
          | Ads MINIMAL (minor tweaks only) | X |
          | Total Trigger Injections | X |
          | Total Swaps Made | X |
          | Total Blocks Enhanced | X |
          | Average Category Coverage | X/18 |

          ## Category Distribution (across all ads)
          | Category | Occurrences | Top Blocks |
          |----------|-------------|------------|
          | Cat 1 — Discovery | X | {blocks} |
          | Cat 2 — Alert | X | {blocks} |
          | Cat 3 — Curiosity | X | {blocks} |
          | Cat 4 — Identification | X | {blocks} |
          | Cat 5 — Proof/Authority | X | {blocks} |
          | Cat 6 — Emotional | X | {blocks} |
          | Cat 7 — Sensory | X | {blocks} |
          | Cat 8 — Action | X | {blocks} |
          | Cat 9 — Urgency/Scarcity | X | {blocks} |
          | Cat 10 — Ease/Accessibility | X | {blocks} |
          | Cat 11 — Exclusivity/Status | X | {blocks} |
          | Cat 12 — Conspiracy/Rebellion | X | {blocks} |
          | Cat 13 — Amplifiers/Connectors | X | {blocks} |
          | Cat 14 — Transition Phrases | X | {blocks} |
          | Cat 15 — Enemy Vocabulary | X | {blocks} |
          | Cat 16 — Mechanism Vocabulary | X | {blocks} |
          | Cat 17 — Objection Break | X | {blocks} |
          | Cat 18 — Gimmick Names | X | {blocks} |

          ## Most Common Swaps (Summary)
          | Original Phrase | Enhanced Phrase | Category | Ad |
          |-------------------|---------------------------|-----|
          | {original_phrase} | {technique_number}: {substitution} | Ad N |

      - action: present
        content: |
          ════════════════════════════════════════════════
          TRIGGER REVISION COMPLETE — Conversion Alchemist™
          ════════════════════════════════════════════════

          OUTPUT: output/{niche}/ad-copies-triggers-{YYYYMMDD-HHmm}.md

          RESULTS:
          - {ad_count} ads analyzed and enhanced
          - Average improvement: +{delta} points
          - {injections} trigger words injected, {swaps} swaps made
          - {blocks_enhanced} blocks enhanced across batch
          - Category coverage improved from {before}% to {after}%

          TOP 3 VOCABULARIES: {top_3_with_scores}

          Pipeline complete.

      - action: log
        message: "TRIGGER REVISION DELIVERED. {ad_count} ads with enhanced trigger vocabulary."
```
