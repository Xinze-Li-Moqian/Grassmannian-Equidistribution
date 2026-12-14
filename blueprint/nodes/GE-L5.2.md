---
id: GE-L5.2
kind: lemma
status: accepted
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
provider_target: GrassmannianYangyang.Provider.uniqueNondegenerate
provider_module: GrassmannianYangyang.Provider.Paper.UniqueNondegenerate
layer: paper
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

Outline. Combine marked-class uniqueness with the periodic-index argument (paper/sections/05-selection.tex:27–60,62–95, overleaf/sections/05-selection.tex:12–16). Adapt the assembly of `lemma52` to the two current inputs. The former `ExternalInputs.lemma52` records the result being proved and is not a premise.

### Step 1: Obtain the stated uniqueness for every class

Justification: Fix the interior metric g. For each base point x and nonidentity a∈π₁(M,x) apply [GE-S5-match](GE-S5-match.md) with these data. Keep its representative γ in the specified orientation. For every β representing a up to inversion, retain both equality of periods and the shift giving γ.point or its reversal. This supplies the first conjunct including the multiplicity of nonprimitive classes.

### Step 2: Apply the marked index contradiction

Justification: Given any marked orbit γ, apply [GE-S5-periodic](GE-S5-periodic.md) to g and γ. Its conclusion is exactly nondegeneracy at γ.point and γ.period. The periodic normal-field proof works on the marked traversal and imposes no class or Euler characteristic condition.

### Step 3: Retain all positive powers

Justification: For each positive integer n the iterated orbit γ.iterate n is a marked unit orbit with period n times γ.period. Apply the same result directly to that orbit. A fixed transverse vector for this longer hit would give its own periodic normal field, so no implication from nondegeneracy at the shorter hit is required. Pair these conclusions and quantify over γ.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.uniqueNondegenerate` adapts the outer conjunction of the original Lemma 5.2. The class conjunct uses `GrassmannianYangyang.matchClass`. Both return conjuncts use `GrassmannianYangyang.periodicNondegenerate`, applied to the given marked orbit and to each positive iterate.

## Open issues

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
- 2026-12-14 | reviewer: ctx_3878c0a90f0d | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-expansion-v1.md
- 2026-12-14 | reviewer: ctx_6c56a84d0760 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-unique-nondegenerate-acceptance.md
