# Acceptance review: GE-S3-continue (package analytic)

- Reviewer dispatch: ctx_5e455c5c1178 (task task_73e1766b6b02), claude / claude-opus-5-5 / medium, role reviewer, stage acceptance.
- Node: GE-S3-continue, Lean target `GrassmannianYangyang.continuation`, provider `GrassmannianYangyang.Provider.continuation`.
- Candidate commit: efeee9046f9fe352fbdf38f1fb2c99765d63b3c0.
- Date: 2026-12-14.

## Verdict

**PASS (conditional on GE-T2.10, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville only; not unconditional/complete).**

## Task receipt

```
Task task_73e1766b6b02 (dispatch ctx_5e455c5c1178)
commit efeee9046f9fe352fbdf38f1fb2c99765d63b3c0
sha256 1e479b77c75c7ca59f79d07519d3b5e1cb365fc5742f887acfbbaaf85a9498b3  campaign/reviews/analytic-continue-integration.json
sha256 82e1890af7a9bc8e5cecb085fa166ee0291d18026f5ae2f0b1303aa6e833b14c  blueprint/nodes/GE-S3-continue.md
sha256 da2a12bc3cd1fe3d566b5eb9047c89401c238c22611f8c8339155884a84b40ac  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Continuation.lean
sha256 d280ddd92292a4d8d41ac081f5844af282d34cd6d2e00931756a81097c4c7fdf  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Continuation.lean
(computed by: campaign_ops.py receipt-hashes --commit efeee9046f9fe352fbdf38f1fb2c99765d63b3c0 <the four files>)
```

All four hashes equal the brief's values. `git diff efeee9046 --` on these four files and on the helper `Provider/Paper/StrictPositive/FlowInvariance.lean` is empty, so the working tree reviewed below is the candidate.

## 1. Integration manifest

`campaign/reviews/analytic-continue-integration.json`: verdict PASS, `failed` empty. Of 17 checks, 15 are PASS (status, node-gates, lean, fingerprints, importers, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes, config-pins) and 2 are SKIP, both benign: integration-baseline (no separately pinned library) and consumer-uses (no definition or declared consumer use). `conditional_on` for GE-S3-continue is exactly `["GE-T2.10", "GE-X-blpExpansion", "GE-X-blpSmoothProjection", "GE-X-liouville"]`. The fingerprint is recorded and live as `n1:000000009da7ccf1`. The only quality note is a non-failing warning that `FlowInvariance.lean` has 1367 lines (over 1000).

## 2. Statement faithfulness

Source: `paper/sections/03-conjugate-points.tex:194-198` ("u=c in an open flow box … u−c satisfies unique continuation on the connected analytic manifold S_gM, so u≡c. Its zeroth mode vanishes, hence c=0 … Therefore μ=m_g"), inside the proof of `prop:analytic` (`overleaf/sections/03-conjugate-points.tex:93`).

The frozen statement (`Frozen/Paper/Continuation.lean`) assumes:
- an admissible probability μ on the unit sphere bundle of an analytic metric (`g.IsAnalytic`) on a closed, connected, oriented, analytic surface;
- `Part μ u`: u is a distribution (`IsDistribution`, the first component of `GrassmannianYangyang.verticalModes`), and on every smooth test u is the limit of the partial sums of the positive dual modes of μ, with the undoubled normalization from the node;
- the one-sided analytic wavefront bound: for every angular frame chart and every chart distribution that represents u there (lawOn), every analytic wavefront covector ξ has `0 < ⟪ξ, L (0,1)⟫`;
- V is open and nonempty, and u is represented on V by the constant function a (`GrassmannianEquidistribution.Surface.RepresentsOn` against Liouville), together with an analyticity clause that holds trivially for a constant.

It concludes `a = 0`, `μ = liouville g`, and u vanishes on all smooth tests. This matches the paper and the node's Statement. Two differences make the Lean statement slightly stronger, and neither is a defect. The paper's "open flow box" is any nonempty open V here. The paper's wavefront set also has ξ(X)=0, but only the positivity ξ(V)>0 is assumed here. This is the same reading the statement review (`campaign/reviews/analytic-wavefront-statement-v1.md`) passed.

Degeneracy and totality checks:
- The hypotheses are satisfiable as intended. u is a total map `(S → ℂ) → ℂ`, but `Part` constrains it only on smooth tests, and `RepresentsOn` constrains it only on smooth tests supported in V. The conclusion likewise speaks only of smooth tests, so the values of u off smooth tests do not matter.
- The wavefront hypothesis quantifies over chart distributions satisfying lawOn. If no such distribution existed, the hypothesis would be vacuous and the theorem would be strong. The provider therefore has to construct one, and it does (`chartDist` / `chartDist_lawOn`, Step 2), so nothing is assumed silently.
- The lawOn pairing evaluates u at `c.source.indicator (φ ∘ c.chart L)`. That function is a smooth test (`smoothTest_indicator_chart`), so the total-function extension is never relied on.
- The conclusion `μ = liouville g` is equality of probability measures. No hypothesis is missing: connectedness of M is a typeclass assumption, and the provider derives connectedness of S.

## 3. Native proof and chronology

