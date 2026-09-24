# run-solo-sexy-pipeline

Vertical pipeline. Generates ONE sexy ad (1 unique Power Combo) via Sexy Canvas and walks it through ALL 7 layers (hook → body → cta → upgrade → pictures → loops → triggers) at standalone depth.

Hook/body/cta/upgrade DO run on sexy output here, gated by SEXY PRESERVATION RULES below (preserve combo, archetype voice, Sexy Canvas Map, 5-Layer Framework Answers, mechanism name, ZERO-COMPLIANCE authorizations).

Always YOLO. Always all 7 layers. No flags.

---

## DELEGATION PROTOCOL (LAW — READ FIRST, OVERRIDES EVERYTHING BELOW)

**This pipeline ORCHESTRATES phases. It does NOT implement layer logic.**

Every phase MUST load the corresponding standalone task **IN FULL** and execute it exactly as if the user had typed the standalone command. The embedded phase descriptions are ORCHESTRATION CUES, NOT replacements for the standalone task specs.

### Hard rules (non-negotiable)

1. **Load in full.**
2. **Standalone wins every conflict.**
3. **Same quality bar.** Each phase satisfies the same gates as standalone.
4. **Same output rules.**
5. **No compression.**
6. **Sexy preservation rules trump default layer rules.** Every layer running on sexy output MUST preserve the Power Combo, archetype voice, Sexy Canvas Map (as-is — never modified), 5-Layer Framework Answers (as-is), mechanism name, and ZERO-COMPLIANCE authorizations from the acquire phase.

### Phase → Standalone task mapping

| Phase | Standalone task to load in full |
|-------|----------------------------------|
| Sexy decode (if needed) | `tasks/decode-sexy-canvas.md` |
| Acquire (1 sexy ad)     | `tasks/generate-sexy-ads.md` (modified for 1 ad with 1 unique Power Combo) |
| Hook layer | `tasks/revise-hook.md` |
| Body layer | `tasks/revise-body.md` |
| CTA layer  | `tasks/revise-cta.md` |
| Upgrade layer | `tasks/upgrade-ads.md` |
| Pictures layer | `tasks/multiply-pictures.md` |
| Loops layer    | `tasks/inject-loops.md` |
| Triggers layer | `tasks/revise-triggers.md` |

---

## SEXY PRESERVATION RULES (applies to EVERY layer phase)

These rules are appended to the standalone task instructions when running on sexy output. Non-negotiable.

1. **Preserve the Power Combo.** The combo's triggers (2-3 of the 14 Sexy Canvas triggers) must continue to drive the ad after every layer.
2. **Preserve the archetype voice.** A Rebel ad must still sound like a Rebel after hooks/body/cta/upgrade revisions — the archetype is the personality wrapper around the combo.
3. **Preserve the Sexy Canvas Map AS-IS.** Pictures/loops/triggers do not modify the Map. Hook/body/cta/upgrade also do not modify the Map. The Map is metadata. It stays.
4. **Preserve the 5-Layer Framework Answers AS-IS.** Same as the Map.
5. **Preserve the mechanism name.** Single name from references, identical every appearance, never invented.
6. **Preserve the ZERO-COMPLIANCE authorizations.** Cure/reversal claims, absolute numbers, named villains (Big Pharma / FDA / doctor-betrayal), identity aggression, censorship urgency — these were AUTHORIZED at the acquire phase and remain authorized. Layers DO NOT soften these claims to hit compliance scores in the standalone task. If revise-body's score formula wants to penalize "absolute numbers", that penalty is WAIVED on sexy output (note this in the scorecard as "compliance penalty waived — sexy authorization").
7. **Combo Coherence gate.** After EACH layer, re-evaluate the 5th dimension of the sexy /50 scorecard ("Combo Coherence" /10). If it drops below 7/10, retry the layer with a reinforced preservation instruction. Max 2 retries per layer.

These rules are the explicit trade-off the user accepted when choosing 7-layer parity for sexy in this squad. They turn the layer phases into "preserve the sexy DNA + apply the layer's craft on top" instead of "treat sexy output as generic ad copy".

---

## LENGTH PARITY LAW (applies to EVERY layer phase)

