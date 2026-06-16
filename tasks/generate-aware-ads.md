# generate-aware-ads

Generate ONE ad calibrated to a single awareness stage (Eugene Schwartz's 5 stages of awareness). The awareness stage is the acquisition leverage point: it dictates the lead type, where the mechanism enters, the proof load, the CTA aggression, and the natural length. Everything else (niche vocabulary, output rules) is identical to `generate-ads`.

```yaml
task:
  id: generate-aware-ads
  name: "Generate Awareness-Stage Ad Copy (Acquire — Schwartz Ladder)"
  squad: ad-writer-light
  agent: ad-writer
  execution_mode: yolo
  elicit: false

  description: |
    Generates EXACTLY 1 ad copy from the synthesis brief, pitched at a SPECIFIC
    awareness stage. Same emotional DNA and niche vocabulary as generate-ads, but
    the structure is reconfigured by the awareness stage of the prospect. This is
    the acquire phase of *solo-aware (and every iteration of *solo-aware-batch).

    This task produces the ad in FORMAT A (`**HOOK:**` / `**BODY:**` / `**CTA:**`).
    The hook layer downstream transforms it to Format B (4 hooks). Do NOT pre-split
    hooks here.

  dependencies:
    - agents/ad-writer.md (DNA bank and generation protocol)
    - data/{niche}/synthesis-brief.md (emotional blueprint)
    - data/{niche}/pattern-analysis.yaml (mechanism inventory, power words, length bands)
    - input/{niche}/reference-ads.md (mechanism vocabulary + length anchors)

  inputs:
    niche:
      required: true
    awareness_stage:
      required: true
      type: "string | integer"
      description: |
        The target Schwartz awareness stage. Accepts a number 1-5 OR a name.
        Resolved by the pipeline BEFORE this task runs (default problem-aware if
        the user omitted it). Passed in already-normalized to one of:
        unaware | problem | solution | product | most
    synthesis_brief:
      file: "data/{niche}/synthesis-brief.md"
      required: true
    reference_target_word_count:
      required: true
      description: "Length anchor computed by the pipeline (avg of references, biased to the stage's natural length)."

  outputs:
    - description: "1 ad copy in Format A with a 5-dimension scorecard (incl. Awareness Fit)."

# ════════════════════════════════════════════════════════════
# AWARENESS STAGE PLAYBOOK (the ONLY logic new to this mode)
# ════════════════════════════════════════════════════════════
# The stage reconfigures HOW the proven niche DNA is delivered. It never invents
# new mechanisms, villains, proof, or vocabulary — those still come from the
# references. It only changes the ORDER, the WEIGHT, and the TEMPERATURE.

awareness_stage_playbook:

  unaware:
    stage_number: 1
    prospect_state: "Does not know they have the problem. No solution-seeking yet."
    lead: |
      Indirect lead. Open on a story, an identity statement, or raw curiosity.
      ZERO product, ZERO mechanism, ZERO pitch in the opening. Earn attention
      first; the prospect must not feel 'sold to' in the first breath.
    mechanism_entry: "Late — last third only, after the problem has been made real."
    proof_load: "Light early, builds late. Story-as-proof dominates."
    cta: "Soft, discovery-framed. Invite to learn, not to buy."
    natural_length: "Long (narrative needs room). Anchor to a long/narrative reference."
    lead_brains: "Collier, Halbert (storytelling instinct), Sugarman (slippery slide)."

  problem:
    stage_number: 2
    prospect_state: "Feels the problem, has not yet named a solution category."
    lead: |
      Agitate the problem the prospect already feels. Name the pain precisely in
      their own words. Make them think 'that's exactly me' before any solution.
    mechanism_entry: "Middle — at the pivot from problem to solution category."
    proof_load: "Moderate. Enough to make the solution category credible."
    cta: "Moderate. Points to the solution category, not a hard close."
    natural_length: "Medium. Anchor to the reference average."
    lead_brains: "Schwartz (problem framing), Bencivenga (agitation), Makepeace."

  solution:
    stage_number: 3
    prospect_state: "Knows solutions exist; doesn't know THIS mechanism / why it's different."
    lead: |
      Differentiate the unique mechanism against the solutions the prospect has
      already tried or heard of. The mechanism is the STAR from early on. Lead
      with the 'why this is different' angle.
    mechanism_entry: "Early — it is the headline idea."
    proof_load: "Moderate-heavy. Proof must justify the mechanism's superiority."
    cta: "Moderate-strong. 'Why THIS mechanism' justifies the next step."
    natural_length: "Medium. Anchor to the reference average."
    lead_brains: "Schwartz (mechanism), Georgi, Sugarman."

  product:
    stage_number: 4
    prospect_state: "Knows the product; not yet convinced it's worth it."
    lead: |
      Lead with the offer, superiority, and proof. Stack believability. Handle the
      'is it worth it / will it work for me' doubt with risk-reversal.
    mechanism_entry: "Assumed — already known, reinforced not re-explained."
    proof_load: "Heavy. Proof + risk-reversal carry the ad."
    cta: "Strong. Proof and guarantee push the decision."
    natural_length: "Medium-short. Anchor to a shorter reference."
    lead_brains: "Kennedy (offer), Ogilvy (proof), Bencivenga."

  most:
    stage_number: 5
    prospect_state: "Ready to act; needs the deal / a reason to move NOW."
    lead: |
      Minimal warm-up. Lead with the offer, the deadline, and a direct CTA. This
      is the deal-closer. Get to the action fast.
    mechanism_entry: "Assumed — barely mentioned."
    proof_load: "Light. A reminder, not a build."
    cta: |
      Maximum. Direct, urgent. Any urgency/scarcity MUST carry a credible, stated
      reason (OG-14) — never a reason-less deadline.
    natural_length: "Short. Anchor to the shortest reference band."
    lead_brains: "Kennedy (urgency), Halbert (direct close)."

steps:

  # ══════════════════════════════════════════════
  # PREPARATION
  # ══════════════════════════════════════════════
  - id: load-inputs
    name: "Load Generation Inputs"
    actions:
      - Read data/{niche}/synthesis-brief.md completely
      - Internalize composite avatar profile, emotional center of gravity, mechanism playbook, proof strategy, CTA blueprint
      - Read data/{niche}/pattern-analysis.yaml for mechanism inventory, niche power words, and length bands
      - Confirm the resolved awareness_stage (one of: unaware | problem | solution | product | most)
      - Load the matching row from awareness_stage_playbook above — it governs lead, mechanism entry, proof load, CTA, length, and lead-brain choice

  - id: prepare-brain
    name: "Activate DNA Bank (single lead brain)"
    actions:
      - Load the 11 copywriter brain profiles from the @ad-writer definition
      - Pick ONE lead brain that fits the stage (see lead_brains in the playbook row). If the pipeline passed a pre_assigned_brain (batch mode), honor it.
      - A 2nd support brain MAY be channeled, but only one lead.

  # ══════════════════════════════════════════════
  # GENERATION (x1, stage-calibrated)
  # ══════════════════════════════════════════════
  - id: generate-one-ad
    name: "Generate 1 Awareness-Stage Ad"
    actions:

      step_1:
        name: "Confirm Stage Brief"
        action: |
          Restate, for this run: the awareness stage, the prospect_state, the
          required lead type, where the mechanism enters, the proof load, the CTA
          temperature, and the natural length band. Every choice below MUST obey
          this row of the playbook.

      step_2:
        name: "Write Hook (English-only, labeled **HOOK:**)"
        action: |
          Write the opening hook (1-3 sentences) in English (US) only, preceded by
          the literal label `**HOOK:**` on its own line.
          - The hook's OPENING MOVE is dictated by the stage's `lead`:
            * unaware → story/identity/curiosity, no product, no mechanism
            * problem → agitate the named pain
            * solution → lead with the differentiated mechanism
            * product → lead with offer/superiority/proof
            * most → lead with offer/deadline/direct pull
          - Niche power words MUST appear in the first 1-2 sentences (extract from
            references; translate literally if PT-BR). EXCEPTION for unaware: power
            words may arrive by sentence 2-3 if the indirect lead demands it, but
            no later.
          - Stop the scroll; the listener knows within 2 seconds what world this is.
          - ZERO numeric digits (spell out; medical acronyms like GLP-1, A1C, type 2 keep digits).
          - ZERO em dashes. Voiceover narration (hear/listening, never read/reading).

      step_3:
        name: "Write Body (English-only, labeled **BODY:**)"
        action: |
          Write the body in English (US) only, preceded by `**BODY:**` on its own line.
          - Slippery slide: every sentence compels the next. No filler.
          - Introduce the mechanism at the stage-appropriate point (mechanism_entry).
            Unaware/problem: hold it back. Solution: it's the star. Product/most: assumed.
          - Mechanism names come from the reference vocabulary ONLY (literal translation
            if PT-BR). Never invent.
          - Deploy proof at the stage-appropriate load (proof_load).
          - Run the emotional engine from opening to peak; stay in the avatar's language.
          - ZERO standalone digits (medical acronyms keep digits). ZERO em dashes.

      step_4:
        name: "Write CTA (English-only, labeled **CTA:**)"
        action: |
          Write the CTA in English (US) only, preceded by `**CTA:**` on its own line.
          - Match the stage's CTA temperature (cta): soft/discovery for unaware,
            up to maximum/direct for most-aware.
          - Default button label "Learn More" (Meta standard). Never invent labels.
            Never reference button color/animation/shape/size.
          - ANY scarcity/urgency claim (especially at product/most stages) MUST carry
            a credible, stated reason the listener grasps in one breath (OG-14). A
            reason-less deadline is FORBIDDEN — fall back to consequence-of-inaction
            or curiosity urgency if you cannot articulate a believable why.

      step_5:
        name: "Score (5 dimensions)"
        action: |
          Score honestly (1-10 each):

          HOOK — 10 = impossible not to keep listening; 1-3 = scrolled past.
          CREDIBILITY — 10 = proof feels like reality; 1-3 = fabricated/absent.
          CTA — 10 = not acting feels like a loss; 1-3 = confusing/weak.
          ORIGINALITY — 10 = completely fresh vs references; 1-3 = derivative.
          AWARENESS FIT — does the ad actually speak to a prospect AT this stage?
            10 = textbook fit: lead type, mechanism timing, proof load, and CTA
                 temperature all match the stage; a colder/warmer prospect would
                 clearly be the wrong audience.
            6-7 = mostly right but one lever is off (e.g., mechanism arrives a beat
                 too early for unaware, or CTA too soft for most-aware).
            1-3 = stage-agnostic: reads like a generic generate, ignores the stage.
          Include a one-line justification per dimension. AWARENESS FIT below 7
          means the stage calibration failed — revise the off lever and re-score
          before handing off to the pipeline.

      step_6:
        name: "Uniqueness Check"
        action: |
          Compare the opening hook against all reference ad opening hooks (mentally
          translated to English if PT-BR). If >40% similar, rewrite with a different
          approach while keeping the stage calibration, then re-score.

  # ══════════════════════════════════════════════
  # POST-GENERATION VALIDATION
  # ══════════════════════════════════════════════
  - id: validation
    name: "Validate The Ad"
    actions:
      - Verify exactly 1 ad present, English-only, with `**HOOK:**` / `**BODY:**` / `**CTA:**` labels
      - Verify the stage calibration holds (lead type, mechanism entry, proof load, CTA temperature match the resolved stage)
      - Verify power words in first 1-2 sentences of the hook (unaware exception: by sentence 3 max)
      - Verify mechanism names trace to reference vocabulary (no inventions)
      - Verify ZERO standalone numeric digits (medical acronyms exempt) and ZERO em dashes
      - Verify any scarcity/urgency claim carries a credible stated reason (OG-14)
      - Verify no placeholder text or meta-commentary
      - Verify LENGTH PARITY: ad word count within +/- 20% of reference_target_word_count
      - Record: acquired_word_count, lead_brain, awareness_stage, Awareness Fit score
```