`Provider/Paper/Continuation.lean` (723 lines) proves `GrassmannianYangyang.Provider.continuation` natively. It follows Steps 1–5 of the node and of the passed expansion (`campaign/reviews/analytic-continue-expansion-v1.md`, reviewer ctx_78697c83af7a):
1. **Step 1.** It installs the analytic angular-frame charted space, the second-countable compact unit bundle and its connectedness (`GrassmannianEquidistribution.UnitTangent.connectedSpace`). The private lemma `exists_linear_extension` extends w = u − a·P linearly off smooth tests, and `contMDiff_iff_smoothTest` matches `ContMDiff` in that atlas with `SmoothTest`.
2. **Step 2.** The chart distribution of u is `chartDist o u hu_dist c`, which has the lawOn property. The Liouville chart distribution gets a positive real-analytic coordinate density from `liouville_chart_density_integral` and `analytic_area_density`.
3. **Step 3.** In `chartLaw_sub_constant`, subtracting a·v_L adds no analytic wavefront directions, via `HasAnalyticRepresentative.isAnalyticDirection` and `IsAnalyticDirection.sub`. So any (p,ξ) and (p,−ξ) both in the wavefront of the difference would both have positive pairing with `L (0,1)`, which `linarith` rules out.
4. **Step 4.** The connected-space clause of GE-T2.10 (`GrassmannianYangyang.externalUniqueContinuation`) is applied to the nonempty open V, giving u = a·P on smooth tests. At the constant 1, every positive dual mode integrates to 0 (`GrassmannianEquidistribution.angularMoment_haar`), so u(1)=0 and a=0.
5. **Step 5.** GE-L2.6 (`GrassmannianYangyang.positiveModes`, admissible clause and then positive-series clause) gives F with F = P on smooth tests, by uniqueness of limits. The real-part/conjugation identity gives ∫f dμ = ∫f dm for smooth real f. `prob_eq_of_eq_on_smooth`, which uses smooth uniform approximation from `Mathlib.Geometry.Manifold.SmoothApprox`, then gives μ = m.

Imports and wrapping:
- The provider and its package helpers (`Provider/Paper/StrictPositive/FlowInvariance.lean`, `Density.lean`, `Multiplier.lean`) have no direct `Section*` import, and no `sorry`, `admit` or `axiom`.
- None of them references the three `formalization/` declarations the node says to adapt (`constant_of_one_sided_waveFront`, `probability_eq_of_constant`, `SmoothMetric.liouville_of_patch`, under `Paper/Section03/Proposition_3_4`). The argument is re-proved, not wrapped.
- **Observation.** The full import closure of the frozen module does contain `GrassmannianEquidistribution.Paper.Section02.*` / `Section03.Lemma_3_1.*` modules, and the theorem's dependency closure uses 17 constants from them. A direct-import scan shows they enter only through other nodes' providers, `GrassmannianYangyang.Provider.Paper.TransportModes` (GE-S2-Fourier) and `GrassmannianYangyang.Provider.Paper.Szego` (GE-S2-Szego), and through the upstream definitions module `GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity`. None of those 17 constants is named in GE-S3-continue's provider or helpers. So this is not a wrapping issue for this node. It belongs to those nodes' own acceptance.

Chronology:
- The node was frozen at `edee1da7d` (2026-12-13T22:10:26−05:00).
- The provider was first added at `ffcc48f51` (2026-12-14T05:55:08−05:00, "Lead 5: prove GE-S3-continue natively").
- The helpers `FlowInvariance.lean`, `Density.lean` and `Multiplier.lean` were first added at `44eb44539d` (2026-12-14T04:32:09−05:00).
- `git merge-base --is-ancestor edee1da` holds for both commits, so all of these postdate the freeze.
- `ffcc48f` is also the commit that records the expansion verdict. The expansion review was launched at 10:07:41Z, before that commit, and the manifest's review-chronology check passes.

## 4. Lean verification and axioms

- Run from `formalization_Yangyang/` (module paths resolve relative to the Lake directory), `check_blueprint.py --root ../blueprint --lean GE-S3-continue --no-build` prints `OK GE-S3-continue: proved, conditional on external stub(s) GE-T2.10, GE-X-blpExpansion, GE-X-blpSmoothProjection, GE-X-liouville (proved modulo cited results frozen as by sorry; not complete)`. Run from the repository root, it fails only with the infrastructure message "module file(s) not found" because of that path resolution. That is not a finding against the node.
- The axiom probe (`.lake/logs/ge-s3-continue-accept-probe.lean`, run with `lake env lean`) reports that `GrassmannianYangyang.continuation` depends on `[propext, sorryAx, Classical.choice, Quot.sound]`.
- The same probe walks the full constant-dependency closure (70587 constants) and lists every constant whose own definition mentions `sorryAx`. There are exactly four:
  - `GrassmannianYangyang.externalUniqueContinuation` (GE-T2.10, `Frozen.Paper.ExternalUniqueContinuation`)
  - `GrassmannianYangyang.externalModeExpansion` (GE-X-blpExpansion)
  - `GrassmannianYangyang.externalSmoothProjection` (GE-X-blpSmoothProjection)
  - `GrassmannianYangyang.externalLiouville` (GE-X-liouville)

  All four are `statement-frozen` external stubs. No other `sorry` exists in the closure.

## Findings

No blocking findings. There are two non-blocking notes: the length warning on `FlowInvariance.lean`, and `Paper.Section*` modules in the transitive closure that come only from other nodes' providers and an upstream definitions module.
