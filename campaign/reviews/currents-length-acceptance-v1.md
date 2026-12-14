# Acceptance Review: currents (`GE-L4.2`) — v1

## Reviewer & Provenance

- **Role / Stage:** independent reviewer, `acceptance`
- **Package:** `currents`
- **Agent / Model / Effort:** `antigravity` / Gemini 4 Neon (Medium) / `default`
- **Task ID:** `task_7084d7b90a36`
- **Dispatch ID:** `ctx_3405a8519713`
- **Orca Session ID:** `orca_session_id:41c63eac-491b-45ae-b20e-cf28ff99e060`
- **Terminal Handle:** `structworker_c877494a-4c8c-407a-8615-41908b50eef8`
- **Assigning Lead:** Lead 4 (Codex GPT-6.2 Sol, high), Run `run:run_e20c634ce13c`, source Task `task_fe941e125b86`, source Dispatch `ctx_58bf1285d338` in paper Run `run:run_cef001381d97`
- **Independent Report Copy Address:** intake `dispatch:ctx_6b3063b291d6` (fallback `run:run_cef001381d97`)
- **Independence:** authored nothing in the `currents` package; fresh review session.
- **Review Date:** `2026-12-14`

## Summary of Verdicts

| Node | Declaration | Status | Verdict | Conditional On |
| --- | --- | --- | --- | --- |
| `GE-L4.2` | `GrassmannianYangyang.currentLengthBound` | `formalized` | **PASS** (conditional) | `GE-X-liouville`, `GE-X-morseTracking` |

`GE-L4.2` is accepted **conditional on exactly** the two registered external stubs `GE-X-liouville` and `GE-X-morseTracking` (proved modulo cited results frozen as `by sorry`; not complete, never audited while any external stub remains).

## Candidate Commit & File Receipts

Immutable candidate commit:
`06bdf1e3f6fdd26d6ac3041aa41345262c6efc74`

Committed file hashes computed by `campaign_ops.py receipt-hashes --commit 06bdf1e3f6fdd26d6ac3041aa41345262c6efc74 blueprint/nodes/GE-L4.2.md blueprint/nodes/GE-S4-count.md blueprint/nodes/GE-X-liouville.md blueprint/nodes/GE-X-morseTracking.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLengthBound.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CurrentLengthBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean campaign/reviews/currents-length-integration.json campaign/reviews/currents-length-link.md campaign/reviews/currents-continuity-length-orbit-statement-v1.md campaign/reviews/currents-tracking-and-comparison-expansion.md paper/sections/04-currents.tex overleaf/sections/04-currents.tex`:

```
commit 06bdf1e3f6fdd26d6ac3041aa41345262c6efc74
sha256 03cc388aef60ea3857f67dc8c88be529dff5de3b5b2f1b9c7fc57114d97f15a5  blueprint/nodes/GE-L4.2.md
sha256 f3a4b22cd99cc6f11f820f20350505ea831783bbc92d60d555f4026094728329  blueprint/nodes/GE-S4-count.md
sha256 a34c60e4bb364309aac89c1a11451fe8160e1e761e83c8564a2bb3d705819fae  blueprint/nodes/GE-X-liouville.md
sha256 4838da1c151ca9534d33168e16b67d3115c20e648193ac0c087fcab5d4c1ac55  blueprint/nodes/GE-X-morseTracking.md
sha256 8ad025211a4a24d0613aaf9fdb582a0fc1e0895effd8105e369577aa8036527e  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CurrentLengthBound.lean
sha256 dba149a8e0268d133f78b11434928c1db94a10152660e3df782781051b814b31  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CurrentLengthBound.lean
sha256 b3eb4de6b249dee068ca3f3c98de00b37a6cb5377d118be54f05b609e89cfd0c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MixedIntersectionBound.lean
sha256 0f1ae84c894d50892733947dafc2dbc5b1445b54cc06ed0e07e8495374bde565  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean
sha256 97a9708cc9a4a351589cfc5f7852f79cc99eb27e4fc1871a415dfb6e348bd1b4  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalMorseTracking.lean
sha256 68c63ac28f5582ed04ed88400342f386b9172979c2bf2656e9ca28de09e2d19f  campaign/reviews/currents-length-integration.json
sha256 e646ce43cfd25a9d5e589ac44a0535abb1ab7b22feb229eea505015fbe7fe468  campaign/reviews/currents-length-link.md
sha256 2ab6083c205ff3ed3b3b55639a716275ecfccf2ae9f81aa2d39ae66e35110992  campaign/reviews/currents-continuity-length-orbit-statement-v1.md
sha256 28c88c371c1f2f6dc0680e0234871c0422f6256af366c2a6ef2ab6c6b1b7789c  campaign/reviews/currents-tracking-and-comparison-expansion.md
sha256 d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
sha256 c8241b349580556f01a586e8c637644201b9b8906ad9deb8af997efd96f7db05  overleaf/sections/04-currents.tex
```

