---
id: GE-L2.12
kind: lemma
status: accepted
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:148-166"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D2-jet, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-S2-spectrum, GE-D2-return]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.lemma212
lean_module: GrassmannianYangyang.Frozen.Paper.Lemma212
lean_fingerprint: n1:00000000c22a5d63
provider_target: GrassmannianYangyang.Provider.lemma212
provider_module: GrassmannianYangyang.Provider.Paper.Lemma212
layer: paper
---

# GE-L2.12: Lemma 2.12 · Generic metrics are Kupka–Smale

## Statement

The metrics in the residual set of Theorem `thm:generic-dynamics` are Kupka--Smale.
Every periodic orbit is hyperbolic or irrationally elliptic, and every
iterate is nondegenerate.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Extract simple return spectra for every marked periodic orbit from `GenericJets g`, apply [GE-S2-spectrum](GE-S2-spectrum.md) to obtain nonresonance, the hyperbolic vs. irrationally elliptic dichotomy, and nondegeneracy of every iterate, and pair nonresonance with `TransverseIntersections` to establish `KupkaSmale g`.

### Step 1: Apply the spectral step to simple returns

From the first component `hjet.1` of `GenericJets g`, every marked periodic orbit of $g$ (including all positive iterates) has two distinct Floquet multipliers; apply [GE-S2-spectrum](GE-S2-spectrum.md) (`GrassmannianYangyang.simpleReturns_spectrum`) to obtain `g.Nonresonant` together with `(g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧ g.NondegenerateReturn γ.point γ.period` for every `γ : g.flow.PeriodicTrajectory`.

Justification: `GenericJets g` is defined as `g.SimpleReturns ∧ ...`, so `hjet.1` is definitionally the simplicity hypothesis of `GrassmannianYangyang.simpleReturns_spectrum`, whose two conclusions unfold directly to `g.Nonresonant` and the per-orbit dichotomy and nondegeneracy assertions.

### Step 2: Assemble Kupka–Smale and the per-orbit classification

Combine `g.Nonresonant` from Step 1 with the given hypothesis `ht : g.TransverseIntersections` to conclude `KupkaSmale g`, and keep the per-orbit dichotomy and nondegeneracy from Step 1.

Justification: By [GE-D2-KS](GE-D2-KS.md), `KupkaSmale g` is definitionally `g.Nonresonant ∧ g.TransverseIntersections`.

## Lean correspondence

Frozen statement `GrassmannianYangyang.lemma212` in `GrassmannianYangyang.Frozen.Paper.Lemma212` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `g.flow.PeriodicTrajectory` defeq to `MarkedOrbit g` per advisory A2), proved natively by `GrassmannianYangyang.Provider.lemma212` in `GrassmannianYangyang.Provider.Paper.Lemma212` directly from frozen `GE-S2-spectrum` (`GrassmannianYangyang.simpleReturns_spectrum`).

## Open issues

- [note] Apply pointwise to the properties of the set in Theorem 2.11. Its residuality is used at metric selection.

## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_b12fab379210 | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v2.md
