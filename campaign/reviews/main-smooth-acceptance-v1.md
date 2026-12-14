# Acceptance review: GE-S1-smooth v1 (package main)

Verdict: **PASS** for GE-S1-smooth (scope `acceptance`). The verdict is unconditional: `proof_inputs: []`, and `conditional_on` is empty.

## Reviewer and provenance

- Agent `claude`, model `claude-opus-5-5`, effort `medium`, role `reviewer`, stage `acceptance`.
- Task `task_8498606d1940`, Dispatch `ctx_eb902451950c`, Orca session
  `orca_session_id:99ad9c36-fd85-46f4-a737-507c31a32b97`. `$ORCA_TERMINAL_HANDLE` was
  `structworker_db69729b-8456-48ca-8c7f-5e7037a805b5`, which is not a `term_…` handle, so the
  verdict line uses the Dispatch id.
- Lead 5 assigned this review (`task_fabe2c10b51b` / `ctx_45ed61a6f73b`).
- Independence: I authored nothing in the main package. I wrote no Lean and made no proof
  contribution. My only compiler run was a `#print axioms` probe in a scratch file under
  `formalization_Yangyang/.lake/logs/smooth-acceptance-probe/`.

## Reviewed versions

Candidate `49adecc135fad7a8cffc4c57d6b69b272f4312da` on `formalize-thm11`.
`git diff 49adecc13 HEAD` and `git status` over the node and both Lean modules showed no differences.

Output of `campaign_ops.py receipt-hashes --commit 49adecc135fad7a8cffc4c57d6b69b272f4312da ...`:

```
commit 49adecc135fad7a8cffc4c57d6b69b272f4312da
sha256 f4d80207a1a524cbfe91867d4d5a4a7351e1f201445d58eedc41610f546120f2  campaign/reviews/main-smooth-integration.json
sha256 b2ea15837927e56448ee30fa7cdfefbaebd41b4ab48b9737356e6183085ab86d  blueprint/nodes/GE-S1-smooth.md
sha256 abe7b50fbe9f237ac334993a2f4b2294bd1cc083a83a94629255992fc5307774  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExtendTests.lean
sha256 18fb334f48e3e192b01ffa02e1c63930f4717384a490c7646682b468366c9096  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ExtendTests.lean
```

The node, frozen and provider hashes equal the brief's. The brief gives the integration manifest hash
as `…41610f546120f`, which is 63 hex digits: the trailing `2` was dropped. The full value is
`…41610f546120f2`, as shown above. This is a transcription slip in the brief, not a mismatch.
The three module/node hashes also equal those recorded in the manifest's `file-hashes` row.

## Integration manifest (`campaign/reviews/main-smooth-integration.json`)

Schema `campaign-integration-manifest/v2`, verdict `PASS`, generated at manifest commit `0bd872c97`
(an ancestor of the candidate; the covered files are unchanged between the two). `conditional_on` is `{}`.
Of 17 rows, 14 PASS (status, node-gates, lean, fingerprints, freeze-to-current, review-chronology,
import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes,
config-pins) and 3 SKIP (integration-baseline, consumer-uses, importers). No row fails. Fingerprint
`n1:000000003c432751` is recorded and live. Linters and build were enabled.

The `import-closure` note says the two modules are not yet imported from the `GrassmannianYangyang`
root. This is not a blocking issue: I compiled the frozen module directly for the axiom probe.

## Frozen statement against the source

Source: `paper/sections/01-introduction.tex:55-59` ("We call a sequence base-equidistributed if
(eq:grassmannian) holds for tests depending only on x … By uniform approximation it suffices to test
smooth functions on M, since the averages have mass one"), and `overleaf/sections/01-introduction.tex:61-64`
(the same definition).

`GrassmannianYangyang.extendTests` (`Frozen/Paper/ExtendTests.lean`) takes the following hypotheses:
- a closed smooth surface (`finrank ℝ B = 2`, compact, Hausdorff, second countable and connected);
- a `SmoothMetric g`;
- a sequence `a : ℕ → MarkedOrbit g` of periodic geodesic-flow trajectories with positive periods;
- the hypothesis that, for every `ContMDiff IB 𝓘(ℝ) ∞` function `f : M → ℝ`, the cumulative quotient
  `(∑_{j≤n} ∫_0^{T_j} f(π(φ_t(a_j)))) / ∑_{j≤n} T_j` tends to `∫ f d(areaProbability g)`.

It concludes `ProjectedEquidistributed a (baseProjection g) (areaProbability g)`. This unfolds, through
the `abbrev`, to `GrassmannianEquidistribution.ProjectedEquidistributed`
(`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Projected.lean:23`). That is
exactly the same quotient for every `H : C(M, ℝ)`, with the same `range (n + 1)` index set and the
same denominators.

So the statement says "base-equidistribution for smooth tests implies base-equidistribution". This is
the paper's sufficiency claim, in its cumulative form. It matches the node text and the statement review
`campaign/reviews/main-pair-statement-v1.md` (`ctx_50421e8a8b40`, PASS).

**divByZero warning.** Every denominator is `∑ j ∈ range (n + 1), (a j).period`. The range is never
empty because it contains `0`, and each `(a j).period` is strictly positive
(`Flow.PeriodicTrajectory.period_pos`). So the denominator is strictly positive for every `n`, and
Lean's `x / 0 = 0` convention is never reached. The provider proves this explicitly (`hD_pos`,
Provider line 48–49). The warning is harmless, and the Lean meaning is the intended one.