Working-tree diff against candidate HEAD was empty for `blueprint/nodes/GE-L4.2.md`, both Lean modules, the integration manifest, and the linkage report prior to appending the verdict line.

## Mechanical Checks Run

- `check_blueprint.py --root ../blueprint --no-build --check-names ../campaign/reviews/currents-length-link.md ../campaign/reviews/currents-continuity-length-orbit-statement-v1.md ../campaign/reviews/currents-tracking-and-comparison-expansion.md` (run from `formalization_Yangyang/`): exit `0`,
  `OK check-names: 3 file(s), 41 distinct name(s), 41 found in sources, 0 by Lean probe, 0 unresolved`.
- `campaign_ops.py check-receipt campaign/reviews/currents-length-link.md`: exit `0`, `check-receipt: 0 hash claims, 0 mismatches, 0 unchecked`.
- `lake env python3 .../check_blueprint.py --root ../blueprint --lean GE-L4.2 --no-build` (from `formalization_Yangyang/`): exit `0`,
  `OK   GE-L4.2: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as 'by sorry'; not complete)`
  with `WARN GE-L4.2: reviewer confirms intended Lean meaning of divByZero, Real.sqrt (see --review GE-L4.2)`.
- Axiom footprint check via one `lake env lean --stdin` process importing `GrassmannianYangyang.Frozen.Paper.CurrentLengthBound` and printing `#print axioms GrassmannianYangyang.currentLengthBound` (logged to `formalization_Yangyang/.lake/logs/acceptance-currents-length-axioms.log`): exit `0`,
  `'GrassmannianYangyang.currentLengthBound' depends on axioms: [propext, sorryAx, Classical.choice, Quot.sound]`.

## Finding-by-Finding Review

### 1. Statement Fidelity to Source (`GE-L4.2` — PASS)

