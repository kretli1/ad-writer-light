# run-council-debate

Adversarial Copywriter Council. EVERY clone plays BOTH sides: an EVIL version that only attacks and a GOOD version that only defends. The whole roster attacks as **Team do Mal** (Side A), then the whole roster defends as **Team do Bem** (Side B). Three stages: Attack → Defense → Cross-Rebuttal. The Judge declares which team won (Mal or Bem) and ALWAYS rewrites the ad — strongly if Mal wins, with minimal polish if Bem wins. The refined ad does NOT pass through the 7-layer pipeline — the Judge produces it directly. Always YOLO after the niche is confirmed.

---

## COUNCIL LAW (READ FIRST — OVERRIDES EVERYTHING BELOW)

**This task ORCHESTRATES a debate. The arguments come from the clone agents; the verdict and rewrite come from the Judge.**

1. **Every clone is instantiated TWICE.** There is no team split by temperament. Each `agents/council/council-{name}.md` argues as its EVIL self in Stage 1 (attack only, driven by its `prosecution_lens`) and as its GOOD self in Stage 2 (defend only, driven by its `defense_lens`). Same brain, two masks. **Team do Mal** = every clone in evil mode. **Team do Bem** = every clone in good mode.

2. **Clones argue in character.** Each clone file is loaded IN FULL and argues from its own methodology profile (`data/copywriters/{name}/methodology-profile.yaml`). The orchestrator never flattens clones into one generic critic — the adversarial signal comes from each clone being unmistakably itself, in both of its masks.

3. **The debate text is internal analysis.** Stage arguments, scores, and the verdict MAY be PT-BR or EN. This is the ONE place the squad's English-only rule is relaxed — because it is not ad copy.

3a. **DUAL VERDICT — every analysis ALWAYS quotes BOTH a right line and a wrong line.** No clone, in either stage, may quote only one side. EVERY clone entry (Mal attack AND Bem defense) MUST surface:
   - **O que julguei CERTO** — at least one concrete champion line the clone considers strong, with WHY.
   - **O que julguei ERRADO** — at least one concrete champion line the clone considers weak, with WHY.
   The difference between the two stages is only EMPHASIS: the Mal entry leads with the wrong line (attack) but still names a right line; the Bem entry leads with the right line (defense) but still names a wrong line. Never one-sided.

3b. **BILINGUAL QUOTES — every quoted champion line appears in English AND Portuguese.** The champion ad is English; each quote the clones (and the verdict) pull MUST be rendered as an `[EN]` line followed by a faithful `[PT]` translation, so the user can read the analysis fast. This applies to debate-transcript.md and verdict.md quotes.

3c. **IMPROVEMENT — every wrong line carries a fix.** At the bottom of each clone entry, for EVERY line the clone judged ERRADO, the clone states HOW it would improve it ("Como eu consertaria"). The fix must respect all squad red lines and ad rules (no invented mechanisms/places/authorities). This is diagnosis WITH a remedy, never a bare complaint.

4. **The refined ad is delivered in Portuguese FIRST, then translated to English only after the user approves.** The Judge produces `refined-ad-pt.md` (the rewrite IN PORTUGUESE) for the user to review. The chief presents it and HALTS for an OK. ONLY after the user approves does the rewrite get translated into `refined-ad-en.md`, which then obeys EVERY squad universal rule without exception: English-only, Format B labels, voiceover narration (hear/listen, never read), zero standalone digits (medical acronyms exempt), zero em dashes, default button "Learn More", mechanism names from the champion/reference vocabulary only (never invented), no button color/shape/size references. The Judge runs the ad-quality-gate subset on the ENGLISH version before shipping. Both files are kept (PT review draft + EN final). If the user requests changes, revise `refined-ad-pt.md` and re-present before translating.

5. **Three stages. Exactly three.** Stage 1 (Mal attacks) → Stage 2 (Bem defends) → Stage 3 (cross-rebuttal) → Judge. No multi-round convergence loops.

