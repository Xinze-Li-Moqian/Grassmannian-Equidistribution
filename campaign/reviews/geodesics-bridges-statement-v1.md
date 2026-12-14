# Geodesics · Bridges statement v1 — statement review

2026-12-13. Independent noncontributing statement reviewer: antigravity / Gemini 4 Neon (Medium) / default. Task `task_50c06a8081d8`, Dispatch `ctx_a222261f9c01`, session `orca_session_id:b619604e-4f04-4c9b-b594-8c1109d204f2`, terminal `structworker_dd04a949-fce9-41cf-8d57-36befe68d469`, Run `run_539726ab26c3` (assigning lead coordinator session `orca_session_id:74bcd8c8-fb0e-408f-9901-94403329b73f`). Authored nothing in `geodesics`.

## Per-node verdicts

- `GE-S5-match` (`GrassmannianYangyang.matchClass`): **PASS**
- `GE-S5-shrink` (`GrassmannianYangyang.sameTrace`): **PASS**
- `GE-S5-displacement` (`GrassmannianYangyang.displacement`): **PASS**
- `GE-S5-iterate` (`GrassmannianYangyang.iterateHyperbolic`): **FAIL**
- `GE-S5-prime` (`GrassmannianYangyang.primeHyperbolic`): **FAIL**

## Candidate receipt

```
commit d559ac0e88682a8505eaeeb097925ed286ac2a05
sha256 790b10bd56221dd469fed2bf045387222b4c43ce516fb79b252ca32a099eb26b  blueprint/nodes/GE-S5-match.md
sha256 d780b0787550f6f404a66181c8453817f48dd9df469a46d8e5a74afc25b837b0  blueprint/nodes/GE-S5-shrink.md
sha256 b3ec587e63b8c120c5163dfb551e29684e6ffc55417c20761ba75f801b43463f  blueprint/nodes/GE-S5-displacement.md
sha256 7b2a8c98f609a52467925dcde956f3a2c0adf19417cfc5c51ceb49d608527fae  blueprint/nodes/GE-S5-iterate.md
sha256 ca025b6a40254b8137f49c34e4ce132834d39cc48a2e96876c4d77be797ac0ac  blueprint/nodes/GE-S5-prime.md
sha256 5fc3be998f7b31c8126c035b55f6369f9a1da841a3b48b6426712d41d257dda9  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MatchClass.lean
sha256 04f9fad994eabd840ed3fcd65b1bf80e5fce13a512af23a53d3ea8b78b56f134  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SameTrace.lean
sha256 5cf23438e0f24ba29140b667306395c03150c485bfade4e17787588a1d1d4a92  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean
sha256 6355b7c5c05b9f9337e9dded1268f7b3edc5d166df9845d99de49d793495e1f6  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IterateHyperbolic.lean
sha256 b66da81024c5973c4b07726777986b35950f7284a038a6695d9e9ed8dd16e544  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean
(computed by: campaign_ops.py receipt-hashes --commit d559ac0e88682a8505eaeeb097925ed286ac2a05 blueprint/nodes/GE-S5-match.md blueprint/nodes/GE-S5-shrink.md blueprint/nodes/GE-S5-displacement.md blueprint/nodes/GE-S5-iterate.md blueprint/nodes/GE-S5-prime.md formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/MatchClass.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SameTrace.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Displacement.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/IterateHyperbolic.lean formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/PrimeHyperbolic.lean)
```

Working-tree blobs of all ten candidate files matched `d559ac0e88682a8505eaeeb097925ed286ac2a05` (`git diff d559ac0e88682a8505eaeeb097925ed286ac2a05 -- ...` empty prior to appending the five Review log lines).

Validated print logs (generated sequentially via `check_blueprint.py --root ../blueprint --review <ID>` from formalization_Yangyang and validated via `check_blueprint.py --root blueprint --check-print`):

