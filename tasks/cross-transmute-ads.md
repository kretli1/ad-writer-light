# cross-transmute-ads

Cross-niche acquire. Produce ONE ad that follows the invisible structure of a SOURCE-niche champion ad, line by line, but rewritten ENTIRELY in the vocabulary, avatar, mechanisms, villains, proof and CTA of a DIFFERENT TARGET niche. Same emotional spine, completely different domain.

```yaml
task:
  id: cross-transmute-ads
  name: "Cross-Niche Transmute Acquire (1 Ad)"
  squad: ad-writer-light
  agent: ad-writer
  execution_mode: yolo
  elicit: false

  description: |
    CROSS-TRANSMUTE = same invisible structure as a champion ad from niche A
    (source), rewritten to convert for niche B (target). The emotional skeleton
    that made the source champion work is preserved line by line. EVERYTHING the
    listener actually hears — mechanism names, avatar pains, identity, villains,
    proof, CTA framing — is swapped to the TARGET niche.

    This is NOT a same-niche transmute. The source ad and the target audience
    belong to DIFFERENT niches. The structure travels; the vocabulary does not.

    CORE RULE: preserve the EMOTIONAL JOB of every line of the source spine.
    Re-express that job using the TARGET niche's domain.

    Each line of the cross-transmuted ad must make the TARGET listener feel the
    SAME thing the corresponding source line made the SOURCE listener feel — but
    achieved entirely through the target niche's reality (its pains, its
    mechanism names, its enemies, its proof, its desire).

    FORMAT comes FROM the source champion. If the champion is a long first-person
    narrative, the cross-transmuted ad is also a long first-person narrative. If
    it is an ultra-short curiosity hook, so is the output. Never invent a format
    the source champion does not use.

    LENGTH is governed by the TARGET niche, not the source. The ad must deploy in
    the target market, so it tracks the target's average reference word count
    (the `reference_target_word_count` passed in by the pipeline), +/- 20%. A
    source champion of eight hundred words cross-transmuted into a target niche
    whose ads average four hundred words must compress to the target band. The
    structure survives; the runtime does not have to.

    BRAIN BANK: the ad uses one LEAD brain (from the 11 copywriter profiles). In
    a batch the lead brain is pre-assigned and rotates across iterations.

    MECHANISM NAMES come FROM the TARGET niche references (never the source,
    never invented). The source mechanism is MAPPED to a target mechanism of the
    same structural role. POWER WORDS in the first 1-2 sentences come from the
    TARGET niche vocabulary.

    CRITICAL: Ads are VOICEOVER NARRATION (spoken audio). Never "reading." Always
    "hearing/listening." The listener HEARS, never reads.

  core_principle: |
    CROSS-TRANSMUTATION RULE:
    For every line in the source spine, ask:
    1. What EMOTIONAL JOB does this line do on the listener?
       (e.g., "stop the scroll", "validate their pain", "name the villain",
        "prove it works", "make not-clicking feel like a loss")
    2. What does the SOURCE niche use to achieve that job?
       (e.g., source mechanism "Hidden Tokyo Tea", source villain "the Ozempic
        factory", source pain "can't fit old clothes")
    3. Now achieve the SAME JOB using the TARGET niche's reality.
       (e.g., target mechanism "viral cinnamon recipe" from the diabetes refs,
        target villain "Big Pharma insulin racket", target pain "morning glucose
        spikes that scare you")

    The emotional job is FIXED. The DOMAIN is fully replaced by the target niche.

    The ad must NEVER:
    - Reuse the source champion's exact words, mechanism names, or proof details
    - Carry source-niche pains, villains, or avatar markers into the output
    - Invent a target mechanism that does not appear in the target references
    - Use a format that does not exist in the source champion

    The ad MUST:
    - Follow the invisible structure of the source champion line by line
    - Achieve the same emotional job at each line
    - Use the same FORMAT as the source champion (narrative, ultra-short, etc.)
    - Land within the TARGET length band (+/- 20% of reference_target_word_count)
    - Use mechanism names FROM the TARGET references only (translated literally
      to English if the target reference is PT-BR)
    - Put TARGET power words in the first 1-2 sentences
    - Be English (US) only. Carry the three uppercase labels **HOOK:**, **BODY:**, **CTA:**
    - Be VOICEOVER NARRATION. Never "reading." Always "hearing/listening".

  dependencies:
    - agents/ad-writer.md (DNA bank and generation protocol)
    - agents/pattern-decoder.md (the source spine is produced by the decoder upstream)
    - templates/output-template.md (output format)

  inputs:
    source_spine:
      file: "{run_folder}/source-spine.md"
      required: true
      description: |
        The line-by-line invisible structure (8-layer decode + emotional spine)
        of the SOURCE champion ad, produced by @pattern-decoder in the pipeline
        phase immediately before this one. This is the MAP. It lists, for every
        block of the champion, the emotional job and the structural role
        (hook anatomy, mechanism position, proof type, CTA logic). The acquire
        follows this map; it does NOT re-read the raw source ad for wording.
    target_synthesis_brief:
      file: "data/{target_niche}/synthesis-brief.md"
      required: true
      description: |
        The TARGET niche emotional DNA map: composite avatar, emotional center
        of gravity, mechanism playbook, villain library, proof strategy, CTA
        blueprint. EVERYTHING audience-facing in the output comes from here.
    target_pattern_analysis:
      file: "data/{target_niche}/pattern-analysis.yaml"
      required: true
      description: |
        TARGET 8-layer decode. Source of the target mechanism inventory, target
        power words, target authority sources, target avg_reference_word_count.
    target_reference_ads:
      file: "input/{target_niche}/reference-ads.md"
      required: true
      description: |
        The TARGET reference pool. The mechanism-name / villain / authority test
        ("does this exact element appear in the references?") runs against THIS
        file, never the source niche.

  outputs:
    - file: "{run_folder}/ad-copy-working.md"
      description: "1 cross-transmuted ad in Format A, written in the target niche vocabulary, with a 4-dimension scorecard. The pipeline owns the file path via run_folder / output_override."

steps:

  # ══════════════════════════════════════════════
  # PREPARATION
  # ══════════════════════════════════════════════
  - id: load-inputs
    name: "Load Source Spine + Target Vocabulary"
    actions:
      - Read {run_folder}/source-spine.md completely — internalize the source
        champion's invisible structure block by block (every emotional job, every
        structural role).
      - Read data/{target_niche}/synthesis-brief.md completely.
      - Read data/{target_niche}/pattern-analysis.yaml completely.
      - Read input/{target_niche}/reference-ads.md completely.
      - Internalize the TARGET composite avatar profile (demographics, pains, identity).
      - Internalize the TARGET emotional center of gravity.
      - Internalize the TARGET mechanism playbook (exact mechanism names).
      - Internalize the TARGET villain library and authority sources.
      - Internalize the TARGET proof strategy and CTA blueprint.
      - Read reference_target_word_count (TARGET avg) passed in by the pipeline.

  - id: build-mechanism-map
    name: "Map Source Roles → Target Vocabulary"
    actions:
      - For EACH named/structural element in the source spine, find the target
        element that plays the SAME structural role, drawn ONLY from the target
        references. Build the CROSS-NICHE MAPPING TABLE:
        | Source element (role) | Target replacement | Target source line |
        |-----------------------|--------------------|--------------------|
        | mechanism (gimmick)   | {target mechanism} | quote target ref   |
        | primary villain       | {target villain}   | quote target ref   |
        | authority / proof src | {target authority} | quote target ref   |
        | core pain             | {target pain}      | quote target avatar|
        | identity payoff       | {target identity}  | quote target avatar|
      - HARD RULE: every "Target replacement" MUST trace to a literal line in
        input/{target_niche}/reference-ads.md or data/{target_niche}/synthesis-brief.md.
        If you cannot find a target element for a role, use the closest target
        mechanism by role — NEVER invent one and NEVER carry the source element.
      - This table is the translation key. Generation follows it strictly.

  # ══════════════════════════════════════════════
  # GENERATION (x1)
  # ══════════════════════════════════════════════
  - id: cross-transmute-the-ad
    name: "Cross-Transmute One Ad"
    per_iteration:

      step_1:
        name: "Walk the Source Spine"
        action: |
          Load the COMPLETE block-by-block invisible structure of the source
          champion from source-spine.md. Every block, every emotional job, in
          order. This is the map you will follow. Block by block.

      step_2:
        name: "Activate Brain Combination"
        action: |
          Activate the lead brain (pre-assigned by the pipeline; in a single run
          pick the brain that best fits the source format). The lead brain sets
          voice and style. Support brains add texture.

      step_3:
        name: "Write Hook (Cross-Transmuted)"
        action: |
          Write the opening hook achieving the SAME emotional job as the source
          champion's hook, but using the TARGET niche reality.

          RULE: keep the JOB, replace the DOMAIN.
          - If the source hook uses authority, the target hook also uses authority,
            with a TARGET authority source (from the target references).
          - If the source hook uses a conditional filter ("If you have ..."),
            the target hook filters on the TARGET condition (e.g., "If your
            morning glucose ...").
          - If the source hook uses anger/curiosity/shame, mirror that emotion,
            aimed at the TARGET pain and TARGET villain.

          CRITICAL: TARGET power words MUST appear in the first 1-2 sentences.
          The hook must read as a native target-niche ad, not a translated
          weight-loss ad. English (US) only, preceded by the literal label
          `**HOOK:**` on its own line.

      step_4:
        name: "Write Body (Cross-Transmuted, English-only, labeled **BODY:**)"
        action: |
          Write the body in English (US) only, preceded by the literal label
          `**BODY:**` on its own line. Follow the source spine BLOCK BY BLOCK.

          FOR EVERY BLOCK of the source spine:
          1. Identify the EMOTIONAL JOB of that block (from source-spine.md).
          2. Write a NEW block that achieves the SAME job using the TARGET niche
             reality (target mechanism, target proof, target villain, target pain),
             per the CROSS-NICHE MAPPING TABLE.
          3. Keep the same FORMAT and pacing as the source (narrative stays
             narrative, short punchy stays short punchy).

          HARD RULES:
          - Mechanism names come FROM the TARGET references. Never the source,
            never invented. Translate literally to English if the target ref is
            PT-BR (e.g., "receita viral de canela" → "viral cinnamon recipe").
          - NO source-niche residue: no source mechanism names, no source pains,
            no source villains, no source proof details leak into the output.
          - Slippery slide: every sentence compels the next.
          - No filler, no throat-clearing, no fluff.
          - ZERO standalone numeric digits (medical acronyms like GLP-1, A1C,
            type 2, omega-3, B12, COVID-19 KEEP their digits). All other numbers
            spelled out as words.
          - ZERO em dashes. Use periods or commas.
          - Track the TARGET length band (the pipeline enforces +/- 20% of
            reference_target_word_count at the gate).

      step_5:
        name: "Write CTA (Cross-Transmuted, English-only, labeled **CTA:**)"
        action: |
          Write the CTA in English (US) only, preceded by the literal label
          `**CTA:**` on its own line. Achieve the SAME CTA emotional job as the
          source champion, expressed through the TARGET CTA blueprint.

          If the source uses censorship urgency, the target also uses urgency,
          aimed at the target offer. If the source uses a soft invitation, mirror
          that. Default button label: "Learn More". No button color/animation/
          shape/size references.

      step_6:
        name: "Source-Residue + Cross-Batch Hook Check"
        action: |
          - RESIDUE SCAN: re-read the ad. Confirm ZERO source-niche vocabulary
            survived (no source mechanism, villain, pain, or proof detail). If any
            survived, replace it with the target equivalent from the mapping table.
          - If previous cross-transmute output files exist in the target niche
            output folder (batch mode): verify this ad's opening hook uses a
            DIFFERENT approach/wording than previous iterations built from the same
            source champion. Same emotional job is expected; the words must differ.

      step_7:
        name: "Score"
        action: |
          Score this ad across 4 dimensions (1-10 each):

          HOOK:
          10 = Physically impossible for a TARGET-niche listener to scroll past
          1-3 = Weak, would get scrolled past

          CREDIBILITY:
          10 = Target proof feels like reality, not persuasion
          1-3 = No credible target proof

          CTA:
          10 = Not clicking feels like a loss
          1-3 = Confusing or weak

          CROSS-FIT (replaces ORIGINALITY for this mode):
          10 = Reads as a native target-niche ad AND the source emotional spine
               is fully intact, with zero source residue
          1-3 = Either reads like a translated source ad (residue) OR the source
               structure was lost in the rewrite

          Include brief justification for each score, and attach the
          CROSS-NICHE MAPPING TABLE so the structure→vocabulary swap is auditable.

  # ══════════════════════════════════════════════
  # POST-GENERATION VALIDATION
  # ══════════════════════════════════════════════
  - id: validate
    name: "Validate The Ad"
    actions:
      - Verify exactly 1 ad present.
      - Verify English-only (no PT-BR text anywhere in the ad copy).
      - Verify the three uppercase labels `**HOOK:**`, `**BODY:**`, `**CTA:**`.
      - Verify TARGET power words appear in the first 1-2 sentences of the hook.
      - Verify EVERY mechanism name traces to input/{target_niche}/reference-ads.md
        (translated literally to English if the target ref was PT-BR). NONE from
        the source niche, none invented.
      - Verify ZERO source-niche residue (no source mechanism / villain / pain /
        proof detail anywhere in the ad).
      - Verify no Portuguese labels (Hook Original, Corpo, etc.).
      - Verify no placeholder text or meta-commentary inside the ad copy.
      - Verify ZERO standalone numeric digits (medical acronyms keep digits).
      - Verify ZERO em dashes.
      - Verify ZERO "reading" references (voiceover narration only).
      - STRUCTURE FIDELITY CHECK:
        - The ad follows the SAME emotional block sequence as the source spine.
        - The ad uses the SAME FORMAT as the source champion.
        - The ad lands within the TARGET length band (+/- 20% of
          reference_target_word_count).
```