## Provider (`Provider/Paper/ExtendTests.lean`), line by line

- **Imports (lines 3–10).** The provider imports only the seven `Frozen.Geometry.*` definition modules
  and `Mathlib.Geometry.Manifold.SmoothApprox`. It has no `Section*` imports and no import of the
  library's Section02 smooth-tests proof module. It neither uses nor wraps
  `baseEquidistributed_of_smooth_tests`. The proof is native.
- **Step 1, orbit side: `cumulativeAvg_dist_le` (lines 38–85).** `hD_pos` gives `D > 0` from
  `Finset.sum_pos`, `period_pos` and `0 ∈ range (n+1)`. Each orbit integrand is continuous, being the
  composition of a continuous function with `baseProjection` and the continuous flow, so it is
  interval-integrable. `norm_integral_le_of_norm_le_const` bounds the j-th difference by `δ·T_j`. The
  sum is then divided by `D`, giving `|Aₙ(f) − Aₙ(h)| ≤ δ` for every `n`. This is blueprint Step 1.
- **Step 1, measure side: `probIntegral_dist_le` (lines 87–101).** Continuous functions on a compact
  space are integrable. `norm_integral_le_of_norm_le_const` with `probReal_univ = 1` gives the 1-Lipschitz
  bound against the probability measure ("mass one").
- **Step 2 (lines 128–134).** `Continuous.exists_contMDiff_approx` (Mathlib, built on smooth partitions
  of unity) yields a smooth `u` with `dist (u x) (f x) < ε/3` at every point. This is the
  partition-of-unity construction in blueprint Step 2. The `of_le` step on the `contMDiff` field of `u` brings the smoothness down to `∞`.
- **Step 3 (lines 135–153).** The smooth hypothesis applied to `u` gives eventually `dist(Aₙ(u), ∫u) < ε/3`.
  Combined with both Step 1 bounds through `dist_triangle4`, `linarith` gives `dist(Aₙ(f), ∫f) < ε`.
  `Metric.tendsto_nhds` then closes the goal.
- **Lines 122–123.** These are dummy `have`s that mark the `Fact (finrank = 2)` and
  `SecondCountableTopology` instances as used. They are harmless, and the frozen signature carries
  those instances anyway.
- The provider has no `sorry`, `admit`, `axiom`, `set_option` escape hatches or native-decide calls.

**Chronology.** The node was frozen at `7a3fedc8d` (2026-12-13 22:17 -0500). The provider was first
added in `cf0078af59` ("Lead 5: prove GE-S1-smooth natively", 2026-12-14 05:11 -0500), which
`git merge-base --is-ancestor` confirms is a descendant of the freeze. The frozen module was first added
in `4ea654120` and then changed only in `089347955` (it now imports the provider and the body links to
it). This agrees with the manifest's `freeze-to-current` and `provider-chronology` rows.

## Independent checks run

- `check_blueprint.py --root ../blueprint --lean GE-S1-smooth --no-build` (from `formalization_Yangyang/`)
  printed `OK   GE-S1-smooth: proved`. The `--json` output gives status `formalized`, `conditional_on: []`
  and `review_failures: []`. The only node-specific warning is the divByZero confirmation, which is
  addressed above.
- Axiom probe, run with `lake env lean` on `.lake/logs/smooth-acceptance-probe/Probe.lean`:
  - `'GrassmannianYangyang.extendTests' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.extendTests' depends on axioms: [propext, Classical.choice, Quot.sound]`

  There is no `sorryAx` and no custom axiom.

## Findings

These findings are not blocking:
1. The brief's integration-manifest hash is truncated by one digit (see above).
2. The modules are not yet reachable from the package root import. The full build and axiom check will
   still cover them.

No blocking findings. **PASS** (unconditional).