```
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-displacement-review.log: 984 bytes uncompressed, sha256 3b240c426c0b0c143481fcff04d049ee1224552eb0244aa4faa8bb357fc222bd; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-shrink-review.log: 2095 bytes uncompressed, sha256 fcf090c9ff056062d0db18c7fb4575be01ee7060b93e82b52b2f0acf06d46a3e; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-match-review.log: 2766 bytes uncompressed, sha256 581d2fda7a23c4ef3e6d401197a600ed9ff41dcb7c36922eff49a1168c92142f; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-review.log: 2786 bytes uncompressed, sha256 7c33352ab77625268ed09d0efbeeee05e3ae0bc793082fbaa6385e5d6a3a0db5; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
OK formalization_Yangyang/.lake/logs/geodesics-GE-S5-iterate-review.log: 2615 bytes uncompressed, sha256 553ed77b9f272f476ed542a63c5ac39bc33a0f6ffc3d93d93a3909d6a5594a28; 0 elisions, 0 printer failures/fallbacks, 0 Lean errors
```

## Finding-by-finding review

### GE-S5-match (`GrassmannianYangyang.matchClass`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-match-review.log` (0 elisions) against `blueprint/nodes/GE-S5-match.md`, source passage (`overleaf/sections/05-selection.tex:12`, `paper/sections/05-selection.tex:56-60`), statement inputs (`GE-D5-class`, `GE-D1-reverse`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), library definitions (`FreeClass.lean`, `Orbit.lean`, `Reversal.lean`), and consumer `GE-L5.2` (`UniqueNondegenerate.lean`).

