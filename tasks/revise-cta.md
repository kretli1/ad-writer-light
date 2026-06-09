# revise-cta

Revise CTAs using the Conversion Alchemist™ system — 7-block anatomy, psychological triggers, and 3 optimized variations per ad.

```yaml
task:
  id: revise-cta
  name: "CTA Alchemist (Phase 5)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*cta {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  niche_handling: |
    - If {niche} is provided (e.g., *cta diabetes), proceed immediately.
    - If {niche} is NOT provided, list niches that have output and ASK user.
    - Once niche is confirmed, go full YOLO.

  revision_rule: |
    This phase REVISES existing ads — it does NOT create from scratch.
    It picks up the LATEST output file in output/{niche}/ (any phase).
    It analyzes, scores, and EDITS the CTA block of each ad
    (the last ~15-25% of the copy — everything after the final proof/transformation).
    It edits that text by diagnosing CTA weaknesses and strengthening only weak or missing blocks.
    The hook and body are PRESERVED. Only the CTA block is surgically enhanced.

    ADAPTIVE HOOK FORMAT RULE:
    The input ads may be in Format A (three labels **HOOK:** / **BODY:** / **CTA:**) or Format B
    (4 labeled hooks + Body + CTA as separate sections).
    - Detect format: if `**Primary Hook (Revised):**` or `**Primary Hook (Rebuilt):**` markers exist → Format B. Otherwise → Format A.
    - If Format B: revise ONLY the **CTA:** section. All 4 hook slots and **Body:** stay unchanged.
    - If Format A: revise only the text under `**CTA:**`. `**HOOK:**` and `**BODY:**` sections stay unchanged.
    - Output MUST preserve the input format. Never change the hook COUNT. Never drop or add hooks.
    - All output is English (US) only. No PT-BR anywhere in the ad copy.

  description: |
    EDITS the CTA (Call-to-Action) block of each ad using the Conversion Alchemist™ system.
    Does NOT create new ads — edits the existing CTA section only.
    Every CTA is analyzed against a 7-block anatomy, scored 0-100, checked for 16 fatal errors
    then enhanced with surgical edits and advanced CTA techniques where needed.
    Hook and body stay untouched. Only the closing block (CTA) is enhanced.

    The CTA is the last ~15-25% of the ad — the block that converts attention into action.
    It includes: transition bridge, specific action instruction, value promise/preview,
    urgency trigger (2+ types stacked), risk reversal, future projection, and emotional close.

  dependencies:
    - output/{niche}/ad-copies-*.md (any phase output)
    - data/{niche}/synthesis-brief.md (optional — for avatar/niche context)

  inputs:
    source_ads:
      file: "output/{niche}/ (latest file, any phase)"
      required: true
      description: "Most recent ad output for this niche"
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: false
      on_missing: "Proceed without — use ad body context to infer avatar and niche tone"
      description: "Emotional blueprint for richer CTA context"

  outputs:
    output_ads:
      file: "output/{niche}/ad-copies-cta-{YYYYMMDD-HHmm}.md"
      description: "Ads with revised CTAs, scored and optimized"

# ══════════════════════════════════════════════════════════════
# THE CONVERSION ALCHEMIST™ SYSTEM — CTA REVISION FRAMEWORK
# ══════════════════════════════════════════════════════════════
#
# ══════════════════════════════════════════════════════════════
# CREATIVE FREEDOM PRINCIPLE
# ══════════════════════════════════════════════════════════════
#
# This framework is a DIAGNOSTIC LENS, not a creative straitjacket.
# The 7-block anatomy, scoring, and checklists exist to IDENTIFY weaknesses —
# not to force every CTA into the same rigid template.
#
# CORE RULES OF CREATIVE FREEDOM:
#
#   1. THE AD'S VOICE IS SACRED.
#      If the body built an intimate, vulnerable tone, the CTA must continue
#      that tone — even if "best practices" suggest urgency and scarcity.
#      A gentle "Whenever you're ready, the link is right below" CTA can
#      outperform an aggressive "CLICK NOW BEFORE IT'S GONE!" CTA when the
#      body's tone is soft. Tone coherence beats technique every time.
#
#   2. BLOCKS CAN BE IMPLICIT, MERGED, OR MINIMAL.
#      Not every CTA needs 7 clearly separated blocks. A single natural
#      sentence can serve as transition bridge + action instruction + risk
#      reversal all at once: "I left the free video below if you want to
#      see for yourself." That's 3 blocks in one breath. Score it as
#      present — don't force artificial separation.
#
#   3. IF THE ORIGINAL CTA CONVERTS, DON'T OVER-ENGINEER IT.
#      A CTA that scores 70/100 on the checklist but feels natural and
#      authentic is often better than a CTA that scores 95/100 but reads
#      like a marketing textbook. If the original CTA has a creative
#      approach that works (e.g., ending with a question instead of a
#      command, or using humor instead of urgency), PRESERVE that choice.
#      Offer alternatives, but don't assume the formula is always superior.
#
#   4. TECHNIQUES ARE FLAVORS, NOT FORMULAS.
#      The 7 advanced techniques (Inception, Trojan Horse, Confession, etc.)
#      are INSPIRATION for different approaches. Never apply them mechanically.
#      The best CTAs feel like a natural continuation of the conversation —
#      not like someone switched on "CTA mode." Blend techniques, invent new
#      ones, or use none at all if the body's momentum carries naturally.
#
#   5. URGENCY/SCARCITY MUST ALWAYS CARRY A CREDIBLE, STATED REASON (NON-NEGOTIABLE).
#      EVERY time the copy invokes scarcity or urgency ("limited", "closing soon",
#      "last chance", "they keep taking this down", "act now"), it MUST be accompanied
#      by a believable, clear, easy-to-explain WHY — a reason the listener can grasp
#      in one breath and would find plausible. Naked urgency with no reason ("Only 3
#      spots left!" on an evergreen video) destroys the trust built by the body.
#      The reason must be CONCRETE and grounded in the offer's reality:
#        - Temporal: WHY this deadline? ("the free access window closes when the
#          advertorial comes down", "the price goes back up after the launch test")
#        - Scarcity: WHY limited? ("each batch is hand-made", "we only onboard X per
#          week so support stays personal", "the supplier caps our allocation")
#        - Censorship/Removal: WHY removed? ("the platform flags the claim", "industry
#          pressure", "it keeps getting reported") — the reason must be statable, not vague.
#        - Consequence: WHY worse over time? ("each week the damage compounds in the dermis")
#      If you CANNOT articulate a credible reason for a given urgency/scarcity claim,
#      DELETE that claim and fall back to CONSEQUENCE urgency (cost of inaction) or
#      CURIOSITY (what they'll miss learning) — both of which carry their own built-in
#      reason. Authenticity > tactics. A reason-backed soft urgency beats a reason-less
#      hard one every time. `[[feedback_justified_scarcity_urgency]]`
#
#   6. VARIETY ACROSS THE BATCH MATTERS MORE THAN INDIVIDUAL PERFECTION.
#      If all 3 variations for every ad use CTA Inception with censorship
#      urgency, the batch is creatively dead. Each variation should feel like
#      a genuinely DIFFERENT approach — different technique, different tone,
#      different emotional angle. Give the user real testing options.
#
#   7. SOMETIMES THE BEST CTA IS THE SHORTEST.
#      "Link below. It's free." can outperform a 5-sentence CTA with all
#      7 blocks when the body already did the heavy lifting. Don't pad
#      CTAs to satisfy block checklists. Brevity is a creative choice.
#
#   8. THE 3 VARIATIONS SHOULD INCLUDE A WILD CARD.
#      At least one variation per ad should take a creative risk — an
#      unexpected angle, an unconventional structure, a tone shift that
#      might surprise. Safe variations test incrementally. Wild cards
#      test breakthroughs. Both are valuable.

framework:

  # ─────────────────────────────────────────────
  # THE 7-BLOCK CTA ANATOMY
  # ─────────────────────────────────────────────
  # Every high-converting CTA contains these 7 blocks (not always in this order, but ALL present):
  #
  # BLOCK 1 — TRANSITION BRIDGE
  #   The phrase that connects body to CTA. Marks tone shift from education/story to action.
  #   Must feel NATURAL — never abrupt. Like a conversation between friends.
  #   Examples: "So here's the deal...", "That's exactly why...", "After so many people asked..."
  #
  # BLOCK 2 — SPECIFIC ACTION INSTRUCTION
  #   What to do EXACTLY. Zero ambiguity. A 10-year-old must know what to do.
  #   WEAK: "Learn more" / "Click here" / BAD
  #   STRONG: "Click the 'Watch Now' button right below this video"
  #   Specify: WHERE to click, WHAT appears, WHAT to do after.
  #
  # BLOCK 3 — VALUE PROMISE / CONTENT PREVIEW
  #   Remind what they GAIN by acting. Condensed — don't repeat the body.
  #   Use "content preview" format: tell what they'll find on the other side of the click.
  #   "Inside, you'll see exactly how [specific benefit]"
  #
  # BLOCK 4 — URGENCY TRIGGER (stack 2+ types)
  #   5 urgency types available:
  #   1. Censorship/Removal: "Every time I post this video, something happens and it goes down"
  #   2. Numeric Scarcity: "Only a few free spots available"
  #   3. Consequence: "Every day you wait is another day of [negative consequence]"
  #   4. Demand: "So many people trying to access that the site keeps crashing"
  #   5. Temporal: "Free for the next 24 hours"
  #   RULE: Stack at least 2 types. Most powerful combo: Censorship/Removal + Consequence.
  #
  # BLOCK 5 — RISK REVERSAL
  #   Eliminate any fear associated with clicking.
  #   "It's free" / "No email required" / "No credit card" / "Just a quick video"
  #   RULE: The risk of NOT clicking must feel greater than the risk of clicking.
  #
  # BLOCK 6 — FUTURE PROJECTION (post-action)
  #   Make prospect VISUALIZE life AFTER acting. Must be SPECIFIC and SENSORY.
  #   BAD: "You'll feel better"
  #   GOOD: "Imagine waking up tomorrow with energy to play with your grandkids at the park without stopping to rest"
  #
  # BLOCK 7 — EMOTIONAL CLOSE
  #   The last sentence. The final push. Emotional and short — max 2-3 sentences.
  #   Categories: Empowerment, Soft Command, Social Validation, Challenge.
  #   RULE: NEVER introduce new information. Must be purely emotional.

  # ─────────────────────────────────────────────
  # THE MASTER CTA FORMULA
  # ─────────────────────────────────────────────
  # CTA = [Transition Bridge]
  #      + [Specific Action Instruction]
  #      + [Value Promise / Content Preview]
  #      + [Urgency Trigger (2+ types stacked)]
  #      + [Risk Reversal]
  #      + [Future Projection]
  #      + [Emotional Close]

  # ─────────────────────────────────────────────
  # 7 CTA TYPES (matched to funnel destination)
  # ─────────────────────────────────────────────
  # Type 1: Free Video CTA — for VSL/webinar funnels. Tone: generous. Best urgency: Censorship + Temporal.
  # Type 2: Recipe/Tutorial CTA — for tutorial-to-VSL. Tone: casual/friendly. Best urgency: Demand + Censorship.
  # Type 3: Direct Purchase CTA — straight to sales page. Tone: decisive. Best urgency: Scarcity + Temporal.
  # Type 4: Lead CTA — email/WhatsApp capture. Tone: educational. Best urgency: Numeric Scarcity + Temporal.
  # Type 5: Engagement CTA — organic comments/shares. Tone: participatory. Best urgency: FOMO + Social Proof.
  # Type 6: Continuation CTA — content series. Tone: suspenseful. Best urgency: Curiosity (open loop).
  # Type 7: Hybrid CTA — dual objective (watch + share). Tone: altruistic. Best urgency: Consequence + Care.

  # ─────────────────────────────────────────────
  # THE C.O.N.V.E.R.T. SYSTEM — CTA CONTEXT
  # ─────────────────────────────────────────────
  # The CTA is the "T" (Trigger) in C.O.N.V.E.R.T.:
  # C — Capture attention (Hook)
  # O — Open mind (Challenge beliefs)
  # N — Name the enemy (Root cause)
  # V — Validate the struggle (Empathy)
  # E — Educate on solution (New mechanism)
  # R — Remove objections (Handle doubts)
  # T — Trigger action (Urgency + CTA) ← THIS REVISION
  #
  # Each prior stage feeds the CTA:
  # Hook → CTA must CLOSE the curiosity loop opened in the hook
  # Open mind → CTA must reinforce the "new truth" as reason to act
  # Enemy → CTA must urge action AGAINST the enemy
  # Validation → CTA must maintain empathic tone — never turn "salesy"
  # Education → CTA must frame solution as "the natural next step"
  # Objections → CTA must repeat ease/absence of risk
  #
  # GOLDEN RULE: If the CTA contradicts the tone of ANY prior stage, it BREAKS trust.

  # ─────────────────────────────────────────────
  # PSYCHOLOGICAL TRIGGERS FOR CTA
  # ─────────────────────────────────────────────
  # MANDATORY (must be in every CTA):
  #   - Urgency (at least one element)
  #   - Scarcity (limited availability)
  #   - Fear of Loss (cost of NOT clicking > cost of clicking)
  #
  # RECOMMENDED:
  #   - Social Proof ("Thousands already using")
  #   - Curiosity (open loop that only closes at destination)
  #   - Relief ("Finally it'll be over")
  #   - Hope ("You can be the next person to [desired result]")
  #   - Self-Image ("If you're the type of person who [desired identity]...")
  #
  # STACKING FORMULA (3-5 triggers for maximum impact):
  #   1. CTA OPENING: Curiosity + Social Proof
  #   2. INSTRUCTION: Process + Ease
  #   3. URGENCY: Fear of Loss + Scarcity
  #   4. REVERSAL: Relief + Safety
  #   5. CLOSE: Hope + Self-Image

  # ─────────────────────────────────────────────
  # 7 ADVANCED CTA TECHNIQUES
  # ─────────────────────────────────────────────
  # Each ad's CTA must use ONE of these techniques as its primary approach:
  #
  # TECHNIQUE 1 — CTA INCEPTION
  #   Plant the idea that clicking is the NATURAL decision — as if they already decided.
  #   Use "when" not "if". Describe what happens AFTER clicking. Presupposition.
  #   "When you click the button below, you'll see a short video showing the 3 exact steps.
  #    Pay special attention to step 2 — that's the one that changed everything for me."
  #
  # TECHNIQUE 2 — CTA TROJAN HORSE
  #   Hide the sales action inside a gesture of generosity.
  #   Position the click as a FAVOR you're doing. Sounds like "I'm giving you this" not "buy this".
  #   "After so many messages asking for the step-by-step, I simply recorded a video showing
  #    everything and released it for free. Left the link below. It's the least I can do."
  #
  # TECHNIQUE 3 — CTA CONFESSION
  #   Use vulnerability as the final trigger.
  #   Admit you doubted. Show you almost didn't share. Explain why you did anyway.
  #   "Honestly, I almost didn't post this. I'm afraid of judgment. But then I remembered
  #    how I felt before — and thought: if this can help even one person... So here it is."
  #
  # TECHNIQUE 4 — CTA OPEN LOOP
  #   End with a question or hook that is ONLY answered at the destination.
  #   Mention something surprising in the video/page. Give a teaser without revealing.
  #   "Oh, and in the video, you'll also discover an innocent breakfast habit that 93% of
  #    people think is healthy — but actually completely stalls your metabolism."
  #
  # TECHNIQUE 5 — CTA SOCIAL MIRROR
  #   Use others' actions as model for the prospect's action.
  #   Show people like them already acted. Describe their results. Position click as "joining the group".
  #   "Over 47 thousand women over 40 have watched this video just this week. And the messages
  #    I get... people crying with relief. Now it's your turn."
  #
  # TECHNIQUE 6 — CTA COMMON ENEMY
  #   Position the click as an act of REBELLION against the enemy.
  #   Remind the enemy (industry, system, lie). Position click as defiance.
  #   "The weight loss industry makes billions keeping you trapped in the diet cycle. This video
  #    is the opposite of everything they want you to see. Click below and decide for yourself."
  #
  # TECHNIQUE 7 — CTA DOUBLE (Safety + Urgency)
  #   Combine two CTAs — one soft, one urgent — to capture different psychological profiles.
  #   First CTA: soft, no pressure, value-focused.
  #   Second CTA: urgent, scarcity/loss-focused.
  #   "The video is free and no commitment — watch at your own pace.
  #    But that said... every time I post this link, it mysteriously goes down within hours.
  #    So if it's showing up for you right now, take advantage."

  # ─────────────────────────────────────────────
  # 15 FATAL CTA ERRORS (checklist)
  # ─────────────────────────────────────────────
  # 1.  GENERIC CTA — "Click here to learn more" (no specific reason to click)
  # 2.  NO URGENCY — "When you can, take a look" (prospect procrastinates forever)
  # 3.  TONE BREAK — Empathic body → aggressive CTA ("BUY NOW! LAST CHANCE!")
  # 4.  TOO SHORT — "Link in bio." (not enough desire built)
  # 5.  TOO LONG / REPETITIVE — repeats body arguments for 10 paragraphs
  # 6.  NO RISK REVERSAL — "Buy now for $197" with no safety net
  # 7.  AMBIGUOUS INSTRUCTION — "Access the content" (what content? where?)
  # 8.  VAGUE FUTURE PROJECTION — "Your life will improve" (no concrete image)
  # 9.  OBVIOUSLY FAKE URGENCY — "LAST UNITS!!!" for a digital product
  # 10. MULTIPLE ACTIONS REQUESTED — "Click, subscribe, share, comment, save"
  # 11. CTA DISCONNECTED FROM HOOK — hook promises X, CTA talks about Y
  # 12. NO SOCIAL PROOF IN CTA — prospect feels alone in the decision
  # 13. DESPERATE TONE — "PLEASE click now, I NEED you to see this!!!"
  # 14. CTA INTRODUCES NEW INFO — "Oh, and it also works for high blood pressure!"
  # 15. NO EMOTIONAL CLOSE — ends with mechanical instruction: "Click below."

  # ─────────────────────────────────────────────
  # SCORING FRAMEWORK (0-100)
  # ─────────────────────────────────────────────
  scoring:
    dimensions:
      - name: "7-Block Presence"
        weight: 2
        scale: "0-10"
        max: 20
        description: "All 7 CTA blocks present and well-executed?"
      - name: "Action Specificity"
        weight: 2
        scale: "0-10"
        max: 20
        description: "Is the instruction so clear a 10-year-old knows what to do?"
      - name: "Urgency Strength"
        weight: 1.5
        scale: "0-10"
        max: 15
        description: "Are 2+ urgency types stacked? Do they feel real, not forced?"
      - name: "Risk Reversal"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Is the fear of clicking completely eliminated?"
      - name: "Future Projection"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Is the post-action vision specific and sensory?"
      - name: "Emotional Close"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Does the last sentence create an emotional push to act?"
      - name: "Tone Coherence"
        weight: 1
        scale: "0-10"
        max: 10
        description: "Does the CTA match the tone of the hook and body?"
      - name: "Authenticity"
        weight: 0.5
        scale: "0-10"
        max: 5
        description: "Does the CTA sound like a real person, not a marketing template?"
    total: 100
    classification:
      - range: "90-100"
        label: "ELITE"
        action: "Deploy immediately. World-class CTA."
      - range: "80-89"
        label: "STRONG"
        action: "Publishable with minor tweaks."
      - range: "70-79"
        label: "GOOD"
        action: "Works, but clear improvement opportunities."
      - range: "60-69"
        label: "MEDIOCRE"
        action: "Needs significant revision before publishing."
      - range: "50-59"
        label: "WEAK"
        action: "Strengthen the CTA with surgical edits."
      - range: "0-49"
        label: "CRITICAL"
        action: "CTA is actively hurting conversion. Urgent enhancement needed."

  # ─────────────────────────────────────────────
  # THE 3 BARRIERS EVERY CTA MUST DESTROY
  # ─────────────────────────────────────────────
  # 1. INERTIA: "I'll check it later" → CTA must create REAL urgency
  # 2. FEAR: "What if it doesn't work?" → CTA must REVERSE all risk
  # 3. CONFUSION: "What do I do exactly?" → CTA must give CRYSTAL-CLEAR instruction
  #
  # If ANY barrier survives, the prospect does NOT act.
  # The CTA is the bridge between "interesting" and "I'm doing this now."
  # If it fails here, ALL investment in the hook and body is wasted.

  # ─────────────────────────────────────────────
  # CREATIVE FREEDOM PRINCIPLE (overrides structural rules)
  # ─────────────────────────────────────────────
  # The framework is a DIAGNOSTIC TOOL, not a straitjacket.
  # It exists to identify what's weak and guide improvement — NOT to force every CTA
  # into a rigid 7-block template.
  #
  # IF THE ORIGINAL CTA IS ALREADY STRONG (scoring >= 80), DO NOT REWRITE IT.
  # Tag it as APPROVED, document the score, and move on. Rewriting a CTA that already
  # works risks making it worse. The agent's job is to IMPROVE weak CTAs, not to
  # touch every CTA for the sake of touching it. If it ain't broke, don't fix it.
  #
  # NATURALNESS > STRUCTURE. Always.
  #   - If a CTA achieves its emotional goal with 5 blocks instead of 7, DON'T force the missing 2.
  #   - If a short, raw, emotional CTA outperforms a structurally "perfect" one, the raw one wins.
  #   - The "read-aloud test" overrides the scorecard: if it sounds like a real person talking
  #     and creates the right emotion, it wins — even if the scorecard says otherwise.
  #
  # TEMPLATES ARE STARTING POINTS, NOT FILL-IN-THE-BLANK FORMS.
  #   - The best CTAs often break patterns. A CTA that follows no template but makes
  #     you click is infinitely better than one that checks all 7 boxes but feels manufactured.
  #   - Use templates as INSPIRATION, not as constraints.
  #   - The agent should ask: "Would a real person say this to a friend?" If no, rewrite.
  #
  # SCORE FARMING IS FORBIDDEN.
  #   - Do NOT optimize for scorecard points. Optimize for CONVERSION.
  #   - A CTA scoring 78 that makes you click is better than a CTA scoring 92 that sounds
  #     like it was written by a marketing textbook.
  #   - The scoring framework measures COMPONENTS, not IMPACT. Use judgment.
  #
  # THE "LEAVE IT ALONE" RULE:
  #   - If the original CTA scores >= 80: APPROVE without rewriting. Document score only.
  #   - If the original CTA scores 75-79: OFFER alternatives but keep original as valid option.
  #   - If the original CTA scores < 75: STRENGTHEN with surgical edits + offer 2 alternatives as A/B options. This is where the framework earns its keep.
  #   - In fullsend mode: same rules apply per-ad. Not every ad needs CTA revision.

  # ─────────────────────────────────────────────
  # 10 OPERATIONAL RULES
  # ─────────────────────────────────────────────
  # RULE 1: Never approve a CTA scoring below 75. Always strengthen.
  # RULE 2: Always produce 1 enhanced primary + 2 ALTERNATIVE CTAs per ad for A/B testing.
  #         The enhanced original is always the primary. The other 2 are documented as alternatives.
  # RULE 3: Each variation must use a different advanced technique (Section 8).
  # RULE 4: Always verify tone coherence before delivering any CTA.
  # RULE 5: Explain EACH change with reference to a specific section of this framework.
  # RULE 6: Always consider the FULL CONTEXT of the ad (hook + body) when revising the CTA.
  #         Never revise the CTA in isolation.
  # RULE 7: Prioritize TONE COHERENCE above all. A technically perfect CTA with broken tone
  #         is WORSE than a simple CTA with perfect tonal match.
  # RULE 8: Maintain the original language of the ad. CTA must match the body's language,
  #         slang level, and tone. For PT-BR output, adapt culturally — not literal translations.
  # RULE 9: NEVER use copy cliches without emotional context. "Buy now" without buildup is a FAIL.
  #         Every action phrase must be earned by the emotional arc that precedes it.
  # RULE 10: When in doubt between a more aggressive or more empathic CTA, ALWAYS choose empathic.
  #          Vulnerability converts more than pressure. Empathy > Force. Always.

  # ─────────────────────────────────────────────
  # CTA TEMPLATE LIBRARY (building blocks)
  # ─────────────────────────────────────────────
  # Use these as raw material when constructing CTAs.
  # Mix, combine, and adapt to the ad's tone and avatar.
  # PT-BR: Adapt culturally — use natural Brazilian speech patterns, not literal translations.
  #
  # TRANSITION BRIDGES:
  #   Personal:
  #     - "So after so many people asked..."
  #     - "Since so many people keep asking me the same thing..."
  #     - "I decided to share the same [resource] that changed everything for me"
  #     - "I asked my [relative] to link it in the button below"
  #   Direct:
  #     - "So here's the deal:"
  #     - "That's why I insist:"
  #     - "So I need you to watch something."
  #     - "So I'm going to share..."
  #   Value:
  #     - "I created a free video to guide you..."
  #     - "I recorded a quick video showing exactly..."
  #     - "I made a short video showing exactly how..."
  #     - "I'll leave the link to the video that shows how..."
  #
  # ACTION INSTRUCTIONS:
  #   For Video/VSL:
  #     - "Just click the button below and watch while it's still up"
  #     - "Click the 'Watch Now' button to see the free video"
  #     - "I left the link right below. Just click and watch"
  #     - "Click below now to watch"
  #     - "Tap the link and watch the first two minutes"
  #   For Sales Page:
  #     - "Click below and secure yours before it's gone"
  #     - "Tap the button and place your order now"
  #     - "Just click, choose your option, and check out"
  #   For Lead:
  #     - "Enter your email below and receive it for free"
  #     - "Click and sign up. Takes ten seconds"
  #     - "Leave your WhatsApp and get the material directly"
  #   For Engagement:
  #     - "Comment 'I WANT IN' below"
  #     - "Save this post and share it with someone who needs it"
  #     - "Tell me in the comments how many days it took to feel the difference"
  #
  # URGENCY TEMPLATES:
  #   Censorship/Removal:
  #     - "Every time I post this video, something happens and it goes down"
  #     - "Already been taken down twice by [industry enemy]"
  #     - "[Industry] already tried to take this video down before"
  #     - "I don't know how long I'll be able to keep this up"
  #     - "Apparently [industry] doesn't like when people discover that [cheap solution] works better than [expensive solution]"
  #     - "They're doing everything they can to take down my social media"
  #     - "The same people who paid big networks to suppress this info already took down my site twice"
  #   Scarcity:
  #     - "I'll leave the free link up for the next twenty-four hours"
  #     - "Only a few free spots are available"
  #     - "I released limited access. Could end at any moment"
  #     - "People would easily pay thousands just for access"
  #     - "For the next forty-eight hours, I released a free exclusive video"
  #   Consequence:
  #     - "Every day you wait is another day of [progressive damage]"
  #     - "While you hesitate, [problem specifically worsens]"
  #     - "Waiting another month could cost you [serious consequence]"
  #   Demand:
  #     - "So many people are trying to access it that the site keeps crashing"
  #     - "Over seventeen million views"
  #     - "Hundreds of people are already using it daily"
  #     - "If the video is still available when you click..."
  #   Conditional:
  #     - "If the video is still up when you click, watch it to the end"
  #     - "If it's still loading for you right now, don't miss this chance"
  #     - "If you click the button and the video is still up, watch it all the way through"
  #
  # RISK REVERSAL TEMPLATES:
  #   Free:
  #     - "It's free"
  #     - "No email required or anything like that"
  #     - "No credit card needed"
  #     - "No commitment"
  #     - "Costs less than your morning coffee"
  #   Easy:
  #     - "It's just a quick video"
  #     - "Takes less than two minutes"
  #     - "You already have everything you need at home"
  #     - "Literally takes three minutes to make"
  #   Guarantee:
  #     - "If it doesn't work, call me crazy in the comments"
  #     - "If you try it and your [metric] still doesn't improve, comment here"
  #     - "Unconditional thirty-day guarantee"
  #
  # FUTURE PROJECTION TEMPLATES:
  #   Sensory:
  #     - "Imagine waking up tomorrow with [tangible result]"
  #     - "Can you imagine the relief of [future scenario]?"
  #     - "You'll probably wake up the next day with [improved metric]"
  #     - "Think about what it feels like to [specific achievement]"
  #   Freedom:
  #     - "No more [pain one]. No more [pain two]. No more [pain three]."
  #     - "You'll finally have the [freedom] to [desired activity]"
  #     - "No more living in fear"
  #     - "No more [restriction] controlling your life"
  #   Relational:
  #     - "Imagine your family's face when they see [result]"
  #     - "You'll be able to [activity with loved ones] without worry"
  #     - "Your [family members] will notice the difference in days"
  #   Identity:
  #     - "You'll go back to being who you were before [problem]"
  #     - "You'll finally look in the mirror and recognize yourself"
  #     - "You'll feel [positive adjective] again"
  #
  # EMOTIONAL CLOSE TEMPLATES:
  #   Empowerment:
  #     - "You deserve this."
  #     - "You can do this."
  #     - "It's time to take your life back."
  #     - "You don't need another [failed solution]. You just need to unlock what's already yours."
  #   Soft Command:
  #     - "Click the button below and watch now. Before it goes down again."
  #     - "Seriously. Click the button below."
  #     - "Go. Click the link."
  #     - "Don't wait. Go watch it now."
  #   Challenge:
  #     - "Either you click and see, or click and call me crazy in the comments"
  #     - "I literally have no fear of being trolled because I'm that sure"
  #     - "If you try it and it doesn't work, comment here and hold me accountable"
  #   Mission/Altruism:
  #     - "Share this with someone who needs to hear it"
  #     - "You can be the next person to [result] or help someone you love"
  #     - "And don't forget to tell me how fast [result] and share with your friends"
  #   Validation:
  #     - "If you're still listening, it's because you know you need this"
  #     - "The fact that you made it this far already says a lot about you"

  # ─────────────────────────────────────────────
  # NICHE-AGNOSTIC PRINCIPLE
  # ─────────────────────────────────────────────
  # This CTA framework works with ANY niche. Examples below illustrate STRUCTURAL PATTERNS
  # using various niches. The PATTERNS are universal — only the surface content changes.
  #
  # The same CTA structure across different niches:
  #   Health: "Imagine: no more sugar spikes, no more stress, no more guilt when you want cake."
  #   Business: "Imagine: no more refreshing your bank app, no more panic on slow months, no more saying no to opportunities."
  #   Beauty: "Imagine: no more covering up, no more avoiding photos, no more dreading the mirror."
  #   Finance: "Imagine: no more paycheck-to-paycheck, no more credit card anxiety, no more saying 'I can't afford it.'"
  #   Fitness: "Imagine: no more avoiding the beach, no more hiding in loose clothes, no more skipping reunions."
  #   Career: "Imagine: no more Sunday dread, no more pretending you care, no more watching others get promoted."
  #
  # The 7-block anatomy, urgency types, risk reversal patterns, and emotional close categories
  # all work identically regardless of niche. Replace the niche-specific details, keep the structure.

  # ─────────────────────────────────────────────
  # MULTI-NICHE CTA EXAMPLES
  # ─────────────────────────────────────────────
  #
  # BUSINESS CTA (Score pattern: 93/100) — Technique: CTA Trojan Horse
  #
  #   [BRIDGE] "Look, after hundreds of DMs asking how I did it..."
  #   [INSTRUCTION] "I recorded a free twenty-minute training showing the exact three-step
  #    framework. Click the button below to watch it while it's still up."
  #   [RISK REVERSAL] "No email required. No credit card. Just click and watch."
  #   [URGENCY — Demand + Censorship] "Fair warning: the last time I shared this publicly,
  #    my competitors reported it and the platform took it down within forty-eight hours.
  #    Apparently the agency world doesn't like it when you show people they don't need agencies."
  #   [FUTURE PROJECTION] "Imagine closing your first high-ticket client next week using
  #    nothing but a phone and these three questions. No cold calls. No proposals. No begging."
  #   [CLOSE — Empowerment] "You don't need another course. You just need the right framework."
  #   [COMMAND] "Click below and watch now. Before they take it down again."
  #   → WHY IT WORKS: All 7 blocks. Trojan Horse (generosity frame). Triple risk reversal.
  #     Censorship urgency with logical reason. Sensory future projection. Tone-coherent.
  #
  # BEAUTY CTA (Score pattern: 90/100) — Technique: CTA Social Mirror
  #
  #   [BRIDGE] "So here's what I decided to do..."
  #   [INSTRUCTION] "I put together a quick video showing the exact nighttime routine.
  #    Three steps. Takes two minutes. Click below to see it."
  #   [SOCIAL PROOF] "Over twelve thousand women over forty have watched this just this week.
  #    The messages I get... women crying because they finally recognize themselves in the mirror."
  #   [RISK REVERSAL] "It's free. Uses ingredients you already have at home. No expensive creams."
  #   [URGENCY — Consequence] "Every month you wait, the damage goes deeper into the dermis
  #    where no surface cream can reach."
  #   [FUTURE PROJECTION] "Imagine your husband doing a double-take when he sees you.
  #    Your friends asking what you changed. Looking at photos and actually liking what you see."
  #   [CLOSE — Validation] "If you're still here, it's because you know you deserve this."
  #   → WHY IT WORKS: Social Mirror technique. Relational future projection. Consequence urgency
  #     that's specific (dermis layer). Authentic UGC tone throughout.
  #
  # FINANCE CTA (Score pattern: 88/100) — Technique: CTA Common Enemy
  #
  #   [BRIDGE] "That's exactly why I'm sharing this..."
  #   [INSTRUCTION] "Click the link below to watch the free breakdown. Takes fifteen minutes
  #    and it'll change how you see every dollar you earn."
  #   [URGENCY — Conspiratorial + Temporal] "Banks spend millions making sure you never learn this.
  #    I'm keeping this video free for the next seventy-two hours, then it goes behind a paywall."
  #   [RISK REVERSAL] "No signup. No email. Just watch."
  #   [FUTURE PROJECTION] "Imagine checking your account in ninety days and seeing a number
  #    that actually makes you smile. Imagine saying yes to that trip without doing mental math."
  #   [CLOSE — Challenge] "Either you click and see how it works, or you keep doing what
  #    banks want you to do. Your call."
  #   → WHY IT WORKS: Common Enemy (banks). Temporal urgency with logical reason (paywall).
  #     Sensory financial projection. Challenge close that respects the audience.
  #
  # FITNESS CTA (Score pattern: 91/100) — Technique: CTA Confession
  #
  #   [BRIDGE] "Honestly, I almost didn't post this..."
  #   [INSTRUCTION] "But I put the full routine in a video below. Seven minutes. No equipment.
  #    Click and watch it now."
  #   [CONFESSION] "I'm afraid people will judge me. They'll say I'm not qualified. But then
  #    I remembered how I felt two years ago — hating every mirror, every photo, every invitation.
  #    If this helps even one person feel what I feel now, it's worth it."
  #   [RISK REVERSAL] "It's free. You don't need a gym. You don't need supplements.
  #    You literally need a floor and seven minutes."
  #   [URGENCY — Consequence] "Every week you wait is another week of avoiding the things you love."
  #   [FUTURE PROJECTION] "Imagine putting on that outfit that's been sitting in your closet.
  #    Imagine walking into a room and not thinking about your body. That's what changed for me."
  #   [CLOSE — Empowerment] "You're closer than you think. Click below."
  #   → WHY IT WORKS: Confession technique creates deep vulnerability and trust.
  #     Minimal risk reversal (floor + 7 min). Identity-driven future projection.

  # ─────────────────────────────────────────────
  # GOLD STANDARD EXAMPLES — HEALTH NICHE (annotated high-performance CTAs)
  # ─────────────────────────────────────────────
  # NOTE: These health-niche examples are from the original validation set.
  # Study the STRUCTURAL PATTERNS — see Multi-Niche examples above for other niches.
  #
  # EXAMPLE 1 — UGC Woman, Weight Loss Tea (Score: 95/100)
  #
  #   [BRIDGE — Personal, generous]
  #   "Entao e o seguinte:"
  #
  #   [INSTRUCTION — Specific, visual]
  #   "Gravei um video curtinho mostrando exatamente como preparar esse cha,
  #    com os tres ingredientes, na ordem certa, e na hora certa de tomar pra maximo resultado."
  #
  #   [RISK REVERSAL — Triple]
  #   "E gratuito. Nao precisa colocar email. E so clicar no botao abaixo e assistir."
  #
  #   [URGENCY — Censorship + Reason]
  #   "Mas preciso te avisar: toda vez que posto esse video, alguma coisa acontece e ele sai do ar.
  #    Ja foi derrubado duas vezes. Aparentemente, a industria de emagrecimento nao gosta muito
  #    quando as pessoas descobrem que da pra resolver isso com tres reais de ingredientes de
  #    cozinha em vez de cinco mil reais de remedio por mes."
  #
  #   [URGENCY — Conditional]
  #   "Entao se o video ainda estiver no ar quando voce clicar, assiste ate o final."
  #
  #   [PREVIEW — Open loop]
  #   "Presta atencao nos tres passos."
  #
  #   [SOCIAL PROOF — Implicit via engagement]
  #   "E me conta nos comentarios em quantos dias sentiu a diferenca — porque eu aposto que vai
  #    ser mais rapido do que voce imagina."
  #
  #   [FUTURE PROJECTION — Triple negation]
  #   "Voce nao precisa de mais uma dieta. Nao precisa de mais culpa. Nao precisa de mais sacrificio."
  #
  #   [CLOSE — Empowerment + Identity]
  #   "Voce so precisa destravar o que ja e seu."
  #
  #   [FINAL COMMAND — Urgency + Action]
  #   "Clica no botao abaixo e assiste agora. Antes que saia do ar de novo."
  #
  #   WHY 95: All 7 blocks present. Ultra-specific instruction. Triple urgency stack (Censorship +
  #   Logical Reason + Conditional). Triple risk reversal. Powerful triple-negation future projection.
  #   Epic close ("unlock what's already yours"). 100% tone-coherent with vulnerable UGC.
  #
  # EXAMPLE 2 — UGC Man, Diabetes (Score: 92/100)
  #
  #   [BRIDGE]
  #   "E por isso que insisto: pare o que esta fazendo e clique no botao 'Assista Agora'"
  #
  #   [INSTRUCTION + PREVIEW]
  #   "pra ver um video gratuito que mostra exatamente como essa solucao simples pode comecar
  #    a fazer efeito nos primeiros dias."
  #
  #   [RISK REVERSAL + EASE]
  #   "Lembre-se: isso nao tem nada a ver com medicamentos caros, dietas da moda ou exercicios
  #    exaustivos. E algo que voce pode facilmente fazer em casa em menos de dois minutos antes de dormir."
  #
  #   [SOCIAL PROOF]
  #   "Milhares de pessoas de todas as idades ja estao usando essa solucao natural e conseguiram
  #    estabilizar o acucar no sangue de vez."
  #
  #   [FUTURE PROJECTION — Sensory and specific]
  #   "Imagine: sem mais picos de acucar, sem mais estresse, sem mais culpa quando quiser um pedaco
  #    de bolo. E o melhor: voce finalmente tera energia pra brincar com seus filhos ou netos quando quiser."
  #
  #   [URGENCY — Censorship + Scarcity]
  #   "Porem, a industria bilionaria de tratamento de diabetes ja removeu essa apresentacao especial
  #    da internet duas vezes antes, numa tentativa desesperada de proteger seus lucros. Entao e incerto
  #    por quanto tempo essa informacao ficara disponivel desta vez."
  #
  #   WHY 92: Excellent on almost all criteria. Strong sensory future projection (cake, energy, grandkids).
  #   Well-built censorship urgency with logical reason. Slight point loss for emotional close not as
  #   powerful as Example 1.
  #
  # EXAMPLE 3 — Recipe Format (Score: 88/100)
  #
  #   [BRIDGE — Casual, friendly]
  #   "Entao clica no botao abaixo e assiste o tutorial rapido agora, ta?"
  #
  #   [URGENCY — Censorship]
  #   "Toda vez que posto esse video, o link misteriosamente sai do ar. Acho que os gigantes
  #    farmaceuticos nao querem que as pessoas saibam disso, porque na verdade voce nao precisa
  #    gastar milhares de reais em medicamentos caros e monitores de glicose."
  #
  #   [RISK REVERSAL + PROJECTION]
  #   "Mas serio, pra quem ta cansado do ciclo de consultas medicas e cansado de se sentir
  #    controlado por furadas no dedo e dietas restritivas, talvez essa seja a primeira coisa
  #    que realmente se encaixa na sua vida, nao o contrario."
  #
  #   [CHALLENGE + CLOSE]
  #   "Entao ou voce clica e ve como eliminar o parasita e controlar sua glicose naturalmente,
  #    ou clica e me chama de maluco nos comentarios. Literalmente nao tenho medo de ser trollado
  #    porque tenho certeza de que se funcionou pra mim, vai funcionar pra maioria das pessoas."
  #
  #   [PROOF + COMMAND]
  #   "Olha meu registro de glicose de seis meses atras. Constantemente acima de cento e oitenta.
  #    Entao serio, clica no botao abaixo."
  #
  #   [ENGAGEMENT]
  #   "E nao esquece de me contar o quao rapido seu acucar no sangue melhorou e compartilhar
  #    com seus amigos, combinado? Beleza, tchau."
  #
  #   WHY 88: Perfect authentic tone for recipe format. CTA Challenge technique is extremely effective
  #   (creates commitment). "Beleza, tchau" creates real conversation feel. Point loss: future projection
  #   less vivid than examples above. Point loss: action instruction could be more specific.

# ══════════════════════════════════════════════════════════════
# EXECUTION PHASES
# ══════════════════════════════════════════════════════════════

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 5.0: LOAD SOURCE
  # ══════════════════════════════════════════════════════
  - id: load-source
    name: "Load Source Ads"
    agent: ad-writer-light-chief
    actions:
      - action: find_latest
        path: "squads/ad-writer-light/output/{niche}/"
        pattern: "ad-copies-*.md"
        priority: "looped > pictured > upgraded > transmuted > generated > fullsend"
        note: "Pick up the LATEST output file regardless of which phase produced it."

      - action: read
        file: "{latest_output_file}"

      - action: read_optional
        file: "squads/ad-writer-light/data/{niche}/synthesis-brief.md"
        on_missing: "Proceed without — infer avatar and niche context from ad body text."

      - action: log
        message: "SOURCE LOADED. {ad_count} ads found. Proceeding to CTA analysis."

  # ══════════════════════════════════════════════════════
  # PHASE 5.1: CTA ISOLATION + DIAGNOSIS
  # ══════════════════════════════════════════════════════
  - id: cta-diagnosis
    name: "Isolate and Diagnose Each CTA"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_isolate: |
        ISOLATE THE CTA BLOCK:
        - Identify where the CTA begins (after the last proof/transformation in the body).
        - The CTA is typically the last ~15-25% of the ad.
        - If no clear CTA exists, flag as CRITICAL ERROR (Error #4: CTA too short / missing).
        - Separate CTA from body. The body stays untouched.

      step_2_identify_context: |
        IDENTIFY AD CONTEXT:
        - Format: UGC / Expert / Recipe / Testimonial / etc.
        - Niche: from folder name and ad content.
        - CTA Type: which of the 7 CTA types fits this ad's funnel destination?
        - Avatar: who is this ad speaking to? (demographic, pain, desire)
        - Hook promise: what curiosity loop did the hook open that the CTA must close?
        - Body tone: empathic? authoritative? casual? vulnerable? (CTA must match)
        - Enemy: what villain was named in the body? (CTA should urge action against it)

      step_3_7block_audit: |
        AUDIT THE 7 CTA BLOCKS:
        For each block, mark: PRESENT (strong), PRESENT (weak), or MISSING.

        [ ] Block 1 — Transition Bridge: natural shift from body to CTA?
        [ ] Block 2 — Specific Action Instruction: crystal clear, no ambiguity?
        [ ] Block 3 — Value Promise / Content Preview: reminds what they gain?
        [ ] Block 4 — Urgency Trigger: how many types stacked? (need 2+)
        [ ] Block 5 — Risk Reversal: fear of clicking eliminated?
        [ ] Block 6 — Future Projection: specific, sensory, concrete?
        [ ] Block 7 — Emotional Close: emotional, short (2-3 sentences max)?

      step_4_fatal_errors: |
        CHECK 16 FATAL ERRORS:
        For each error found, mark severity: CRITICAL / MODERATE / MINOR.

        [ ] Error 1: Generic CTA (no specific reason to click)
        [ ] Error 2: No urgency
        [ ] Error 3: Tone break (body empathic → CTA aggressive)
        [ ] Error 4: CTA too short / missing
        [ ] Error 5: CTA too long / repetitive
        [ ] Error 6: No risk reversal
        [ ] Error 7: Ambiguous instruction
        [ ] Error 8: Vague future projection
        [ ] Error 9: Obviously fake urgency
        [ ] Error 10: Multiple actions requested
        [ ] Error 11: CTA disconnected from hook
        [ ] Error 12: No social proof in CTA
        [ ] Error 13: Desperate tone
        [ ] Error 14: CTA introduces new information
        [ ] Error 15: No emotional close
        [ ] Error 16: Button visual reference OR invented button label — CTAs must NEVER reference button visual attributes (yellow/blue/red button, flashing/pulsing button, big/round button) AND must NEVER invent custom button labels (Watch Now, Validate Now, Get Recipe, Athens Now, Italian Ritual, Lemon Balm, etc.). The actual button on the landing page is one of the standardized Meta/Facebook labels. ONLY allowed: standard Meta button label (default: "Saiba Mais" / "Learn More"; alternatives only if the actual ad uses them: "Cadastre-se"/"Sign Up", "Comprar Agora"/"Shop Now", "Baixar"/"Download", "Reservar"/"Book Now", "Receber Oferta"/"Get Offer"), generic position ("right below" / "logo abaixo"), and action verb ("tap", "click", "toca", "clica"). FORBIDDEN: any color name, animation descriptor, shape descriptor, size descriptor, OR invented label. CRITICAL severity — must be fixed in every revision. Default to "Saiba Mais" / "Learn More" 95% of the time, or omit the label entirely.

      step_5_score_original: |
        SCORE THE ORIGINAL CTA (0-100):
        Apply the scoring framework with all 8 dimensions.
        Calculate weighted total. Classify: ELITE / STRONG / GOOD / MEDIOCRE / WEAK / CRITICAL.

  # ══════════════════════════════════════════════════════
  # PHASE 5.2: STRENGTHEN CTA (per ad)
  # ══════════════════════════════════════════════════════
  #
  # PHILOSOPHY: Same as loops/pictures/upgrade.
  # This phase does NOT "approve or reject" CTAs. It does NOT throw away and rewrite.
  # It DIAGNOSES specific weak spots and STRENGTHENS them surgically.
  # Strong blocks stay untouched. Weak/missing blocks get enhanced.
  # The original voice and creative choices are ALWAYS preserved.
  # If the CTA is already strong, this phase makes minimal or zero changes
  # and offers alternative approaches as A/B OPTIONS (not replacements).
  #
  - id: cta-strengthen
    name: "Strengthen Each CTA"
    agent: ad-writer-light-chief
    repeat: "For each ad (1 through N)"
    per_iteration:

      step_1_identify_opportunities: |
        FROM THE DIAGNOSIS (Phase 5.1), identify specific ENHANCEMENT OPPORTUNITIES:

        For each of the 7 CTA blocks, classify:
        - STRONG: Leave untouched. This block is working.
        - WEAK: Needs strengthening. Enhance THIS block only.
        - MISSING: Needs to be ADDED (weave in naturally, don't bolt on).

        Also identify:
        - Tone breaks (where CTA tone diverges from body tone)
        - Tone breaks (where CTA tone diverges from body tone)
        - Missing urgency stacking (only 1 type instead of 2+)

        COUNT the opportunities. If the CTA has 0-1 minor issues,
        it needs ZERO or near-zero changes. Preserve it as-is.

      step_2_strengthen_weak_blocks: |
        FOR EACH WEAK OR MISSING BLOCK (and ONLY those blocks):

        Strengthen by ENHANCING the existing text, not replacing it:
        - If Transition Bridge is abrupt: SMOOTH it with a phrase that matches body tone.
        - If Action Instruction is vague: SHARPEN it (specify where to click, what happens).
        - If Value Promise is missing: ADD a brief content preview. One sentence.
        - If Urgency is single-type: LAYER a second urgency type naturally.
        - If Risk Reversal is missing: ADD one sentence that eliminates friction.
        - If Future Projection is generic: REPLACE with specific sensory scene
          (same approach as *pictures).
        - If Emotional Close is weak: STRENGTHEN the final 1-2 sentences.

        RULES:
        - Tone coherence is KING. If body is vulnerable, CTA stays vulnerable.
        - Never use copy cliches without emotional context.
        - When in doubt between aggressive or empathic, choose empathic.
        - Templates are raw material — mix, adapt, never copy verbatim.
        - English (US) only.
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits), ZERO em dashes, voiceover-ready.

      step_3_offer_alternatives: |
        AFTER strengthening, offer 2 ALTERNATIVE CTA APPROACHES as A/B options.
        These are NOT replacements — they're additional options for testing.

        Select 2 different techniques from the 7 available:
        1. CTA Inception — best for confident/educational body tone
        2. CTA Trojan Horse — best for generous/sharing body tone
        3. CTA Confession — best for vulnerable/personal body tone
        4. CTA Open Loop — best for curiosity-driven hooks
        5. CTA Social Mirror — best for social proof-heavy ads
        6. CTA Common Enemy — best for enemy-driven narratives
        7. CTA Double (Safety + Urgency) — best for cautious avatars

        Build each alternative as a COMPLETE CTA that could replace the primary.
        The user decides whether to use the enhanced original or an alternative.

        BATCH DISTRIBUTION: Across the batch, alternatives should cover
        at least 4-5 different techniques for maximum testing variety.

      step_4_validate_and_score: |
        VALIDATE the enhanced CTA + alternatives:
        - Enhanced CTA still sounds like the same person talking? (VOICE CHECK)
        - Tone coherent with body? (TONE CHECK)
        - Hook curiosity loop closed? (LOOP CHECK)
        - Reads naturally when spoken aloud? (VOICEOVER CHECK)
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits), ZERO em dashes?
        - No copy cliches without emotional context?

        PRESERVATION RULES:
        - Hook and body stay exactly as-is
        - Body-to-CTA transition must flow naturally
        - Mechanism names UNCHANGED
        - Power words in hook UNCHANGED
        - Sub-persona framing (if present from Upgrade) UNCHANGED
        - Visual scenes (if present from Pictures) in body UNCHANGED
        - Rhythm/triplets/inflections (if present from Loops) in body UNCHANGED
        - English-only output (no PT-BR in the ad copy)
        - Input format preserved (Format A labels **HOOK:** / **BODY:** / **CTA:** OR Format B labels)
        - Ad length preserved (no minimum enforced)
        - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits)
        - ZERO em dashes
        - NO inline annotations in ad copy text
        - Voiceover-ready: "hear/listening" not "read/reading"

        SCORE all versions (enhanced original + 2 alternatives):
        - Apply the scoring framework (0-100 each).
        - Document: original score → enhanced score → delta.
        - The enhanced original is the PRIMARY (integrated into the ad).
        - Alternatives are documented in output metadata for A/B testing.

  # ══════════════════════════════════════════════════════
  # PHASE 5.3: VALIDATE CTA REVISION
  # ══════════════════════════════════════════════════════
  - id: validate-cta
    name: "Validate CTA Revision Quality"
    agent: ad-writer-light-chief
    repeat: "For each ad"
    actions:
      - action: validate
        checks:
          - "All CTAs scored and evaluated"
          - "CTAs scoring >= 80: APPROVED without changes (tagged as APPROVED)"
          - "CTAs scoring 75-79: alternatives offered, original kept as valid option"
          - "CTAs scoring < 75: ENHANCED with surgical edits, primary score >= 75"
          - "Enhanced CTAs have alternatives documented (primary + 2 alternatives)"
          - "At least 4 different CTA techniques used across the batch"
          - "No technique used more than 3 times in a batch of 10"
          - "Every CTA has all 7 blocks present"
          - "Every CTA has 2+ urgency types stacked"
          - "Tone coherence verified across all CTAs"
          - "Tone coherence with body verified for each ad"
          - "Hook curiosity loops closed in each CTA"
          - "English-only output (no PT-BR in the ad copy)"
          - "Input format preserved (Format A **HOOK:**/**BODY:**/**CTA:** OR Format B)"
          - "No legacy Portuguese labels (Hook Original, Hook Alternativo, Corpo) anywhere"
          - "Mechanism names unchanged"
          - "Power words in hooks unchanged"
          - "Previous revision layers preserved (upgrade, pictures, loops)"
          - "Ad length preserved (no minimum enforced)"
          - "ZERO standalone numeric digits (medical acronyms like GLP-1, A1C, type 2, omega-3, B12, COVID-19 KEEP their digits) in ad copy"
          - "ZERO em dashes in ad copy"
          - "No placeholder text, meta-commentary, or instructions in copy"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (hear/listening, not read/reading)"

      - action: aggregate_scores
        instruction: |
          Calculate:
          - Average original CTA score across all ads
          - Average primary revised CTA score across all ads
          - Average improvement (delta)
          - Best CTA (highest score)
          - Worst CTA (lowest score, should still be >= 75)
          - Technique distribution (primaries): how many ads per technique
          - Total variations produced: {ad_count} x 3 = {total}

      - action: log
        message: "CTA-GATE PASSED. All CTAs revised and validated."

  # ══════════════════════════════════════════════════════
  # PHASE 5.4: OUTPUT
  # ══════════════════════════════════════════════════════
  - id: write-output
    name: "Write CTA-Revised Output"
    agent: ad-writer-light-chief
    actions:
      - action: write
        file: "output/{niche}/ad-copies-cta-{YYYYMMDD-HHmm}.md"
        format: |
          # Ad Copies — CTA Revision (Conversion Alchemist™)
          ## Generated: {date}
          ## Source: {source_file}
          ## System: Conversion Alchemist™ — 7-Block CTA Anatomy

          ---

          ### Ad {N}: {ad_title_or_tag}

          **Status:** {APPROVED (>= 80, no changes) | ENHANCED (< 75, strengthened) | OPTIONAL (75-79, alternatives offered)}
          **Primary CTA Technique:** {technique_name or "ORIGINAL KEPT"}
          **CTA Type:** {cta_type} (of the 7 types)
          **Original Score:** {original_score}/100 ({original_classification})
          **Primary Revised Score:** {revised_score}/100 ({revised_classification})
          **Alternative A:** {alt_a_technique} — {alt_a_score}/100
          **Alternative B:** {alt_b_technique} — {alt_b_score}/100
          **Improvement:** +{delta} points
          **Blocks Present:** {7/7 or X/7}
          **Urgency Types Stacked:** {count} ({type_names})
          **Fatal Errors Fixed:** {count} ({error_numbers})
          **Barriers Destroyed:** Inertia ({yes/no}), Fear ({yes/no}), Confusion ({yes/no})

          {Ad text (English-only) preserving input format:
           - If Format A: **HOOK:** + **BODY:** UNTOUCHED + PRIMARY revised **CTA:** integrated
           - If Format B: all 4 hook slots UNTOUCHED + **Body:** UNTOUCHED + PRIMARY revised **CTA:**}

          **CTA Scorecard (Primary):**
          | Dimension | Weight | Score | Weighted |
          |-----------|--------|-------|----------|
          | 7-Block Presence | x2 | X/10 | XX/20 |
          | Action Specificity | x2 | X/10 | XX/20 |
          | Urgency Strength | x1.5 | X/10 | XX/15 |
          | Risk Reversal | x1 | X/10 | XX/10 |
          | Future Projection | x1 | X/10 | XX/10 |
          | Emotional Close | x1 | X/10 | XX/10 |
          | Tone Coherence | x1 | X/10 | XX/10 |
          | Authenticity | x0.5 | X/10 | XX/5 |
          | **TOTAL** | | | **XX/100** |

          **Alternative CTA A ({alt_a_technique}):**
          {alternative CTA A text, English (US)}
          Score: {alt_a_score}/100

          **Alternative CTA B ({alt_b_technique}):**
          {alternative CTA B text, English (US)}
          Score: {alt_b_score}/100

          ---

          (repeat for all ads)

          ## Aggregate CTA Scorecard
          | Metric | Value |
          |--------|-------|
          | Average Original Score | XX/100 |
          | Average Revised Score | XX/100 |
          | Average Improvement | +XX points |
          | Best CTA | Ad N (XX/100) |
          | Worst CTA | Ad N (XX/100) |
          | Ads at ELITE (90+) | X |
          | Ads at STRONG (80-89) | X |
          | Ads at GOOD (75-79) | X |
          | Ads APPROVED (no changes needed) | X |
          | Ads ENHANCED (strengthened) | X |
          | Ads OPTIONAL (alternatives offered) | X |
          | Total Variations Produced | X |

          ## Technique Distribution
          | Technique | Count | Ads |
          |-----------|-------|-----|
          | CTA Inception | X | Ad N, N |
          | CTA Trojan Horse | X | Ad N, N |
          | CTA Confession | X | Ad N, N |
          | CTA Open Loop | X | Ad N, N |
          | CTA Social Mirror | X | Ad N, N |
          | CTA Common Enemy | X | Ad N, N |
          | CTA Double | X | Ad N, N |

          ## Fatal Errors Fixed (Summary)
          | Error | Occurrences | Severity |
          |-------|-------------|----------|
          | {error_name} | X | CRITICAL/MODERATE/MINOR |

      - action: present
        content: |
          ════════════════════════════════════════════════
          CTA REVISION COMPLETE — Conversion Alchemist™
          ════════════════════════════════════════════════

          OUTPUT: output/{niche}/ad-copies-cta-{YYYYMMDD-HHmm}.md

          RESULTS:
          - {ad_count} CTAs analyzed, scored, and enhanced
          - {ad_count x 3} total CTA variations produced (3 per ad)
          - Average improvement: +{delta} points
          - Average primary revised score: {avg_revised}/100
          - {elite_count} ELITE CTAs, {strong_count} STRONG CTAs
          - {technique_count} different primary techniques used
          - {errors_fixed} fatal errors fixed
          - 3 Barriers destroyed in all ads: Inertia, Fear, Confusion

          TOP 3 CTAs: {top_3_with_scores}

          Pipeline complete.

      - action: log
        message: "CTA REVISION DELIVERED. {ad_count} ads with optimized CTAs."
```