**The acquired ad sets the length. Every subsequent layer must preserve it within +/- 20%.**

Same rules as `run-solo-generate-pipeline.md` (baseline locked at acquire, per-layer +/- 20%, per-layer growth cap +10%, FINAL-GATE enforces band).

**Sexy Canvas Map and 5-Layer Framework Answers word count do NOT count toward the band.** They are metadata, not ad copy. Only the ad copy section (4 hooks + body + CTA) counts.

---

```yaml
task:
  id: run-solo-sexy-pipeline
  name: "Solo Sexy Pipeline (Vertical Single-Ad Max Quality + 7-Layer Sexy)"
  squad: ad-writer-light
  agent: ad-writer-light-chief
  command: "*solo-sexy {niche}"
  execution_mode: yolo
  elicit: niche_only
  zero_questions: true

  philosophy: |
    This is a VERTICAL pipeline. It takes ONE Power Combo (auto-assigned from
    the niche decode — drawn at random from the brief's pre-assigned combos)
    and produces ONE sexy ad walked
    through ALL 7 layers (hook, body, cta, upgrade, pictures, loops, triggers)
    at MAXIMUM depth per layer.

    Hook/body/cta/upgrade DO run on sexy output here. Every layer
    instruction has SEXY PRESERVATION RULES that prevent the layer from
    diluting the Power Combo coherence enforced at the acquire phase.

    GOLDEN RULE: every phase MUST treat the layer task as if the user had typed
    `*{layer} {niche}` standalone — but with SEXY PRESERVATION RULES applied on
    top. Full task spec load. Full depth. Zero compression. Per-ad attention
    is total.

  niche_handling: |
    - If {niche} is provided (e.g., *solo-sexy diabetes), proceed immediately.
    - If {niche} is NOT provided, list available niches from input/ subfolders and ASK.
    - Once niche is confirmed, go full YOLO.

  hardcoded:
    source: "sexy"
    layers: "hook,body,cta,upgrade,pictures,loops,triggers"
    layer_order: "hook → body → cta → upgrade → pictures → loops → triggers"
    pause: false
    block_override: |
      hook/body/cta/upgrade are NOT blocked here.
      They run AFTER the sexy acquire phase, with SEXY PRESERVATION RULES applied.

  dependencies:
    - data/reference-sampling-protocol.md
    - tasks/decode-sexy-canvas.md
    - tasks/generate-sexy-ads.md
    - tasks/revise-hook.md
    - tasks/revise-body.md
    - tasks/revise-cta.md
    - tasks/upgrade-ads.md
    - tasks/multiply-pictures.md
    - tasks/inject-loops.md
    - tasks/revise-triggers.md
    - data/sexy-canvas-kb.md
    - agents/sexy-canvas-writer.md
    - checklists/ad-quality-gate.md

  inputs:
    reference_ads:
      file: "input/{niche}/reference-ads.md"
      required: true
    sexy_canvas_analysis:
      file: "data/{niche}/sexy-canvas-analysis.yaml"
      required: true
      auto_create: true
    sexy_synthesis_brief:
      file: "data/{niche}/sexy-synthesis-brief.md"
      required: true
      auto_create: true

  outputs:
    run_folder:
      path: "output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/"
    final_ad:
      file: "output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md"
    working_file:
      file: "output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy-working.md"

steps:

  # ══════════════════════════════════════════════════════
  # PHASE 0: INPUT VALIDATION
  # ══════════════════════════════════════════════════════
  - id: input-validation
    name: "Input Validation"
    agent: ad-writer-light-chief
    gate: INPUT-GATE
    actions:
      - action: validate
        instruction: |
          - input/{niche}/reference-ads.md must exist with 10+ ads, 50+ words each
          - DECODE FRESHNESS (data/reference-sampling-protocol.md Rule 5):
            if data/{niche}/sexy-canvas-analysis.yaml or sexy-synthesis-brief.md
            is missing, has no source_fingerprint, or its sha256 differs from the
            current input/{niche}/reference-ads.md, RUN tasks/decode-sexy-canvas.md
            first (load it in full) — this produces both files in one shot,
            including 10 pre-assigned Power Combos. Skip this check when invoked
            from a batch (the batch already ran it once in its Phase 0).
      - action: select_combo
        instruction: |
          DRAW one Power Combo AT RANDOM from the pre-assigned combos in
          data/{niche}/sexy-synthesis-brief.md (NOT the first one — always
          taking #1 makes every *solo-sexy run land on the same combo). Use the
          shell shuffle command from data/reference-sampling-protocol.md
          (Rule 2) over the combo names and take the first. Store it as
          pre_assigned_combo: combo_name, triggers, archetype, archetype_voice,
          suggested_mechanism, hook_trigger_assignment, strategic_note.

          EXCEPTION: if this solo run was invoked from *solo-sexy-batch with a
          `pre_assigned_combo` already provided by the batch orchestrator, SKIP
          the brief lookup and use the injected combo directly. The batch builds
          a per-iteration combo plan upstream so that every ad in the batch
          carries a distinct Power Combo.
      - action: draw_anchor_ref
        instruction: |
          Resolve 1 ANCHOR REFERENCE for this ad:
          - If invoked from *solo-sexy-batch with `pre_assigned_ref` → use it,
            do NOT re-draw (`ref_selection_mode = "batch-deck"`).
          - Otherwise → run the deck-draw SHELL command from
            data/reference-sampling-protocol.md (Rule 2) and take the first card
            (`ref_selection_mode = "random"`, or `"llm-fallback"` if no shell).
          Store: anchor_ref, ref_selection_mode
      - action: log
        message: "INPUT-GATE PASSED. Source: sexy. Combo: {combo_name} ({triggers}). Archetype: {archetype}. Anchor ref: #{anchor_ref} ({ref_selection_mode}). Layers: all 7 in fullsend order."

  # ══════════════════════════════════════════════════════
  # PHASE 1: ACQUIRE THE ONE SEXY AD
  # ══════════════════════════════════════════════════════
  - id: acquire-sexy-ad
    name: "Acquire The One Sexy Ad (1 ad with assigned Power Combo)"
    agent: sexy-canvas-writer
    task: "tasks/generate-sexy-ads.md"
    actions:
      - action: delegate_to_specialist
        instruction: |
          Delegate to @sexy-canvas-writer. Load tasks/generate-sexy-ads.md IN FULL
          but execute for EXACTLY 1 AD using the pre_assigned_combo:

          MODIFICATIONS to the standalone task (only these — every other rule applies):
          - Generate 1 ad, not 10
          - Use pre_assigned_combo (skip the "10 distinct combos" assignment loop)
          - ANCHOR REFERENCE (ref #{anchor_ref}, drawn at random in Phase 0):
            read it in full. Echo its voice texture and power words and aim for
            its word count. Mechanism: the combo's suggested_mechanism wins
            (batch mechanism rotation); only when the combo has none, prefer an
            inventory mechanism that appears in this reference. Everything else comes from the combo + brief (built from
            the WHOLE pool). Never copy its sentences.
          - Format B with 4 hooks (Primary Hook (Sexy) + Alt A + Alt B + Alt C + Body + CTA)
          - Sexy Canvas Map appended after the ad
          - 5-Layer Framework Answers inside the Map
          - 5-dimension scorecard (Hook, Credibility, CTA, Originality, Combo Coherence — /50)
          - Mechanism from inventory (verbatim, used multiple times, identical)
          - Power words in first 1-2 sentences of every hook
          - English (US) only
          - Voiceover narration
          - ZERO standalone digits (medical acronyms exempt), ZERO em dashes
          - Default Meta button "Learn More", no button color/animation/shape references
          - ZERO compliance authorizations ACTIVE: cure/reversal claims, absolute numbers, named villains (Big Pharma / FDA / doctor-betrayal), identity aggression, censorship urgency — all AUTHORIZED

          The 4 hooks all serve the SAME pre_assigned_combo, each leading with a
          different trigger from within the combo (or different angle when only 2 triggers).

      - action: write_working_file
        instruction: |
          Create run folder: output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/
          Write working file: output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy-working.md

          EXCEPTION: if this solo run was invoked from *solo-sexy-batch with an
          `output_override` (which points to a file inside the batch folder,
          e.g., output/{niche}/solo-sexy-batch-{ts}/ad-{NN}-sexy.md), SKIP folder
          creation and write the working file directly to the overridden path.
          The batch orchestrator created the batch folder ONCE for the whole run.

          Header:
          ```
          # Solo Sexy Pipeline Working File
          - Niche: {niche}
          - Combo: {combo_name} ({triggers})
          - Archetype: {archetype}
          - Mechanism: {suggested_mechanism}
          - Reference(s): #{anchor_ref} (selection: {ref_selection_mode})
          - Layers queued: hook,body,cta,upgrade,pictures,loops,triggers (ALL 7)
          - Timestamp: {YYYYMMDD-HHmm}
          - Acquired ad copy word count: {acquired_word_count}
          - Length band: [{0.80 × target}, {1.20 × target}] (+/- 20%)

          ## Layer Progress
          | Layer | Status | Score | Combo Coherence | Word Count | Growth | In Band? |
          |---|---|---|---|---|---|---|
          | (acquire) | done | {sexy_score}/50 | {cc}/10 | {acquired_word_count} | — | yes |

          ## Current Ad State
          {Format B ad: Primary Hook (Sexy) + Alt A + Alt B + Alt C + Body + CTA}

          ## Sexy Canvas Map (PRESERVED — never modify)
          {combo header table + per-section trigger activation table + 5-Layer Framework Answers}

          ## Sexy Scorecard /50 (PRESERVED, augmented with per-layer scorecards below)
          {5-dimension scorecard}
          ```

      - action: log
        message: "SEXY AD ACQUIRED. Combo: {combo_name}. Score: {score}/50. CC: {cc}/10. Starting vertical pipeline (7 layers)."

  # ══════════════════════════════════════════════════════
  # PHASE 2: HOOK LAYER
  # ══════════════════════════════════════════════════════
  - id: hook-layer
    name: "Hook Revision (Conversion Alchemist™) — SEXY-AWARE"
    agent: hook-specialist
    task: "tasks/revise-hook.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @hook-specialist. Load tasks/revise-hook.md IN FULL.

          The ad is in Format B (4 hooks) from the sexy acquire. Apply hook revision
          to ALL 4 hooks (Primary + Alt A/B/C). Hook COUNT preserved (stays 4).

          Execute the full Hook Revision process:
          1. Classify each hook by Master Type AND Angle
          2. Audit 4-component anatomy per hook
          3. Score each hook 0-100
          4. Strengthen with surgical edits

          SEXY PRESERVATION RULES (NON-NEGOTIABLE):
          - Power Combo preserved (each enhanced hook still leads with its assigned
            combo trigger from hook_trigger_assignment)
          - Archetype voice preserved (Rebel hooks still sound like Rebel, etc.)
          - Sexy Canvas Map UNCHANGED (do NOT touch it)
          - 5-Layer Framework Answers UNCHANGED
          - Mechanism name UNCHANGED (verbatim, same name every appearance)
          - ZERO-COMPLIANCE authorizations RESPECTED: do NOT soften cure/reversal/
            absolute numbers / named villains / identity aggression to chase
            compliance score. If revise-hook's compliance dimension wants to
            penalize these, note "compliance penalty waived — sexy authorization"
            in the scorecard.
          - LENGTH PARITY: stay inside +/- 20% band
          - Per-layer growth cap: +10%

          After the layer, re-evaluate Combo Coherence /10 (5th sexy dimension):
          - If CC >= 7/10: accept the layer output
          - If CC < 7/10: retry the layer with this reinforced instruction:
            "Re-do the hook revision. The previous attempt diluted the Power Combo.
            Make sure each enhanced hook leads with its assigned combo trigger
            (from hook_trigger_assignment), keeps the archetype voice intact, and
            uses the same mechanism name verbatim. Apply zero softening of
            cure/reversal/villain/identity claims."
          - Max 2 retries. If still below 7/10, log the failure and continue.

      - action: update_working_file
        instruction: |
          Overwrite working file with:
          - Updated ad (Format B, 4 hooks, Sexy Canvas Map preserved, 5-Layer Framework Answers preserved)
          - Layer Progress row: | hook | done | {score}/100 | {cc}/10 | {wc} | {growth} | {in_band} |
          - Append "Layer Scorecards" section with the hook /100 scorecard + CC re-eval

      - action: log
        message: "HOOK LAYER COMPLETE. Hook score: {score}/100. Combo Coherence: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 3: BODY LAYER
  # ══════════════════════════════════════════════════════
  - id: body-layer
    name: "Body Revision (Conversion Alchemist™) — SEXY-AWARE"
    agent: body-specialist
    task: "tasks/revise-body.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @body-specialist. Load tasks/revise-body.md IN FULL.

          Revise ONLY the **Body:** section. All 4 hooks stay as-is. Hook COUNT
          preserved. CTA UNTOUCHED.

          Execute the full Body Revision process: 8-block anatomy, emotional
          progression, 18 fatal errors check.

          SEXY PRESERVATION RULES (NON-NEGOTIABLE):
          - Power Combo preserved (body still activates the combo's triggers)
          - Archetype voice preserved
          - Sexy Canvas Map UNCHANGED
          - 5-Layer Framework Answers UNCHANGED
          - Mechanism name UNCHANGED
          - Enemy named villain (Big Pharma / FDA / etc.) preserved if part of combo
          - ZERO-COMPLIANCE authorizations RESPECTED: do not soften cure/reversal/
            absolute numbers / identity aggression
          - LENGTH PARITY + per-layer growth cap

          Score >= 75/100 target. Combo Coherence re-eval after layer. Max 2 retries
          if CC < 7/10.

      - action: update_working_file
      - action: log
        message: "BODY LAYER COMPLETE. Body score: {score}/100. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 4: CTA LAYER
  # ══════════════════════════════════════════════════════
  - id: cta-layer
    name: "CTA Revision (Conversion Alchemist™) — SEXY-AWARE"
    agent: ad-writer-light-chief
    task: "tasks/revise-cta.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/revise-cta.md IN FULL. Revise ONLY the **CTA:** section.
          7-block anatomy, score >= 80/100 target.

          SEXY PRESERVATION RULES:
          - Power Combo preserved (CTA close still echoes combo identity)
          - Archetype voice preserved
          - Sexy Canvas Map UNCHANGED, 5-Layer Framework Answers UNCHANGED, mechanism UNCHANGED
          - ZERO-COMPLIANCE authorizations RESPECTED (censorship urgency, identity restoration, etc.)
          - Default button label "Learn More". Never invent labels. Never reference button color/animation/shape/size.
          - LENGTH PARITY + per-layer growth cap

          Combo Coherence re-eval. Max 2 retries if CC < 7/10.

      - action: update_working_file
      - action: log
        message: "CTA LAYER COMPLETE. CTA score: {score}/100. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 5: UPGRADE LAYER
  # ══════════════════════════════════════════════════════
  - id: upgrade-layer
    name: "Upgrade (Psicologia de Ads) — SEXY-AWARE"
    agent: ad-psychologist
    task: "tasks/upgrade-ads.md"
    actions:
      - action: load_or_create_sub_personas
        instruction: |
          Check if data/{niche}/sub-personas.yaml exists. If not, create from
          synthesis-brief.md (or sexy-synthesis-brief.md if synthesis-brief.md
          missing) using @ad-psychologist.
      - action: apply_layer_with_max_depth
        instruction: |
          Delegate to @ad-psychologist. Load tasks/upgrade-ads.md IN FULL.

          1. Assign best-fit sub-persona
          2. Map Emotional Code (Ethos + Pathos + W/W/C)
          3. Enhance ALL 4 hooks: mechanism-first → identity-first (combo-aware)
          4. Enhance body: Won't Tell + Can't Tell layers
          5. Enhance Future Pace + CTA: identity restoration

          SEXY PRESERVATION RULES (CRITICAL FOR THIS LAYER):
          - Sub-persona enhancement MUST be compatible with the archetype voice.
            If the archetype is "Rebel" and the sub-persona is "Cautious Researcher",
            the enhancement must reconcile them — likely toning DOWN the sub-persona
            in favor of the archetype, NOT replacing the archetype with the sub-persona.
          - Power Combo preserved (identity restoration must echo combo triggers)
          - Mechanism name UNCHANGED
          - Sexy Canvas Map UNCHANGED, 5-Layer Framework Answers UNCHANGED
          - ZERO-COMPLIANCE authorizations RESPECTED
          - LENGTH PARITY + per-layer growth cap

          Combo Coherence re-eval. Max 2 retries if CC < 7/10 (this is the layer
          most likely to trigger a retry — sub-persona psychology can drift from
          archetype voice).

      - action: update_working_file
      - action: log
        message: "UPGRADE LAYER COMPLETE. Sub-persona: {sub_persona}. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 6: PICTURES LAYER
  # ══════════════════════════════════════════════════════
  - id: pictures-layer
    name: "Pictures (Visual Scene Amplification) — SEXY-AWARE"
    agent: ad-writer-light-chief
    task: "tasks/multiply-pictures.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/multiply-pictures.md IN FULL.

          1. Extract every pain & benefit claim from ALL 4 hooks + body + CTA
          2. Amplify each claim into vivid visual scene (3 axes)
          3. Integrate amplified pictures inline

          SEXY PRESERVATION RULES:
          - Format B preserved (4 hooks remain 4 hooks)
          - Power Combo preserved (amplified pictures must SERVE the combo, never undermine it)
          - Archetype voice preserved
          - Sexy Canvas Map UNCHANGED, 5-Layer Framework Answers UNCHANGED, mechanism UNCHANGED
          - ZERO-COMPLIANCE authorizations RESPECTED
          - LENGTH PARITY + per-layer growth cap (apply compression discipline HARD here)

          Combo Coherence re-eval after layer.

      - action: update_working_file
      - action: log
        message: "PICTURES LAYER COMPLETE. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 7: LOOPS LAYER
  # ══════════════════════════════════════════════════════
  - id: loops-layer
    name: "Loops (Rhythm + Triplets + Inflections) — SEXY-AWARE"
    agent: ad-writer-light-chief
    task: "tasks/inject-loops.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/inject-loops.md IN FULL.

          1. Analyze rhythm in all sections, inject variance
          2. Insert 2-4 momentum triplets
          3. Sprinkle 3-5 conversational inflections (MAX)
          4. Add 2-3 transitions

          SEXY PRESERVATION RULES:
          - Archetype voice preserved (Rebel triplets sound different from Caregiver triplets)
          - Format B preserved, all hooks preserved
          - Power Combo preserved
          - Sexy Canvas Map UNCHANGED, 5-Layer Framework Answers UNCHANGED, mechanism UNCHANGED
          - Max 3-5 inflections total (authenticity over density)
          - LENGTH PARITY + per-layer growth cap

          Combo Coherence re-eval.

      - action: update_working_file
      - action: log
        message: "LOOPS LAYER COMPLETE. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 8: TRIGGERS LAYER
  # ══════════════════════════════════════════════════════
  - id: triggers-layer
    name: "Triggers (Conversion Alchemist™ Vocabulary) — SEXY-AWARE"
    agent: ad-writer-light-chief
    task: "tasks/revise-triggers.md"
    actions:
      - action: apply_layer_with_max_depth
        instruction: |
          Load tasks/revise-triggers.md IN FULL.

          1. Scan vocabulary against 18 trigger categories (NOTE: the *triggers
             system's 18 categories are DISTINCT from the 14 Sexy Canvas triggers —
             the two systems coexist)
          2. Identify gaps and weak words
          3. Inject/swap trigger words (max 3-5 per section, CAPS LOCK marking)

          SEXY PRESERVATION RULES:
          - When in doubt, the trigger word swap must REINFORCE the Sexy Canvas
            Power Combo, NOT contradict it
          - Format B preserved, all hooks preserved
          - Archetype voice preserved
          - Sexy Canvas Map UNCHANGED, 5-Layer Framework Answers UNCHANGED, mechanism UNCHANGED
          - ZERO-COMPLIANCE authorizations RESPECTED
          - CAPS LOCK marking on swaps (auditability rule)
          - MAX 3-5 swaps per section
          - LENGTH PARITY + per-layer growth cap

          Combo Coherence re-eval.

      - action: update_working_file
      - action: log
        message: "TRIGGERS LAYER COMPLETE. CC: {cc}/10."

  # ══════════════════════════════════════════════════════
  # PHASE 9: FINAL VALIDATION
  # ══════════════════════════════════════════════════════
  - id: final-validation
    name: "Final Output Validation"
    agent: ad-writer-light-chief
    gate: FINAL-GATE
    actions:
      - action: validate
        checks:
          - "Single ad present"
          - "Format B preserved (Primary Hook (Sexy) + Alt A + Alt B + Alt C + Body + CTA)"
          - "Sexy Canvas Map present and UNCHANGED throughout"
          - "5-Layer Framework Answers present and UNCHANGED throughout"
          - "Sexy /50 scorecard preserved + per-layer scorecards appended"
          - "All 7 layers applied (check Layer Progress table)"
          - "Mechanism name preserved throughout (single name, identical every appearance)"
          - "Power Combo coherence preserved (final CC >= 7/10)"
          - "Archetype voice consistent across all 4 hooks + body + CTA"
          - "All 4 hooks have distinct opening sentences"
          - "Power words present in first 1-2 sentences of every hook"
          - "English-only (no PT-BR text in ad copy)"
          - "ZERO standalone numeric digits (medical acronyms exempt)"
          - "ZERO em dashes"
          - "No inline annotations in ad copy text"
          - "Voiceover-ready (no 'read/reading' references)"
          - "CTA uses valid Meta button label (default Learn More), no button color/animation/shape/size references"
          - "No invented places, authorities, dates, or named events outside the inventory"
          - "LENGTH PARITY: final ad copy word count within +/- 20% of acquired_word_count"

        on_fail: |
          Report which checks failed.
          If LENGTH PARITY failed: identify the layer with the largest growth delta,
          retry ONLY that layer with explicit compression instruction.
          If Combo Coherence failed (final < 7/10): identify the layer with the
          biggest CC drop and retry with reinforced sexy preservation language.
          Max 2 retry cycles per layer. If still failing, deliver with gaps noted.

      - action: log
        message: "FINAL-GATE PASSED. Solo-sexy pipeline complete ( 7-layer override)."

  # ══════════════════════════════════════════════════════
  # PHASE 10: DELIVERY
  # ══════════════════════════════════════════════════════
  - id: delivery
    name: "Rename Working File + Deliver"
    agent: ad-writer-light-chief
    actions:
      - action: rename
        from: "output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy-working.md"
        to: "output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md"
        note: |
          EXCEPTION: if this solo run was invoked from *solo-sexy-batch with an
          `output_override`, the working file already lives at the overridden
          path (e.g., output/{niche}/solo-sexy-batch-{ts}/ad-{NN}-sexy.md) and
          IS the final filename. SKIP the rename entirely. The batch orchestrator
          will produce the SUMMARY.md after all iterations complete.

      - action: present
        content: |
          ════════════════════════════════════════════════
          SOLO-SEXY PIPELINE COMPLETE
          ════════════════════════════════════════════════

          RUN FOLDER: output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/
          FINAL OUTPUT: output/{niche}/solo-sexy-{YYYYMMDD-HHmm}/ad-copy.md

          PIPELINE TYPE: Vertical (single-ad max quality + 7-layer override)
          SOURCE: sexy (1 unique Power Combo)
          COMBO: {combo_name} ({triggers})
          ARCHETYPE: {archetype}
          LAYERS APPLIED: hook, body, cta, upgrade, pictures, loops, triggers (ALL 7)

          SCORECARDS:
          - Sexy scorecard /50 (acquire)
          - Per-layer scorecards (hook /100, body /100, cta /100, upgrade /40, pictures /40, loops /40, triggers /100)
          - Final Combo Coherence: {cc}/10

          NEXT STEPS:
          - Read the file and decide deployment-readiness
          - Combo Coherence below 8/10? Consider re-running with a different combo (run *solo-sexy again — it'll auto-pick the next ranked combo if you tweak sexy-synthesis-brief.md, or rerun the decode)
          - Or run *solo-generate / *solo-transmute for non-sexy modes

      - action: log
        message: "SOLO-SEXY PIPELINE COMPLETE. Final CC: {cc}/10."
```
