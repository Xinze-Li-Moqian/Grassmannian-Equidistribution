---
id: GE-L5.2
kind: lemma
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · overleaf/sections/05-selection.tex:12-16 · paper/sections/05-selection.tex:27-95"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D2-return, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere, GE-D1-reverse]
proof_inputs: [GE-S5-match, GE-S5-periodic]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.uniqueNondegenerate
lean_module: GrassmannianYangyang.Frozen.Paper.UniqueNondegenerate
lean_fingerprint: n1:0000000042aea8c4
---

# GE-L5.2: Lemma 5.2 · Unique classes and nondegenerate returns

## Statement

For every $g\in\mathcal O$, each nontrivial free homotopy class has
a unique closed geodesic up to reparametrization. Every closed
geodesic and every iterate is nondegenerate modulo reparametrization.

The proposed library interface also gives this when the standing assumption χ(M)<0 is dropped.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D2-return](GE-D2-return.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Minimize within the class. Equality of traces follows by conformal shortening and equality of periods by minimality. Match velocities up to sign, then use uniqueness of the geodesic equation. For nondegeneracy use the project replacement for lines 62–95. Every prime return is hyperbolic by real Green lines and the small return perturbation, so no positive power has eigenvalue one.

Combine existence and trace matching with the hyperbolic prime and iterate argument. Apply the generalized assertion in §5 by keeping the same metric and class and dropping the unused Euler hypothesis.

## Lean correspondence

Owner-approved project route at `2341bde`. The Green line and fixed-orbit perturbation are non-paper inputs. This argument replaces paper 5:62–95. The alternative via GE-S5-Fermi, GE-S5-periodic and GE-L5.1 stays outside the chosen nondegeneracy proof.

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.lemma52` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Proof.lean:23` at `2341bde`.
- Adapt `ExternalInputs.lemma52` from `formalization/ExternalInputs/GeodesicApplications.lean:24` at `2341bde`.

Registered scope of the proposed route includes `ExternalInputs.greenLine`, `ExternalInputs.primeReturnPerturbation`, `ExternalInputs.symplecticReturn`.

## Open issues

- [note] At 2341bde the full conclusion holds relative to three registered results. The proof needs no χ bound. Source lines 62–95 give the separate Fermi route.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
