---
id: GE-S2-WF-local
kind: step
status: audited
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:260-277 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs, GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront]
lean_target: GrassmannianYangyang.analyticLocal
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticLocal
lean_fingerprint: n1:00000000afc50d26
provider_target: GrassmannianYangyang.Provider.analyticLocal
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticLocal
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-WF-local: Local cutoff criterion and analytic regularity

## Statement

Use a bounded compact-distribution sequence equal to u on a common neighborhood and one cone estimate with C independent of N and ξ. Absence of wavefront above an open set implies analyticity there.

Here the bound is |ξ|ᴺ|û_N(ξ)|≤C(C(N+1))ᴺ on one open cone for all N≥1, with a common equality neighborhood and C independent of N.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md).

## Proof

Outline. Unfold the frozen definition `analyticWaveFront` (`GE-D2-wave`) to obtain the pointwise direction equivalence for `p ∈ Ω` and `ξ ≠ 0`. For analytic regularity over an empty wavefront fiber at `p ∈ Ω`, pass first from analytic directions in every nonzero covector direction to microlocal smoothness and a smooth integral representative `f` on an open neighborhood `W ∋ p`, then apply compactness of the unit cosphere via a common analytic cutoff family `s` supported inside `W` to transfer the uniform factorial local-Fourier bounds of `u` to the classical Fourier transforms of `s.φ N * f`, concluding real-analyticity of `f` at `p` and shrinking to an open neighborhood `V ⊆ Ω ∩ W`.

### Step 1: Chart-level equivalence outside the analytic wavefront set

For every `p ∈ Ω` and `ξ ≠ 0`, `(p, ξ) ∉ analyticWaveFront u` is equivalent to `IsAnalyticDirection u p ξ`.

Justification: By definition of `GE-D2-wave` (`GrassmannianYangyang.analyticWaveFront`), `(p, ξ) ∈ analyticWaveFront u` holds if and only if `p ∈ Ω`, `ξ ≠ 0`, and `¬IsAnalyticDirection u p ξ`. Under the hypotheses `p ∈ Ω` and `ξ ≠ 0`, negating membership eliminates the first two conjuncts and leaves `IsAnalyticDirection u p ξ`.

### Step 2: Smooth integral representative near a point with empty wavefront fiber

If `p ∈ Ω` and `(p, ξ) ∉ analyticWaveFront u` for all `ξ : E`, then there exist an open neighborhood `W` of `p` and a smooth function `f : E → ℂ` (`ContDiff ℝ ∞ f`) such that `u φ = ∫ x, φ x • f x` for every real test function `φ : 𝓓(Ω, ℝ)` with `tsupport φ ⊆ W`.

Justification: For every nonzero `ξ : E`, Step 1 gives `IsAnalyticDirection u p ξ`, which implies `u.IsMicrolocallySmoothAt p ξ` (`IsAnalyticDirection.isMicrolocallySmoothAt`). Applying `exists_nhds_forall_decay_of_forall_isMicrolocallySmoothAt` yields a neighborhood `U ∈ 𝓝 p` where `u` paired with any smooth cutoff supported in `U` has rapid Fourier decay. Choosing a smooth plateau `χ` identically `1` on an open neighborhood `W ∋ p` with `tsupport χ ⊆ U` (`exists_eqOn_one_tsupport_subset`), `exists_contDiff_apply_eq_integral_of_forall_decay` supplies a smooth function `f : E → ℂ` representing `u` on tests with `tsupport φ ⊆ W`.

### Step 3: Real-analyticity of the representative via common analytic cutoffs

The smooth representative `f` from Step 2 satisfies `AnalyticAt ℝ f p`, and restricting to an open neighborhood `V ⊆ Ω ∩ W ∩ {x | AnalyticAt ℝ f x}` containing `p` yields `HasAnalyticRepresentative u p`.

Justification: Since `(p, ξ) ∉ chartAnalyticWaveFrontSet u` for every `ξ : E` and `W ∈ 𝓝 p`, compactness of the unit cosphere produces a common analytic cutoff sequence `s` supported in `W`, plateauing to `1` on a neighborhood of `p`, with uniform constant `D > 0` bounding `‖η‖ ^ N * ‖u.localFourier (s.φ N) η‖` (`exists_common_cutoffs`). Because `f` is continuous (hence locally integrable on `W`) and represents `u` on `W`, `localFourier_eq_fourier` identifies `u.localFourier (s.φ N) η` with the classical Fourier transform of `fun x ↦ s.φ N x * f x`. Then `analyticAt_of_fourier_sequence` yields `AnalyticAt ℝ f p`. Intersecting the open sets `Ω`, `W`, and the neighborhood on which `f` is analytic produces an open set `V ⊆ Ω` with `p ∈ V`, `AnalyticOnNhd ℝ f V`, and the integral representation for all `φ : 𝓓(Ω, ℝ)` with `tsupport φ ⊆ V`.

## Lean correspondence

Provider `GrassmannianYangyang.Provider.analyticLocal` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AnalyticLocal.lean` (`layer: paper`) implements `GE-S2-WF-local` (`GrassmannianYangyang.analyticLocal`), adapting the proof structure of `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` (`formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean:39` at `836d63c`) directly against `GrassmannianYangyang.analyticWaveFront` (`GE-D2-wave`) without wrapping the original theorem.

- Reference declarations in `formalization/` (read as source only):
  - `GrassmannianEquidistribution.Microlocal.isAnalyticDirection_iff_hasAnalyticCutoffs` (`formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/ChangeOfVariables.lean:41` at `836d63c`)
  - `GrassmannianEquidistribution.Microlocal.hasAnalyticRepresentative_of_no_waveFront` (`formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/SingularSupport.lean:39` at `836d63c`)

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_fe6e621ee994 | scope: acceptance | verdict: pass | campaign/reviews/fourier-wf-local-acceptance-v1.md
