# Reference Sampling Protocol

Single source of truth for HOW the squad picks reference ads and WHEN it re-decodes them. Every pipeline (`*solo-generate`, `*solo-transmute`, `*solo-sexy` and their `-batch` variants) and both decode tasks MUST follow this protocol. It overrides any older wording in those tasks that implies sequential order (1, 2, 3...), "first ranked", or "decode only if missing".

## Why this protocol exists

The reference pool in `input/{niche}/reference-ads.md` is a growing repertoire. A user who pastes 10 ads and later appends 10 more has a pool of 20, and every run must be able to draw from all 20. Two failure modes are forbidden:

1. **Positional bias.** Walking the pool in file order (ref #1, #2, #3...) means a batch of 10 over a pool of 20 only ever touches refs 1-10. Asking the LLM to "pick a random number" has the same effect in practice: LLMs favor low and familiar numbers.
2. **Stale decode.** Decode artifacts built from the first 10 ads keep being reused after more ads are added, so the new ads never influence generation.

---

## Rule 1 — Count the whole pool

- `ref_count` = number of `## Ad NN` headers in `input/{niche}/reference-ads.md`. No cap at 10. Every ad in the file is eligible.
- A ref is addressed by its POSITION in the file (1..ref_count), not by the number written in its header (headers may skip or repeat numbers after manual edits).

## Rule 2 — Draw with a real RNG (shell), never "mentally"

All random draws are produced by a shell command, and the LLM uses the printed output verbatim. Run from the squad root (the folder that contains `input/`).

**Draw a deck (shuffled permutation of the whole pool):**

```bash
python -c "import re,random,sys; t=open(sys.argv[1],encoding='utf-8').read(); n=len(re.findall(r'(?m)^## Ad\b',t)); d=list(range(1,n+1)); random.shuffle(d); print('ref_count=%d' % n); print('deck=' + ','.join(map(str,d)))" input/{niche}/reference-ads.md
```

Fallbacks, in order, if `python` is unavailable:

```bash
node -e "const t=require('fs').readFileSync(process.argv[1],'utf8');const n=(t.match(/^## Ad\b/gm)||[]).length;const d=[...Array(n)].map((_,i)=>i+1);for(let i=n-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[d[i],d[j]]=[d[j],d[i]]}console.log('ref_count='+n);console.log('deck='+d.join(','))" input/{niche}/reference-ads.md
```

```bash
n=$(grep -c '^## Ad' input/{niche}/reference-ads.md); echo "ref_count=$n"; echo "deck=$(shuf -i 1-$n | paste -sd,)"
```

**Shuffle any other list** (brain bank, combos inside a tier), passing the items as args:

```bash
python -c "import random,sys; a=sys.argv[1:]; random.shuffle(a); print(','.join(a))" Halbert Schwartz Bencivenga ...
```

If NO shell is available at all, the LLM may pick by itself, but it MUST log `selection_mode = llm-fallback` so the user knows the draw was not truly random.

## Rule 3 — Deck without replacement

- **Single run** (`*solo-generate`, `*solo-transmute`, `*solo-sexy`): draw one deck and take the first card(s) it needs.
- **Batch run**: draw ONE deck at Phase 0 and deal cards to iterations in order. A ref is never repeated until every ref in the pool has been used.
- **count > ref_count**: when the deck runs out, draw a NEW deck and keep dealing. If the new deck's first card equals the last card dealt, swap it with the new deck's second card (no back-to-back repeat).
- **Multi-card iterations** (generate uses 3 refs per iteration): deal consecutive cards from the same deck; the 3 refs of one iteration must be distinct (if a deck boundary would repeat a ref inside the same iteration, skip to the next card of the new deck).
- An explicit user override (e.g. `*solo-transmute {niche} 7`) always wins over the draw; log `selection_mode = manual`.

## Rule 4 — Log the draw

- Phase 0 log line: `REFERENCE DRAW: ref_count={ref_count} | deck={deck} | mode={shell|llm-fallback|manual}`.
- Each ad's working-file header: `- Reference(s): #{...} (selection: {mode})`.
- Batch `SUMMARY.md`: a `Ref(s)` column per iteration + a `Reference coverage: {distinct_refs_used}/{ref_count}` line.

## Rule 5 — Decode freshness fingerprint (auto re-decode)

Every decode artifact (`data/{niche}/pattern-analysis.yaml`, `data/{niche}/sexy-canvas-analysis.yaml`, and the matching `synthesis-brief.md` / `sexy-synthesis-brief.md` headers) stores:

```yaml
source_fingerprint:
  ref_count: 20
  sha256: "<sha256 of input/{niche}/reference-ads.md>"
  decoded_at: "YYYYMMDD-HHmm"
```

Compute the current fingerprint with:

```bash
sha256sum input/{niche}/reference-ads.md
```

(fallback: `python -c "import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],'rb').read()).hexdigest())" input/{niche}/reference-ads.md`)

**Freshness check (runs in Phase 0 of EVERY pipeline, single or batch, BEFORE using any decode artifact):**

| Situation | Action |
|---|---|
| Artifact missing | Run the decode task |
| Artifact has no `source_fingerprint` (legacy) | Run the decode task |
| Stored `sha256` ≠ current `sha256` (refs added, edited or removed) | Run the decode task |
| Stored `sha256` = current `sha256` | Reuse the artifact |

Log: `DECODE FRESHNESS: {fresh|stale → re-decoded|missing → decoded} (refs: {stored_ref_count} → {ref_count})`.

In batch mode this check runs ONCE in Phase 0 (never per iteration).

## Rule 6 — No positional bias inside the decode

- The decode tasks process ALL `ref_count` ads (never only the first 10).
- The per-ad analysis order is a shuffled deck (Rule 2), so file order carries no weight.
- In the synthesis, every ref counts equally. Frequency across the pool is the only ranking signal. An ad's position in the file never makes its pattern "more representative".
- Mechanism inventory, power words and hook patterns are harvested from the WHOLE pool.