- **Hypotheses and arbitrary deck powers.** Assumes a 2-dimensional real inner product space `B` (`Fact (finrank ℝ B = 2)`), a closed connected smooth surface `M` (`IsManifold 𝓘(ℝ, B) ∞ M`, `CompactSpace M`, `T2Space M`, `SecondCountableTopology M`, `MeasurableSpace M`, `BorelSpace M`, `ConnectedSpace M`), `g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology (scoped MetricCInfty), basepoint `o : M`, and nontrivial `δ : FundamentalGroup M o` (`δ ≠ 1`). Arbitrary nontrivial deck powers are covered with no primitivity or orientability restriction, and omitting `χ(M) < 0` matches consumer `GE-L5.2`.
- **Existence, marked period equality, time shift, and reversal.** Concludes `∃ γ : MarkedOrbit g, g.represents δ γ ∧ ∀ β : MarkedOrbit g, Represents g δ β → γ.period = β.period ∧ ∃ s : ℝ, geodesicFlow g s β.point = γ.point ∨ geodesicFlow g s β.point = reversal g γ.point`. The oriented witness `g.represents δ γ` lies in the unoriented class `Represents g δ γ`, `γ.period = β.period` fixes traversal multiplicity, and `∃ s : ℝ, ... ∨ ... = reversal g γ.point` captures uniqueness up to time shift and velocity reversal. Matches the first conjunct of `GE-L5.2` (`GrassmannianYangyang.uniqueNondegenerate`) verbatim.

No defects found.

### GE-S5-shrink (`GrassmannianYangyang.sameTrace`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-shrink-review.log` (0 elisions) against `blueprint/nodes/GE-S5-shrink.md`, source passage (`overleaf/sections/05-selection.tex:12`, `paper/sections/05-selection.tex:41-48`), statement inputs (`GE-D5-class`, `GE-D1-region`, `GE-D5-conformal`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-sphere`), library definitions (`FreeClass.lean`, `Trace.lean`), and consumer `GE-S5-match`.

- **Hypotheses and domain.** Assumes a closed connected smooth surface `M`, `g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology, nontrivial `δ : FundamentalGroup M o` (`δ ≠ 1`, covering arbitrary nontrivial deck powers), and two representatives `γ β : MarkedOrbit g` satisfying unoriented `Represents g δ γ` and `Represents g δ β` (`g.represents δ _ ∨ g.represents δ⁻¹ _`).
- **Period and trace equality.** Concludes `γ.period = β.period ∧ Set.range (g.traversal γ) = Set.range (g.traversal β)`. Since `g.traversal γ s = g.base (g.flow (s * γ.period) γ.point)` and `γ.period > 0`, `Set.range (g.traversal γ)` is the exact base trace of `γ`, and `γ.period = β.period` asserts exact equality of marked periods (retaining multiplicity). Supplies what `GE-S5-match` needs without an unused `χ(M) < 0` hypothesis.

No defects found.

### GE-S5-displacement (`GrassmannianYangyang.displacement`) — PASS

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-displacement-review.log` (0 elisions) against `blueprint/nodes/GE-S5-displacement.md`, source passage (`overleaf/sections/05-selection.tex:6`, `paper/sections/05-selection.tex:18-24`, inventory item `Unlabelled-P5-20`), library (`Axis.lean`), and consumer `GE-L5.1`.

- **Generalized metric-space formulation.** Quantifies over an arbitrary `MetricSpace Y`, an arbitrary isometry equivalence `d : IsometryEquiv Y Y`, points `x y : Y`, and reals `T L : ℝ`, assuming `hx : ∀ n : ℕ, dist x (d^[n] x) = n * T` and `hy : dist y (d y) ≤ L`. Matches `variant: generalized` and places no orientability or primitivity restriction on `d` (covering arbitrary deck powers and orientation-reversing deck transformations on the universal cover).
- **Both conclusions.** Concludes `(∀ n : ℕ, n * T ≤ 2 * dist x y + n * L) ∧ T ≤ L`, capturing both the finite-iterate bound `nT ≤ 2 d(x,y) + nB` (true trivially at `n = 0` as well as all `n > 0`) and the asymptotic bound `T ≤ B` (`T ≤ L`). Directly serves `GE-L5.1` when paired with `GE-S5-axis`.

No defects found.

### GE-S5-iterate (`GrassmannianYangyang.iterateHyperbolic`) — FAIL

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-iterate-review.log` (0 elisions) against `blueprint/nodes/GE-S5-iterate.md`, source replacement (`Contreras–Mazzucchelli` App. A.1, `Contreras–Paternain` §4, `Contreras` §2, replacing `paper/sections/05-selection.tex:62-95`), statement inputs (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D4-chi`, `GE-D1-sphere`), library (`Nondegenerate.lean`, `ClosedOrbit.lean`), and consumer `GE-L5.2` (`UniqueNondegenerate.lean`).

- **Defect (consumer-hypothesis mismatch).** `iterateHyperbolic` requires `(χ : surfaceEuler B M < 0)`. However, its sole consumer `GE-L5.2` (`GrassmannianYangyang.uniqueNondegenerate`, already statement-reviewed PASS in `campaign/reviews/geodesics-four-statement-v1.md`) intentionally drops `χ(M) < 0` (`variant: generalized`; `proof_inputs: [GE-S5-match, GE-S5-iterate]`; no `GE-D4-chi` or Hopf/flat-empty input). With `(χ : surfaceEuler B M < 0)` present on `iterateHyperbolic`, `GE-L5.2` cannot call `iterateHyperbolic` to establish its second conjunct (`∀ γ : MarkedOrbit g, g.NondegenerateReturn γ.point γ.period ∧ ∀ n : ℕ+, g.NondegenerateReturn (γ.iterate n).point (γ.iterate n).period`). Neither the strict library theorem (`GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_interior` in `Nondegenerate.lean:67`) nor any proof input of `GE-S5-iterate` or `GE-S5-prime` uses `χ(M) < 0`.
- **Required fix.** Drop `(χ : surfaceEuler B M < 0)` from `GrassmannianYangyang.iterateHyperbolic` (and remove `GE-D4-chi` from `statement_inputs` and the `SurfaceEuler` import), matching `GE-S5-match`, `GE-S5-shrink`, and consumer `GE-L5.2`.
- **Other checks (sound).** All other parts of the signature match the Statement and Conventions: `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology, arbitrary `γ : MarkedOrbit g`, positive integer multiplicity `∃ n : ℕ, 0 < n ∧ γ.period = n * (geodesicFlow g).minimalPeriod γ.point` (where `Flow.minimalPeriod` is the least positive period `T₀`), `g.HyperbolicReturn γ.point γ.period`, and `g.NondegenerateReturn γ.point γ.period`.

### GE-S5-prime (`GrassmannianYangyang.primeHyperbolic`) — FAIL

Compared the elaborated type in `formalization_Yangyang/.lake/logs/geodesics-GE-S5-prime-review.log` (0 elisions) against `blueprint/nodes/GE-S5-prime.md`, source replacement (`Contreras–Mazzucchelli` App. A.1, `Contreras–Paternain` §4, `Contreras` §2, replacing `paper/sections/05-selection.tex:62-95`), statement inputs (`GE-D2-return`, `GE-D1-region`, `GE-D1-metric`, `GE-D1-orbit`, `GE-D1-flow`, `GE-D4-chi`, `GE-D1-sphere`), proof inputs (`GE-X-symplecticReturn`, `GE-X-greenLine`, `GE-X-primeReturnPerturbation`), library (`Return.lean`, `Nondegenerate.lean`, `ClosedOrbit.lean`), and consumer `GE-S5-iterate`.

- **Defect (consumer-hypothesis mismatch).** `primeHyperbolic` requires `(χ : surfaceEuler B M < 0)`. Its sole consumer is `GE-S5-iterate` (`iterateHyperbolic`), which must drop `surfaceEuler B M < 0` to serve `GE-L5.2` (`uniqueNondegenerate`). Once `GE-S5-iterate` drops `χ`, it cannot invoke `primeHyperbolic` if `primeHyperbolic` retains `(χ : surfaceEuler B M < 0)`. Neither the strict library theorem (`GrassmannianEquidistribution.SmoothMetric.prime_hyperbolic` in `Nondegenerate.lean:43`) nor the external/internal proof inputs (`GE-X-symplecticReturn`, `GE-X-greenLine`, `GE-X-primeReturnPerturbation`, or the proposed `GE-S5-smoothReturn`) require `χ(M) < 0`.
- **Required fix.** Drop `(χ : surfaceEuler B M < 0)` from `GrassmannianYangyang.primeHyperbolic` (and remove `GE-D4-chi` from `statement_inputs` and the `SurfaceEuler` import), matching `GE-S5-iterate` and `GE-L5.2`.
- **Other checks (sound).** All other parts of the signature match the Statement and Conventions:
  - `hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}` in the smooth metric topology.
  - First conjunct `∀ᶠ h in 𝓝 g, ∀ β : MarkedOrbit h, ∃ τ a : ℝ, h.HasReturnTrace β τ ∧ a^2 - τ * a + 1 = 0` accurately expresses the neighborhood of real roots of the return characteristic polynomial via `HasReturnTrace` (`Return.lean:23`).
  - Second conjunct `∀ γ : MarkedOrbit g, γ.period = (geodesicFlow g).minimalPeriod γ.point → g.HyperbolicReturn γ.point γ.period` accurately expresses prime period (`T = T₀`) and hyperbolicity of the linearized return (`‖z‖ ≠ 1` for every multiplier `z`).

## Evidence and limits

- Checked candidate blobs at `d559ac0e88682a8505eaeeb097925ed286ac2a05` (5 node files and 5 Lean statement files listed in Candidate receipt).
- Checked source passages in `paper/sections/05-selection.tex`, statement input nodes (`GE-D5-class`, `GE-D5-conformal`, `GE-D2-return`), proof input nodes (`GE-X-greenLine`, `GE-X-primeReturnPerturbation`, `GE-X-symplecticReturn`), underlying library definitions (`FreeClass.lean`, `Axis.lean`, `Trace.lean`, `Orbit.lean`, `Return.lean`, `Nondegenerate.lean`, `ClosedOrbit.lean`, `Reversal.lean`), and consumer nodes (`GE-L5.1`, `GE-L5.2` / `UniqueNondegenerate.lean`).
- Incremental verdicts sent to intake `dispatch:ctx_6b3063b291d6`: `GE-S5-displacement` (`msg_0493689ead64`), `GE-S5-shrink` (`msg_03674476c036`), `GE-S5-match` (`msg_05d4b3f4f027`), `GE-S5-prime` (`msg_1808dc374899`), `GE-S5-iterate` (`msg_81c953675519`). Direct cross-Run copy to `run:run_cef001381d97` from active Dispatch `ctx_a222261f9c01` (in `run_539726ab26c3`) returned dispatch_run_mismatch (request ID `bec6e068-53e0-4af1-b0cd-47ae4b0e42e3`); independent final result copy will be sent after settling the worker task.
- Did not run any full Lake build, parallel build, `lake update`, `cache get`, or edit `formalization/`. Did not create a Git commit in the shared checkout (per reviewer role rules; coordinator/intake integrates). Statement review only: no proof, expansion, acceptance, or freeze verdict is given.