6. **The Judge ALWAYS rewrites, conditional on the winner.**
   - **Team do Mal wins** → the ad has proven weaknesses → STRONG rewrite applying every surviving evil critique that passes the acceptance filter.
   - **Team do Bem wins** → the ad is proven strong → PRESERVE it; ship near-verbatim with only minimal polish (apply only the rare evil critique that still survived AND passes the filter; reinforce the blocks the defense protected). Tight length parity.
   - **Split** → apply the surviving evil critiques that pass the filter, while explicitly protecting the blocks the defense proved strong.
   In all three outcomes the refined ad is produced — `refined-ad-pt.md` first (review), then `refined-ad-en.md` after the user's OK.

7. **DIAGNOSE → STRENGTHEN → PRESERVE.** The Judge strengthens only what Team do Mal proved weak and preserves what Team do Bem proved strong. No demolish-and-rebuild. Length parity with the champion (±20%).

---

## CHAMPION RESOLUTION ORDER

1. If `{ad_source}` argument is a path to an existing file (e.g. a prior `output/{niche}/.../ad-copy.md`) → judge THAT file.
2. Else if `input/{niche}/champion-ad.md` exists → judge it (DEFAULT).
3. Else → HALT and instruct the user to paste the champion ad into `input/{niche}/champion-ad.md`. This is the ONLY allowed stop.

---

## ROSTER RULE (no team split, no RNG)

- Roster glob = `agents/council/council-*.md` MINUS two non-clones: `_council-clone-template.md`
  (underscore scaffold — excluded by the prefix) and `council-judge.md` (the Judge is not a debater
  and MUST be filtered out explicitly, since it matches the `council-*` pattern).
- **Every clone in the roster appears on BOTH teams.** Team do Mal = the full roster in evil mode.
  Team do Bem = the full roster in good mode. There is NO division of clones between teams.
- `debate_temperament` no longer assigns a side. It is now INFORMATIONAL ONLY — it flavors how
  aggressively a clone attacks and how stubbornly it defends, not which team it sits on.
- Roster size rules:
  - **0 clones** → HALT, instruct the user to run `*clone-copywriter {name}` at least once.
  - **1 clone** → valid: the single clone attacks as its evil self and defends as its good self
    (a true self-debate between its two masks). Banner `mode: solo-roster (1 clone)` in the transcript.
  - **2+ clones** → full debate; both teams fielded by the entire roster.

---