- **Source:** Lemma 4.2 (`lem:length-bound`), `paper/sections/04-currents.tex:207-216` (proof `218-241`) and `overleaf/sections/04-currents.tex:55-64`.
- **Surface, metrics, and common auxiliary disk:** `GrassmannianYangyang.currentLengthBound` assumes a closed, connected, smooth real 2-manifold (`CompactSpace`, `T2Space`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace`, `ConnectedSpace`, `finrank ℝ B = 2`) with basepoint `o : M`, metrics `g h k : SmoothMetric B M` with `NoConjugatePoints g` and `NoConjugatePoints h`, and a single Poincaré disk model (`e`, `p`, `hp`, projection compatibility, Poincaré distance formula on `k.universalCover o`) together with compatible `deck`, `boundary`, and `action` homomorphisms and a single Borel fundamental domain `D` for `(currentIntersection action).1`. Both `C` (`liouvilleCurrent g p hp C.val`) and `K` (`liouvilleCurrent h p hp K.val`) live in `(geodesicCurrents action).1` on that same disk and action.
- **Ordered mixed count & length inequality (`eq:length-bound`):** `currentLength h p hp action D C K hK` unfolds via `CurrentLength.lean:33` to `(Real.pi / 2) * ((currentIntersection action).2 D C K).toReal`, matching $\ell_h(C_g) = \frac{\pi}{2} i(C_g, C_h)$ with `C` first and `K` second. The RHS integrates `Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)` ($|v|_h$) against `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure` ($dL_g$, total mass $A_g$).
- **Conformal inequality (`eq:conformal-bound`):** For smooth `f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯` with `h = g.conformal f`, `GrassmannianEquidistribution.SmoothMetric.conformal` (`Conformal.lean:30-37`) rescales the inner product by `Real.exp (2 * f x)` (so $h = e^{2f} g$ and `hh` supplies `NoConjugatePoints (e^{2f} g)`), and the conclusion bounds `currentLength h p hp action D C K hK` by `∫ x, Real.exp (f x) ∂(area g : Measure M)` ($\int_M e^f \, dA_g$).
- **Partial-operation confirmation (division by zero, `Real.sqrt`):** On `Metric.ball (0 : ℂ) 1`, `1 - ‖z‖ ^ 2 > 0` and `1 - ‖w‖ ^ 2 > 0`, so the Poincaré distance denominator and radicand are strictly positive. By positive-definiteness of `h`, `h.inner z.val.proj z.val.snd z.val.snd ≥ 0`. In `2 / Real.pi` and `Real.pi / 2`, `Real.pi > 0`. No unintended junk values occur.
- **Unused-binder warning on `hC`:** The isolated link preview (`formalization_Yangyang/.lake/logs/lead4-length-link-preview.log`) reports an unused-binder warning for `hC` on the frozen theorem type because `hC` is not referenced in the return type (`currentLength` takes `hK`, not `hC`). `hC` is an essential hypothesis of Lemma 4.2 ($C = C_g$) and is directly consumed by `Provider.currentLengthBound` when invoking `mixedIntersectionBound`.

### 2. Proof Route & Provider Implementation (PASS)

Inspected `GrassmannianYangyang.Provider.currentLengthBound` and its private helper `conformalSpeedIntegral` (`Provider/Paper/CurrentLengthBound.lean:27-140`):

- **Finite extended-nonnegative bound before real conversion:** Defines `speed z := Real.sqrt (h.inner z.val.proj z.val.snd z.val.snd)` and `I := ∫ z, speed z ∂(unnormalizedLiouville g : Measure (UnitSphere g))`, proves `hI : 0 ≤ I`, and applies accepted `GE-S4-count` (`GrassmannianYangyang.mixedIntersectionBound`) with the exact same disk, actions, domain `D`, and ordered pair `(C, K)` to obtain
  `(currentIntersection action).2 D C K ≤ ENNReal.ofReal ((2 / Real.pi) * I)`.
  Because the RHS is `ENNReal.ofReal _` (hence `< ⊤`), this establishes finiteness of the extended intersection mass prior to `.toReal` conversion via `ENNReal.toReal_le_of_le_ofReal (mul_nonneg (by positivity) hI) hcount`. Multiplying by `Real.pi / 2 ≥ 0` and simplifying `(Real.pi / 2) * ((2 / Real.pi) * I) = I` yields `hbound : currentLength h p hp action D C K hK ≤ I`.
- **Conformal speed calculation against projected unnormalized Liouville measure:** For `h = g.conformal f`, `conformalSpeedIntegral` proves:
  1. `(unnormalizedLiouville g : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M)` by unfolding `unnormalizedLiouville`, commuting pushforward with scalar multiplication (`Measure.map_smul`), applying `GrassmannianEquidistribution.SmoothMetric.liouville_base` (`Liouville.lean:47`), and applying the finite-measure normalization identity `MeasureTheory.FiniteMeasure.self_eq_mass_smul_normalize`.
  2. Pointwise on `UnitSphere g`, `g.inner z.val.proj z.val.snd z.val.snd = 1`, so `g.conformal_inner` gives `Real.sqrt ((g.conformal f).inner z.val.proj z.val.snd z.val.snd) = Real.exp (f z.val.proj)`.
  3. Pushforward integration (`integral_map_of_stronglyMeasurable` using continuity of `baseProjection g` and `Real.exp ∘ f`) converts the upstairs integral to `∫ x, Real.exp (f x) ∂(area g : Measure M)`.
- **API & code quality:** Clean, concise (142 lines total, 1 private helper, no `sorry`, no unnamed instances, passes `quality_report.py --linters`).

### 3. Frozen Link, Chronology, and Consumer Stability (PASS)

- Statement review `ctx_214295c735f2` (`PASS`) published at:
  `225b71ae3a1c06fa8dcab45f2b9e8e6023850faf`
- Freeze commit (`n1:00000000ebd18a6b`):
  `a480d330c510aa0889b6853a3f445ff0c2bf83c3`
- Expansion review `ctx_2e8edb3cee52` (`PASS`) published at:
  `e877d1d08362ad193af8a2f066bba6c6e125e2f7`
- Provider first committed (strictly after freeze and expansion review, unchanged since):
  `9fd3fd0e19db99b8237e94772293eb3b931e006f`
- Frozen link commit:
  `c48708d55186fede01ca1db1a7ede854a59b778b`
- Exact `git diff` of `Frozen/Paper/CurrentLengthBound.lean` from freeze to candidate HEAD adds only `import GrassmannianYangyang.Provider.Paper.CurrentLengthBound` and replaces `by sorry` with `Provider.currentLengthBound g h k hg hh o`.
- Live fingerprint `n1:00000000ebd18a6b` matches recorded; downstream consumer `GE-S5-penalty` retains its recorded fingerprint `n1:0000000066987d79`.

### 4. Transitive Cited External Stubs & Axiom Footprint (PASS)

- `check_blueprint.py --lean GE-L4.2 --no-build` confirms `GE-L4.2` is proved conditional on **exactly**:
  - `GE-X-liouville` (`external: true`, `GrassmannianYangyang.externalLiouville`, `n1:0000000087dae9ec`): faithfully states PSU (2022 author edition) §3.6 pp. 85–87 before Lemma 3.6.4 specialized to closed connected oriented Riemannian surfaces (`GrassmannianEquidistribution.External.Liouville B M`), prior statement review PASS (`ctx_9fbe9b5a20d1`).
  - `GE-X-morseTracking` (`external: true`, `GrassmannianYangyang.externalMorseTracking`, `n1:000000001f8b6c83`): faithfully states Gouëzel–Shchur (arXiv:1810.04579, Thm. 1.1 pp. 1–2) quantitative Morse lemma (`Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92*L^2*(C+δ)`), prior statement review PASS (`ctx_5a844ccc4a16`).
- `#print axioms GrassmannianYangyang.currentLengthBound` reports `[propext, sorryAx, Classical.choice, Quot.sound]`: standard Lean axioms only, with `sorryAx` inherited exclusively from `GE-X-liouville` and `GE-X-morseTracking` through accepted `GE-S4-count`.

