# decode-podcast

Copywriter methodology distillation from podcast transcripts, plus clone agent scaffolding.

```yaml
task:
  id: decode-podcast
  name: "Decode Podcast (Clone Factory)"
  squad: ad-writer-light
  agent: podcast-decoder
  execution_mode: yolo
  elicit: false

  description: |
    Builds a reusable AI clone of a real copywriter from their podcast transcripts.
    Phase 1: Decode each transcript across the 8 methodology dimensions.
    Phase 2: Synthesize a single methodology profile (cross-transcript).
    Phase 3: Write data/copywriters/{name}/methodology-profile.yaml AND scaffold
             agents/council/council-{name}.md by filling the clone template.

    This is the clone-factory analogue of decode-patterns.md. Where the pattern-decoder
    X-rays winning ADS, the podcast-decoder X-rays a copywriter's TEACHING to reconstruct
    HOW THAT PERSON THINKS, JUDGES, AND ARGUES about copy.

    LANGUAGE RULE (bilingual analysis, English-only ad-facing fields):
    Transcripts may be PT-BR, EN-US, or mixed. The decoder reads them in their original
    language. The methodology-profile.yaml is INTERNAL analysis and MAY quote the
    copywriter's verbatim phrases in their original language (this preserves voice
    fingerprint). HOWEVER, any field that could leak into a refined AD later
    (rewrite_contributions phrasing, signature_techniques names used in copy) must be
    written so the Judge can apply it in English. When in doubt, write the field in
    English with the original phrase quoted alongside. The squad's universal ad rules
    (English-only ad copy, no invented mechanisms, etc.) are NOT relaxed for clones.

  dependencies:
    - agents/council/_council-clone-template.md

  inputs:
    transcripts:
      source: "input/copywriters/{name}/*.md"
      required: true
      min_files: 1
      note: "One or more transcript files. More transcripts -> higher confidence."

  outputs:
    - file: "data/copywriters/{name}/methodology-profile.yaml"
      description: "Structured methodology profile (the clone's source of truth)"
    - file: "agents/council/council-{name}.md"
      description: "Scaffolded clone agent, template filled from the profile"

steps:

  # ══════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION
  # ══════════════════════════════════════════════
  - id: validate-input
    name: "Validate Transcripts Exist"
    actions:
      - Resolve {name} from the command argument (folder-safe id, lowercase-kebab).
      - Confirm input/copywriters/{name}/ exists and contains >= 1 .md file.
      - If the folder is missing or empty, HALT and instruct the user to paste at least
        one transcript into input/copywriters/{name}/transcript-01.md.
      - Count total transcript files (drives the confidence rating later).

  - id: load-template
    name: "Load Clone Template"
    actions:
      - Read agents/council/_council-clone-template.md in full.
      - Note every {{PLACEHOLDER}} that must be filled in Phase 3.

  # ══════════════════════════════════════════════
  # PHASE 1: PER-TRANSCRIPT DECODE
  # ══════════════════════════════════════════════
  - id: decode-each-transcript
    name: "Decode Each Transcript (8 Methodology Dimensions)"
    repeat: "For each transcript file (1 through N)"
    actions:
      - dim_1: |
          CORE BELIEFS
          - What first-principles convictions does this person repeat?
          - Capture beliefs about copy, markets, audiences, offers, persuasion.
          - Evidence: quote the sentence(s) where the belief is stated.

      - dim_2: |
          SIGNATURE TECHNIQUES
          - Named, reusable moves this person teaches (their "plays").
          - For each: name (their term if they have one), what it does, when to use it.
          - Evidence: quote where they describe or demonstrate the technique.

      - dim_3: |
          VOCABULARY / POWER PHRASES
          - The voice fingerprint: signature words and phrases they say repeatedly.
          - Capture verbatim (original language ok). These make the clone sound like them.

      - dim_4: |
          WHAT THEY PRAISE (defense lens)
          - What makes this person say "this works / this is great copy"?
          - These become the clone's arguments when DEFENDING an ad.

      - dim_5: |
          WHAT THEY ATTACK (prosecution lens)
          - What makes this person say "this fails / this is weak / amateur"?
          - These become the clone's arguments when PROSECUTING an ad.

      - dim_6: |
          SCORING LENS
          - HOW would this person grade an ad? What dimensions do they care about most?
          - Infer 4-6 weighted dimensions from what they emphasize. Each: name, the
            question it asks, relative weight. Weights must sum to 100 in synthesis.

      - dim_7: |
          DEBATE TEMPERAMENT (informational flavor only)
          - In their teaching, do they mostly DEFEND/celebrate craft, or ATTACK/critique
            weakness? Classify tendency: defender | prosecutor | swing.
          - Most teachers are "swing" (they do both). Reserve defender/prosecutor for
            clearly skewed personalities.
          - NOTE: in the current council format temperament does NOT assign a team. Every clone
            plays BOTH sides (attacks on Team do Mal, defends on Team do Bem). Temperament only
            flavors how aggressively it attacks and how stubbornly it defends.

      - dim_8: |
          RED LINES
          - Things this person would NEVER let pass into copy (their hard nos).
          - These constrain what critiques the clone will endorse for a rewrite.

  # ══════════════════════════════════════════════
  # PHASE 2: CROSS-TRANSCRIPT SYNTHESIS
  # ══════════════════════════════════════════════
  - id: synthesize-identity
    name: "Synthesize Identity Summary"
    actions:
      - Write a 2-4 sentence IDENTITY_SUMMARY capturing how this copywriter thinks and
        argues. This becomes the clone's persona.identity body.
      - Derive a display_name (human label, e.g. "Gary Halbert") and keep {name} as the id.

  - id: merge-beliefs-techniques
    name: "Merge Beliefs + Techniques"
    actions:
      - Deduplicate core_beliefs across transcripts; keep the 5-10 strongest.
      - Deduplicate signature_techniques; keep the most distinctive (each with name/what/when).
      - Collect 6-12 vocabulary_power_phrases (the most recurrent / characteristic).

  - id: build-lenses
    name: "Build Defense + Prosecution Lenses"
    actions:
      - Consolidate what_they_praise into 4-8 concrete defense arguments.
      - Consolidate what_they_attack into 4-8 concrete prosecution arguments.
      - Each lens item must be ACTIONABLE against a real ad (points at a specific
        quality: hook grip, proof specificity, offer clarity, etc.), not a vibe.

  - id: build-scoring-lens
    name: "Build Scoring Lens (/100)"
    actions:
      - Finalize 4-6 weighted dimensions. Each: name, weight (integer), asks (the question).
      - Weights MUST sum to exactly 100. Re-balance if needed.

  - id: assign-temperament
    name: "Assign Debate Temperament (flavor only)"
    actions:
      - Set debate_temperament from dim_7 synthesis: defender | prosecutor | swing.
      - This does NOT assign a council team — every clone plays both sides. It only flavors
        attack aggression / defense stubbornness.

  - id: rewrite-contributions
    name: "Derive Rewrite Contributions + Red Lines"
    actions:
      - List what this clone would ADD to a refined ad if their side wins
        (rewrite_contributions, 3-6 items, phrased so the Judge can apply them in English).
      - List red_lines (hard nos) that block certain critiques from being applied.

  - id: rate-confidence
    name: "Rate Confidence"
    actions:
      - Set confidence = high | medium | low based on transcript volume and clarity.
        1 short transcript -> low. 2-3 solid transcripts -> medium. 4+ rich -> high.

  # ══════════════════════════════════════════════
  # PHASE 3: OUTPUT WRITING + CLONE SCAFFOLD
  # ══════════════════════════════════════════════
  - id: write-profile
    name: "Write Methodology Profile"
    actions:
      - Write data/copywriters/{name}/methodology-profile.yaml using EXACTLY this schema:
      - |
        copywriter:
          name: "{name}"                  # folder-safe id
          display_name: "{Display Name}"
          source_transcripts: {N}         # count decoded
          confidence: {high|medium|low}

        core_beliefs:                      # 5-10
          - "..."

        signature_techniques:
          - name: "..."
            what: "..."
            when: "..."

        vocabulary_power_phrases:          # 6-12, original language ok
          - "..."

        what_they_praise:                  # 4-8 defense-lens arguments
          - "..."

        what_they_attack:                  # 4-8 prosecution-lens arguments
          - "..."

        scoring_lens:                      # dimensions, weights sum to 100
          dimensions:
            - name: "..."
              weight: NN
              asks: "..."
          total: 100

        debate_temperament: {defender|prosecutor|swing}

        rewrite_contributions:             # 3-6
          - "..."

        red_lines:                         # hard nos
          - "..."

  - id: scaffold-clone
    name: "Scaffold Clone Agent"
    actions:
      - Copy agents/council/_council-clone-template.md and fill EVERY {{PLACEHOLDER}}
        from the profile just written:
        - {{NAME}} -> name (id)
        - {{DISPLAY_NAME}} -> display_name
        - {{IDENTITY_SUMMARY}} -> identity summary
        - {{CORE_BELIEFS_LIST}} -> core_beliefs as a yaml list (proper indentation)
        - {{SIGNATURE_TECHNIQUES_LIST}} -> signature techniques as a yaml list
        - {{VOCABULARY_POWER_PHRASES_LIST}} -> vocabulary as a yaml list
        - {{VOICE_TONE}} -> a short tone descriptor inferred from the transcripts
        - {{DEBATE_TEMPERAMENT}} -> debate_temperament
        - {{WHAT_THEY_PRAISE_LIST}} -> defense lens as a yaml list
        - {{WHAT_THEY_ATTACK_LIST}} -> prosecution lens as a yaml list
        - {{REWRITE_CONTRIBUTIONS_LIST}} -> rewrite_contributions as a yaml list
        - {{RED_LINES_LIST}} -> red_lines as a yaml list
        - {{SCORING_LENS_BLOCK}} -> scoring_lens dimensions block (weights sum to 100)
      - Write the filled result to agents/council/council-{name}.md.
      - Ensure NO {{...}} placeholder survives in the output file.

  - id: deliver
    name: "Deliver + Sync Reminder"
    actions:
      - Report: profile path, clone path, display_name, debate_temperament, confidence.
      - Remind the user that a NEW clone agent file was created and, if a skill-cache
        mirror exists at .claude/commands/ad-writer-light/, agents/council/council-{name}.md
        must be copied there for the council to see it.
```