```yaml
task:
  id: run-council-debate
  name: "Council Debate (Team do Mal vs Team do Bem + Judge)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*council {niche} [{ad_source}]"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  description: |
    Submits a champion ad to an adversarial copywriter council. The whole roster attacks as
    Team do Mal (why it fails), then the whole roster defends as Team do Bem (why it works),
    then one cross-rebuttal round follows. The Judge declares the winning team and ALWAYS
    rewrites the ad (strongly if Mal wins, minimal polish if Bem wins). The rewrite is delivered
    in Portuguese first (refined-ad-pt.md) for review, then translated to English (refined-ad-en.md)
    after the user's OK. Output folder: output/{niche}/council-{YYYYMMDD-HHmm}/ with
    debate-transcript.md + verdict.md + refined-ad-pt.md (+ refined-ad-en.md after approval).

  phases:

    # ── PHASE 0: RESOLVE CHAMPION ───────────────────────────────
    - id: resolve-champion-ad
      name: "Resolve Champion Ad"
      actions:
        - Apply the CHAMPION RESOLUTION ORDER above.
        - Load the champion ad text verbatim. Detect its format (A or B) for reference.
        - Note the champion word count (length-parity anchor for the rewrite, ±20%).

    # ── PHASE 1: LOAD ROSTER ────────────────────────────────────
    - id: load-roster
      name: "Load Council Roster"
      actions:
        - Glob agents/council/council-*.md, excluding _council-clone-template.md AND council-judge.md.
        - For each clone, read its agent file AND its data/copywriters/{name}/methodology-profile.yaml.
        - Apply roster-size rules from ROSTER RULE (halt on 0, solo-roster banner on 1).
        - Every clone will field BOTH a Mal seat and a Bem seat. No team assignment step is needed.

    # ── PHASE 2: STAGE 1 — TEAM DO MAL ATTACKS ──────────────────
    - id: attack-stage
      name: "Stage 1 — Team do Mal (every clone attacks)"
      actions:
        - For EVERY clone, argue (in its evil mask, in character) why the champion ad FAILS,
          driven by that clone's prosecution_lens.
        - DUAL VERDICT (COUNCIL LAW 3a): the entry leads with the WRONG line (the attack) but MUST
          also name at least one line the clone judges CERTO. Never one-sided.
        - BILINGUAL (LAW 3b): every quoted champion line is rendered `[EN] "..."` then `[PT] "..."`.
        - IMPROVEMENT (LAW 3c): for EVERY line judged ERRADO, the clone states "Como eu consertaria"
          at the bottom of its entry, respecting all red lines and squad ad rules.
        - Each clone scores the ad with its own scoring_lens (/100), with the dimension breakdown.
          This is the MAL score for that clone.

    # ── PHASE 3: STAGE 2 — TEAM DO BEM DEFENDS ──────────────────
    - id: defense-stage
      name: "Stage 2 — Team do Bem (every clone defends)"
      actions:
        - For EVERY clone, argue (in its good mask, in character) why the champion ad WORKS,
          driven by that clone's defense_lens.
        - DUAL VERDICT (COUNCIL LAW 3a): the entry leads with the RIGHT line (the defense) but MUST
          also name at least one line the clone judges ERRADO. Never one-sided.
        - BILINGUAL (LAW 3b): every quoted champion line is rendered `[EN] "..."` then `[PT] "..."`.
        - IMPROVEMENT (LAW 3c): for EVERY line judged ERRADO, the clone states "Como eu consertaria"
          at the bottom of its entry, respecting all red lines and squad ad rules.
        - Each clone scores the ad with its own scoring_lens (/100), with the breakdown.
          This is the BEM score for that clone.

    # ── PHASE 4: STAGE 3 — CROSS-REBUTTAL (exactly one) ─────────
    - id: rebuttal-stage
      name: "Stage 3 — Cross-Rebuttal (ONE round)"
      actions:
        - Team do Mal responds to Team do Bem's strongest standing defense (refute or concede).
        - Team do Bem responds to Team do Mal's strongest standing attack (refute or concede).
        - Mark every Stage 1 attack and every Stage 2 defense `standing` or `refuted` after this exchange.
        - STOP. No further stages.

    # ── PHASE 5: JUDGE SYNTHESIS ────────────────────────────────
    - id: judge-synthesis
      name: "Judge Synthesis (verdict + refined ad)"
      delegate_to: "@council-judge"
      actions:
        - Hand the Judge: champion ad, full debate record, the roster, all clone profiles.
        - Judge runs its synthesis_rubric (aggregate Mal vs Bem scores → mark arguments →
          declare winning team → critique-acceptance filter → conditional rewrite → gate).
        - Winner is Team do Mal | Team do Bem | Split. Rewrite intensity follows COUNCIL LAW #6.
        - The Judge writes the rewrite IN PORTUGUESE as refined-ad-pt.md (review draft). It does
          NOT produce the English version yet (COUNCIL LAW #4). The ad-quality-gate runs on the
          ENGLISH version, which is only built after the user approves (see Phase 7).

    # ── PHASE 6: DELIVERY (Portuguese review draft) ─────────────
    - id: delivery
      name: "Write Output Files (PT review draft)"
      actions:
        - Create output/{niche}/council-{YYYYMMDD-HHmm}/.
        - Write debate-transcript.md, verdict.md, refined-ad-pt.md per the skeletons below.
          (debate-transcript and verdict carry bilingual EN+PT quotes per LAW 3b; refined-ad-pt.md
          is the rewrite IN PORTUGUESE.)
        - Report the three paths and the winning team. Confirm Squad Containment (all inside the squad dir).
        - PRESENT the Portuguese refined ad to the user and HALT for approval (this is the one allowed
          review stop). Ask the user to reply with an OK to translate, or with change requests.

    # ── PHASE 7: APPROVAL GATE → ENGLISH TRANSLATION ────────────
    - id: translate-on-approval
      name: "Translate to English (after user OK)"
      delegate_to: "@council-judge"
      actions:
        - WAIT for the user. If the user requests changes, revise refined-ad-pt.md and re-present
          (loop Phase 6 present → Phase 7 wait) until the user approves.
        - On approval, the Judge translates refined-ad-pt.md into refined-ad-en.md applying EVERY
          squad ad rule: English-only, Format B labels, voiceover narration (hear/listen, never read),
          zero standalone digits (medical acronyms exempt), zero em dashes, default button "Learn More",
          mechanism names from the champion/reference vocabulary only (none invented), no button
          color/shape/size references. Translation is faithful to the approved PT content — same hooks,
          same body, same CTA, just rendered in market-ready US English.
        - Judge enforces the ad-quality-gate OUTPUT subset on refined-ad-en.md
          (OG-02, OG-02b, OG-02c, OG-03, OG-04, OG-06, OG-09, OG-10, OG-11, OG-12, OG-13, OG-14;
          skip OG-01/OG-05/OG-07). Fix and re-check on any fail before finalizing.
        - Keep BOTH files (refined-ad-pt.md review draft + refined-ad-en.md final). Report both paths.

  # ════════════════════════════════════════════════════════════
  # OUTPUT SKELETONS
  # ════════════════════════════════════════════════════════════
  output_skeletons:

    debate_transcript: |
      # Conselho de Copywriters — {niche} — {YYYYMMDD-HHmm}
      > mode: {full-debate | solo-roster (1 clone)}
      > format: Team do Mal (todos atacam) vs Team do Bem (todos defendem) — 3 etapas

      ## Champion Ad Under Review
      > source: {input/{niche}/champion-ad.md | {ad_source} path}
      [full champion ad text, verbatim]

      ## Council Roster
      > Every clone fields a Mal seat (attack) AND a Bem seat (defense).
      | Clone | Display Name | Temperament (flavor only) |
      |-------|-------------|---------------------------|
      | council-{name} | {Display Name} | {temperament} |

      ## ETAPA 1 — Team do Mal (por que o anúncio falha)
      ### {Display Name} ({clone}) — modo vilão
      - **Ataque (foco no erro):** ...
      - **Trecho julgado ERRADO:**
        - [EN] "..."
        - [PT] "..."
        - Por que falha: ...
      - **Trecho julgado CERTO (concedido mesmo no ataque):**
        - [EN] "..."
        - [PT] "..."
        - Por que funciona: ...
      - **Como eu consertaria o erro:** ... (respeita red lines + regras de copy)
      - Score (this clone's lens): NN/100  [dimension breakdown]

      ## ETAPA 2 — Team do Bem (por que o anúncio funciona)
      ### {Display Name} ({clone}) — modo herói
      - **Defesa (foco no acerto):** ...
      - **Trecho julgado CERTO:**
        - [EN] "..."
        - [PT] "..."
        - Por que funciona: ...
      - **Trecho julgado ERRADO (reconhecido mesmo na defesa):**
        - [EN] "..."
        - [PT] "..."
        - Por que falha: ...
      - **Como eu consertaria o erro:** ... (respeita red lines + regras de copy)
      - Score (this clone's lens): NN/100  [dimension breakdown]

      ## ETAPA 3 — Réplica Cruzada (uma rodada)
      ### Team do Mal responds
      - {Bem argument} → {refute | concede}: ...
      ### Team do Bem responds
      - {Mal argument} → {refute | concede}: ...

      ## Argument Ledger (post-rebuttal)
      | Team | Argument | Evidence? | Status |
      |------|----------|-----------|--------|
      | Mal | ... | yes | standing |
      | Bem | ... | yes | refuted |

      ## Council Scorecard (aggregate)
      | Team | Avg /100 |
      |------|----------|
      | Mal | NN |
      | Bem | NN |

    verdict: |
      # Verdict — {niche} — {YYYYMMDD-HHmm}
      > Toda linha do anúncio citada aqui vem bilíngue: [EN] "..." seguida de [PT] "..." (LAW 3b).

      ## Winning Team: {Team do Mal | Team do Bem | Split}

      ## Rewrite Intensity: {Strong (Mal won) | Minimal polish (Bem won) | Mixed (Split)}

      ## Rationale (Judge synthesis)
      [why this team won — evidence density + rebuttal survival, not raw score]

      ## Critiques ACCEPTED into the rewrite
      1. [{Mal/clone}] {critique} → applied: {what changed}.

      ## Critiques REJECTED (with reason)
      1. [{Mal/clone}] {critique} → rejected: {red line | not concrete | refuted in rebuttal | Bem proved this block strong}.

      ## Strengths PRESERVED (from Team do Bem)
      1. [{Bem/clone}] {strength} → kept verbatim because: {survived rebuttal, concrete}.

      ## Techniques borrowed from the council (attribution)
      - {technique} ({clone}) → {how it was applied}.

    refined_ad_pt: |
      # Anúncio Refinado pelo Conselho (RASCUNHO PT — para revisão) — {niche} — {YYYYMMDD-HHmm}
      > Produzido direto pelo Council Judge. NÃO passa pelo pipeline de 7 camadas.
      > Time vencedor: {Mal | Bem | Split}. Intensidade da reescrita: {Forte | Polimento mínimo | Misto}.
      > Esta é a versão EM PORTUGUÊS para você revisar. Depois do seu OK, ela é traduzida para
      > refined-ad-en.md (inglês US, todas as regras de copy). NÃO é o arquivo final.

      **Gancho Principal (Refinado pelo Conselho):**
      [gancho principal em PT]

      **Gancho Alternativo A:**
      [alt A em PT]

      **Gancho Alternativo B:**
      [alt B em PT]

      **Gancho Alternativo C:**
      [alt C em PT]

      **Corpo:**
      [corpo em PT]

      **CTA:**
      [cta em PT]

      ---
      ### Scorecard
      | Dimensão | Nota | Observação |
      |----------|------|------------|
      | Gancho | X/10 | ... |
      | Credibilidade | X/10 | ... |
      | CTA | X/10 | ... |
      | Originalidade | X/10 | ... |

      ### O que o conselho mudou (antes/depois)
      - {uma linha por mudança aplicada, com atribuição ao clone; se o Bem venceu, diga o que foi mantido de propósito}

      > **Próximo passo:** responda com **OK** para eu traduzir este anúncio para o inglês (refined-ad-en.md),
      > ou aponte os ajustes que você quer que eu faça antes de traduzir.

    # refined-ad-en.md is produced ONLY after the user approves the PT draft (Phase 7).
    refined_ad_en: |
      # Refined Champion Ad (FINAL — English) — {niche} — {YYYYMMDD-HHmm}
      > Faithful English translation of the user-approved refined-ad-pt.md. Obeys all squad ad-copy rules.
      > Winning team: {Mal | Bem | Split}. Rewrite intensity: {Strong | Minimal polish | Mixed}.

      **Primary Hook (Council-Refined):**
      [primary hook]

      **Alternative Hook A:**
      [alt A]

      **Alternative Hook B:**
      [alt B]

      **Alternative Hook C:**
      [alt C]

      **Body:**
      [body]

      **CTA:**
      [cta]

      ---
      ### Scorecard
      | Dimension | Score | Note |
      |-----------|-------|------|
      | Hook | X/10 | ... |
      | Credibility | X/10 | ... |
      | CTA | X/10 | ... |
      | Originality | X/10 | ... |

      ### What the council changed (before/after)
      - {one-line per applied change, attributed; if Bem won, note what was deliberately kept}

      ### Compliance self-check (Judge must pass before delivery)
      - [ ] English-only (zero PT-BR in the ad)
      - [ ] Faithful to the approved PT draft (same hooks/body/CTA, just translated)
      - [ ] Format B labels present
      - [ ] Voiceover narration (hear/listen, never read)
      - [ ] Zero standalone digits (GLP-1 / A1C-style acronyms exempt)
      - [ ] Zero em dashes
      - [ ] Default Meta button "Learn More" (no invented labels)
      - [ ] No button color/shape/size/animation references
      - [ ] Mechanism names from champion/reference vocabulary only (none invented)
      - [ ] Length parity with champion (±20%)
```