### 5. Integration Manifest Verification (PASS)

Inspected all 17 rows of `campaign/reviews/currents-length-integration.json` (`campaign-integration-manifest/v2`, raw verdict `PASS`, `failed: []`, `conditional_on: {"GE-L4.2": ["GE-X-liouville", "GE-X-morseTracking"]}`):

- `integration-baseline` (SKIP, no separately pinned library), `consumer-uses` (SKIP, theorem node).
- `status`, `node-gates`, `lean`, `fingerprints`, `importers`, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`: all **PASS** with 0 findings.
- Note on manifest metadata: `commit` (`70ffbb6437b571329b95d08384afc0e046f9b01d`) and `file-hashes.details.commit` (`b09b362806febad781dd84ad52cd2854ece823a4`) reflect concurrent commits on `formalize-thm11` before the manifest was committed at `06bdf1e3f6fdd26d6ac3041aa41345262c6efc74`, and every recorded SHA-256 in `file-hashes` matches the exact committed blob at `06bdf1e3f6fdd26d6ac3041aa41345262c6efc74`.

## What Was Not Checked

- No full `lake build` or remote milestone verification (`remote_verify.py`) was run; per the review scope, validated mechanical integration evidence was reused, supplemented by `--check-names`, `check-receipt`, `check_blueprint.py --lean GE-L4.2 --no-build`, and a single-process `#print axioms` check.
- Upstream already-accepted/audited nodes (`GE-S4-count` and its transitive proof chain, `GE-D1-*`, `GE-D4-*`) were not re-audited beyond verifying their frozen statements, definitions (`Conformal.lean`, `Liouville.lean`), and external stub faithfulness.
- No canonical status change, Git commit, or push was performed.
