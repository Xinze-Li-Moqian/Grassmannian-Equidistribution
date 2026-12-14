# Currents · GE-S4-crofton v1 — independent acceptance review (node interface & main provider)

2026-12-14. Independent noncontributing acceptance reviewer: Antigravity / Gemini 4 Neon (Medium) / default. Task `task_f748af594f3d`, Dispatch `ctx_f3ffd1ef903c`, session `orca_session_id:41d2bc9f-5cc2-4f68-b62e-3519384692eb`, terminal `structworker_90763f0a-0959-492f-b1d4-7b0d30fbf08b`. Assigning lead: Lead 1 (`codex / gpt-6.2-sol / high`, Source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`, Run `run:run_9f77944b8d22`).

## Scope and independence boundary

Per coordinator scope correction (`msg_47ebe228f553`), Lead 2 and Lead 7 authored the two helper modules (`formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CoverSection.lean` and `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CrossingMass.lean`) as Antigravity. Because this reviewer session is also Antigravity, this independent review and acceptance verdict are **explicitly limited** to:

1. The frozen node `blueprint/nodes/GE-S4-crofton.md` and frozen module `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean` (`GrassmannianYangyang.crofton`, fingerprint `n1:00000000f2d97084`).
2. The Codex-authored main provider `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton.lean` (`GrassmannianYangyang.Provider.crofton`), including all calls from the main provider against the public helper signatures of `CoverSection.lean` and `CrossingMass.lean` and against all frozen inputs.
3. Freeze/provider/helper chronology, saved mechanical evidence, receipt/name checks, and conditional external-stub closure.

The internal implementations of `Provider/Paper/Crofton/CoverSection.lean` and `Provider/Paper/Crofton/CrossingMass.lean` are **not** independently reviewed or accepted here and require a separate Codex review report.

## Per-node verdicts

- `GE-S4-crofton` (`GrassmannianYangyang.crofton`): **PASS (conditional on `GE-X-liouville`, `GE-X-morseTracking`; scoped to node interface and Codex-authored main provider `Provider/Paper/Crofton.lean`, pending separate Codex review of the two Antigravity-authored helper implementations)**

## Candidate receipt and checked evidence

Candidate commit: `3ded92449ed326f04f4b332098a2bc3014808ad4` (`currents: publish GE-S4-crofton scoped integration PASS`, on `formalize-thm11`).

```text
commit 3ded92449ed326f04f4b332098a2bc3014808ad4
sha256 2e05c2107b6ee53c22fd864acd9fad7de19dc9e4ab06e71cae91c9a36f15424a  blueprint/nodes/GE-S4-crofton.md
sha256 1d88027f2a38144e52d22cb8560fd092cf43870a85c125978b6ecaf879c44a9b  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean
sha256 ab6296f789710de7332718259d72dfac1ebf96044397d4113a76c0bbeaa561df  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton.lean
sha256 16be2e3b39854a28b63e3f921eeca1899399268162ce9f2dee7f77e397b35f40  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CoverSection.lean
sha256 71ccaacced9341debd9039ae6897984fed30bd02688015cb90b58bbf84482ef4  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CrossingMass.lean
sha256 e7354e16baa0e3142bf765371b642f017511a543b95e6251843dc2c987c6d226  campaign/reviews/currents-crofton-integration.json
sha256 7304d3d7e07313a43cc3947dce1bc8fc7a2dad56f158e75d662c75f9dda500a8  campaign/reviews/currents-crofton-link-v1.md
(computed by: campaign_ops.py receipt-hashes --commit 3ded92449ed326f04f4b332098a2bc3014808ad4 blueprint/nodes/GE-S4-crofton.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crofton.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CoverSection.lean formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crofton/CrossingMass.lean campaign/reviews/currents-crofton-integration.json campaign/reviews/currents-crofton-link-v1.md)
```

All seven candidate paths matched the working tree cleanly (`git diff 3ded92449ed326f04f4b332098a2bc3014808ad4` empty) prior to appending this review's verdict line to `blueprint/nodes/GE-S4-crofton.md`.

Verified mechanical checks and saved receipts:
- `campaign_ops.py check-receipt campaign/reviews/currents-crofton-link-v1.md`: `check-receipt: 4 hash claims, 0 mismatches, 0 unchecked`.
- `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/currents-crofton-link-v1.md ../campaign/reviews/currents-crofton-integration.json` (run from the Lake project directory): `OK check-names: 2 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved`.
- `campaign/reviews/currents-crofton-integration.json` (at commit `101c00bdd4bdc9bec010cc8a19ad3c0084f1ac65`, `verdict: PASS`): all gates (`status`, `node-gates`, `lean`, `fingerprints`, `importers` across all 13 downstream frozen importers, `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality`, `joint-import`, `holes`, `config-pins`) passed.
- Saved integration logs (`formalization_Yangyang/.lake/logs/integration-currents/20261214T124153Z/`): `blueprint.err` records `OK GE-S4-crofton: proved, conditional on external stub(s) GE-X-liouville, GE-X-morseTracking (proved modulo cited results frozen as 'by sorry'; not complete); unused proof_inputs ['GE-L5.1', 'GE-S5-exist']`; `scan.out` records `no sorry, admit or axiom outside frozen stubs`; `quality.out` records `failing_files: 0` (14 private declarations info note on `Provider/Paper/Crofton.lean`).
- Linked axiom log (`formalization_Yangyang/.lake/logs/lead1-crofton-linked-axioms.log`):
  - `GrassmannianYangyang.crofton`: `[propext, sorryAx, Classical.choice, Quot.sound]`
  - `GrassmannianYangyang.Provider.crofton`: `[propext, sorryAx, Classical.choice, Quot.sound]`
  - `GrassmannianYangyang.Provider.Crofton.measure_coverSection_prod_univ`: `[propext, Classical.choice, Quot.sound]`
  - `GrassmannianYangyang.Provider.Crofton.crossingMass_eq`: `[propext, Classical.choice, Quot.sound]`
  - `GrassmannianYangyang.actualCrossingIntersection`, `liouvilleCrossingDensity`, `orbitalCurrent`: `[propext, sorryAx, Classical.choice, Quot.sound]`

## Finding-by-finding review

### 1. Source fidelity and frozen statement (`GE-S4-crofton`, `GrassmannianYangyang.crofton`) — PASS

- **Source passages:** Verified against `paper/sections/04-currents.tex:119–160` (actual crossing-point fundamental domain, orbital current $\mathcal C_g(\nu_\gamma)=c$, unnormalized Liouville measure $dL_g = dA_g\frac{d\theta}{2\pi} = A_g dm_g$ and $C_g=\mathcal C_g(L_g)$ in `eq:liouville-current`, transverse crossing density $\frac{1}{\pi}\sin\theta\,d\theta\,ds$ in `eq:crofton-density`, Crofton identities $i(c,C_g)=\frac{2}{\pi}\ell_g(c)$ and $i(C_g,C_g)=\frac{2}{\pi}A_g$ in `eq:crofton`, and length $\ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g)$ giving $\ell_g(C_g)=A_g$ in `eq:length-current`) and `overleaf/sections/04-currents.tex:9–22, 31–42` (note: `overleaf/sections/04-currents.tex` is an 83-line draft with `% INSERT HERE` placeholders, so lines 130–160 exist in `paper/sections/04-currents.tex`, not in `overleaf/sections/04-currents.tex`; the node front matter cites `paper/sections/04-currents.tex:143-160` accurately).
- **Exact frozen statement & freeze-to-current diff:** `git diff a8433009c1b2472ac6a03af10ff1fa4d86172fe0..3ded92449ed326f04f4b332098a2bc3014808ad4` on `Frozen/Paper/Crofton.lean` shows only the permitted linkage change: adding `import GrassmannianYangyang.Provider.Paper.Crofton` and replacing `by sorry` with `Provider.crofton g h hg o`. The signature and fingerprint `n1:00000000f2d97084` are unchanged.
- **Partial operations (`check_blueprint.py --review GE-S4-crofton`):** Both flagged operations (division-by-zero and `Real.sqrt`) are intended: in the Poincaré disk distance `‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))`, both `z, w ∈ Metric.ball (0 : ℂ) 1` so `(1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2) > 0`; in `2 / Real.pi`, `Real.pi > 0`.
- **Paper interpretation dependencies (`GE-S5-exist`, `GE-L5.1`):** The frozen conclusion quantifies over any `γ : MarkedOrbit g` and `α` with `(closedCurveCurrent g o boundary).2 γ α.val`, giving `currentLength ... = γ.period`. Under `NoConjugatePoints g`, accepted `GE-S5-exist` (`classMinimizer`) supplies a closed geodesic representative in every nontrivial free homotopy class, and accepted `GE-L5.1` (`minimizingPeriod`) identifies `γ.period` with the infimum of piecewise-$C^1$ lengths in that monodromy class. Listing `GE-S5-exist` and `GE-L5.1` in `proof_inputs` accurately reflects the paper's marked-minimum interpretation even though they are unused in the Lean proof term.

### 2. Freeze, provider, and helper chronology — PASS

Checked via `git log --stat`:
- `9ce2fb8b6a2e98a73ccca91827016f200815643f` (2026-12-13 21:02:52 -0500): prepared `Frozen/Paper/Crofton.lean`.
- `10c732eee5435c21fb211bfba7d49d16d74e89ed` (2026-12-13 21:12:34 -0500): statement review PASS (`ctx_d7a69267d556`).
- `a8433009c1b2472ac6a03af10ff1fa4d86172fe0` (2026-12-13 21:13:27 -0500): froze `GE-S4-crofton`.
- `8dde41781ee747751546dca711a1bb85c32a12e6` (2026-12-13 23:03:19 -0500): expansion review PASS (`ctx_df5ab130845d`).
- `56c627fd72145daac3a585495845f35ed6e3cea5` (2026-12-14 07:36:21 -0500): first commit of `Provider/Paper/Crofton/CrossingMass.lean`.
- `2f27a5711ac264fe72b0e87f4d93758aa07e2114` (2026-12-14 07:37:37 -0500): first commit of `Provider/Paper/Crofton/CoverSection.lean`.
- `7f8df80e7d47ab9481c529ca8c43c87ff05add96` (2026-12-14 07:40:21 -0500): first commit of `Provider/Paper/Crofton.lean`.
- `e0660b242d0ced0884fb5d8826323bc9266e88f3` (2026-12-14 07:41:35 -0500): linked `Frozen/Paper/Crofton.lean` to `Provider.crofton` and registered the six direct proof inputs.

Both helpers and the main provider strictly postdate the v1 freeze and expansion review.

### 3. Main provider proof route and calls against helper signatures (`Provider/Paper/Crofton.lean`) — PASS

- **Surjectivity of `p` (`DiskModel.surjective`):** Uses `UniversalCover.proj_surjective_of_preconnectedSpace` (valid from `ConnectedSpace M` and `locallyPathConnectedSpace_of_chartedSpace M`) composed with `Q.proj_eq` to establish `Function.Surjective Q.p`.
- **Calls to `CoverSection.lean` signatures:** `crofton_mass` calls `Crofton.coverSection Q.p Q.hp Q.surjective`, `Crofton.measurableSet_coverSection Q.p Q.hp Q.surjective`, and `Crofton.existsUnique_mem_coverSection Q.p Q.hp Q.surjective` to obtain a Borel section `W : Set Disk` meeting every fiber of `Q.p` uniquely, and later calls `Crofton.measure_coverSection_prod_univ Q.p Q.hp Q.surjective (baseProjection g) (baseProjection g).continuous.measurable μ ν hlocal.1 hlocal.2`. Every argument matches the public signatures in `CoverSection.lean`, and `hlocal.1`, `hlocal.2` are the exact two conjuncts of `(endpointCurrent g Q.p Q.hp).1 ν μ` (`EndpointCurrent.lean:41–44`).
- **Actual crossing set & a.e. slice identification (`crossing_sections`, `crofton_mass`):**
  - `actualCrossingIntersection` (`GE-S4-actual`) is applied with the exact `W`, `hW`, `hsec`, and the unpacked `represents` witnesses from `hα` and `hC`, yielding `MeasurableSet (crossings ...)` and `(currentIntersection Q.action).2 D α C = (τ₁.prod τ₂) (crossings ...)`.
  - `liouvilleCrossingDensity` (`GE-S4-densityAngle`) is applied to `C.val`, `τ₂`, `ends₂`, `init₂` (whose hypotheses match `hC`, `hτ₂`, `hm₂`, `he₂`, `hg₂`, `hinit₂`, `hL₂`, `hlocal₂`), and its `.2` projection gives the restricted arclength marginal `ENNReal.ofReal (2 / Real.pi) * volume S` for any measurable `S : Set ℝ`.
  - `crossing_sections` filters on `hlift₁`, `hends₁` (`τ₁`-a.e.) and uses `measure_congr` with `hlift₂`, `hends₂` (`τ₂`-a.e.) to identify `τ₂ (Prod.mk c ⁻¹' crossings g p action W ends₁ ends₂)` with the `density` set at `T = c ⁻¹' W` (measurable by `c.continuous.measurable hW`). Both `actualCrossingIntersection` and `liouvilleCrossingDensity` share the same `borel C(ℝ, disk)` measurable space, `liftsFlow`, `hasEnds`, and `(currentIntersection action).1`.
- **Call to `CrossingMass.lean` signature (`measurable_phase`, `crofton_mass`):**
  - `measurable_phase` proves measurability of `phase g initial (c, s) = (c s, geodesicFlow g s (initial c))` from `continuous_eval.measurable` (compact-open topology on `C(ℝ, Disk)` with locally compact `ℝ`), joint continuity of `geodesicFlow g`, and `hinit₁`.
  - `Crofton.crossingMass_eq hpairs.1 (measurable_phase g init₁ hinit₁) hW hslice` matches `CrossingMass.lean:26–35` with `SigmaFinite τ₁`, `SigmaFinite τ₂` (implying `SFinite`), and `{t : ℝ | (phase g init₁ (c, t)).1 ∈ W}` is definitionally `c ⁻¹' W`.
- **Source measure normalizations and real length conversion (`liouville_total_mass`, `orbital_total_mass`, `normalized_intersection`, `pairing_from_masses`):**
  - `liouville_total_mass`: `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure` (`UnnormalizedLiouville.lean:24`) where `liouville g` is a `ProbabilityMeasure` (`Liouville.lean:25`), giving total mass `ENNReal.ofReal ((area g).mass : ℝ)`.
  - `orbital_total_mass`: `orbitalCurrent` (`GE-S4-orbit`) identifies `α` with the endpoint current of `Real.toNNReal γ.period • (symmetrizedOrbit (reversal g) γ).toFiniteMeasure`, where `symmetrizedOrbit` is a `ProbabilityMeasure` (`SymmetrizedOrbit.lean:21`) and `γ.period > 0` (`γ.period_pos`), giving total mass `ENNReal.ofReal γ.period`.
  - `normalized_intersection` & `pairing_from_masses`: from `I = ENNReal.ofReal (2 / Real.pi) * ENNReal.ofReal r` with `0 ≤ r` and `Real.pi > 0`, `ENNReal.toReal_mul` and `ENNReal.toReal_ofReal` avoid `⊤` degeneracy and yield `I.toReal = (2 / Real.pi) * r`, and `currentLength` (`CurrentLength.lean:33`) is `(Real.pi / 2) * I.toReal = r`.

### 4. Conditional external-stub closure — PASS

- `check_blueprint.py --lean` (recorded in `blueprint.err` and `currents-crofton-integration.json`) confirms `GE-S4-crofton` is proved modulo **exactly** the two registered external stubs `GE-X-liouville` and `GE-X-morseTracking`.
- `GE-X-liouville` (`external: true`, `GrassmannianYangyang.externalLiouville`, `n1:0000000087dae9ec`, statement review PASS `ctx_9fbe9b5a20d1`) faithfully states PSU §3.6 (pp. 85–87 before Lemma 3.6.4) for closed connected oriented Riemannian surfaces.
- `GE-X-morseTracking` (`external: true`, `GrassmannianYangyang.externalMorseTracking`, `n1:000000001f8b6c83`, statement review PASS `ctx_5a844ccc4a16`) faithfully states Gouëzel–Shchur (arXiv:1810.04579, Theorem 1.1) for `(L, C)`-quasi-geodesic segments in a `δ`-hyperbolic metric space.
- `lead1-crofton-linked-axioms.log` shows no non-standard axioms beyond `[propext, sorryAx, Classical.choice, Quot.sound]`, and `scan.out` confirms no `sorry`, `admit`, or `axiom` outside frozen stubs.

## What was not checked

- **Helper implementations:** Per `msg_47ebe228f553`, the internal proof bodies of Antigravity-authored `Provider/Paper/Crofton/CoverSection.lean` and `Provider/Paper/Crofton/CrossingMass.lean` are excluded from this Antigravity review's independence claim and await a separate Codex review.
- **No Lake builds or milestone `--deep` audit:** Reused saved mechanical evidence (`currents-crofton-integration.json`, `lead1-crofton-linked-axioms.log`, and `integration-currents/20261214T124153Z/` logs) per task instructions. Full milestone build and deep axiom audit remain with `remote_verify.py`.
