---
id: GE-S5-move
kind: step
status: accepted
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · overleaf/sections/05-selection.tex:31 · paper/sections/05-selection.tex:97-104 · paper/sections/05-selection.tex:211-214"
package: selection
statement_inputs: [GE-D2-ref, GE-D1-orbit, GE-D1-region, GE-D1-metric, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-continue, GE-S5-axis, GE-S2-cont, GE-D1-area, GE-D1-base, GE-D1-liouville, GE-D1-normal, GE-D1-reverse, GE-D1-sym, GE-D2-radial, GE-D5-class]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
constitutional: true
lean_target: GrassmannianYangyang.orbitPersistence
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitPersistence
lean_fingerprint: n1:000000007575dedd
provider_target: GrassmannianYangyang.Provider.orbitPersistence
provider_module: GrassmannianYangyang.Provider.Paper.OrbitPersistence
layer: paper
---

# GE-S5-move: Persistence in weak orbital neighborhoods

## Statement

For any reference r, metric g in O, marked orbit a of g and neighborhood U of its reference probability, every sufficiently nearby h in O has a marked orbit with reference probability in U.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use every surface and the relative smooth topology on O, including the empty case. Fix one radial reference for all laws.

See [GE-D2-ref](GE-D2-ref.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Keep the arbitrary reference metric r in the statement. Use [GE-S6-empty](GE-S6-empty.md) to exclude the nonnegative Euler case. Continue the full marked return by [GE-S5-continue](GE-S5-continue.md) and test its transported law on a fixed interval. This supplies the orbit motion used in paper/sections/05-selection.tex:211–214.

### Step 1: The given period represents a nontrivial class in the selection regime

Justification: Write O for the smooth interior of the no-conjugate-points locus. If χ(M)≥0 then GE-S6-empty gives O=∅ (paper/sections/06-conclusion.tex:3–16), so there is no g to consider. Otherwise fix g∈O and a=(z,T) as in GE-D1-orbit. Lift the entire marked base traversal to the universal cover from x and write its endpoint as δx. Since g has no conjugate points, [GE-S5-axis](GE-S5-axis.md) at n=1 gives d(x,δx)=T>0. Thus δ≠1. Take the unoriented class of δ as in GE-D5-class, without extracting a primitive root. This is the marking of paper/sections/05-selection.tex:3–7,14–24 and uses minimization on the cover from paper/sections/04-currents.tex:60–65.

### Step 2: The local section gives a marked witness at every nearby metric

Justification: Use the local section in GE-S5-continue through z, with the direction of z and the hit near T. Its child GE-L5.2 excludes eigenvalue one for this very iterate (paper/sections/05-selection.tex:27–31,97–104). Thus on a relative neighborhood V of g in O there are continuous section points y(h) in the fixed sphere Y=SᵣM and continuous times T(h) with y(g)=radial(g,r)z and T(g)=T. A section in another fixed sphere can be transported once by GE-D2-radial. Shrink V so T(h)>T/2. Put z(h)=radial(r,h)y(h). The hit equation gives φʰ_{T(h)}z(h)=z(h), and the base derivative at zero is the unit vector z(h), so the trajectory is nonstationary. These data define b(h) as a marked orbit with b(g)=a. A power is continued by the prescribed hit, even if an earlier return exists. Only this one local branch is required.

### Step 3: The normalized reference probability is weakly continuous at g

Justification: Use the joint radial-flow clause of [GE-S2-cont](GE-S2-cont.md) and paper/sections/02-preliminaries.tex:4–9. The function
$$
 Z(h,s)=\operatorname{radial}(h,r)\,\varphi^h_{sT(h)}
                (\operatorname{radial}(r,h)y(h)),\qquad (h,s)\in V\times[0,1],
$$
is continuous. Radial rescaling commutes with reversal ι because norms are even. For each continuous real F on Y, GE-D2-ref and GE-D1-sym give, by the change of variable t=sT(h) in paper/sections/01-introduction.tex:154–161,
$$
 \int F\,d\operatorname{referenceOrbit}(r,h,b(h))
 =\int_0^1 \tfrac12\big(F(Z(h,s))+F(\iota_r Z(h,s))\big)\,ds .
$$
The Jacobian T(h) cancels the full positive period in the denominator. For ε>0 the locus where this integrand differs from its value at (g,s) by less than ε is open and contains {g}×[0,1]. Compactness of the interval gives a single neighborhood of g valid for all s, so the integral difference is at most ε. Continuous tests determine weak convergence on the compact sphere. Thus the inverse image of any neighborhood U of the initial law is a neighborhood in V and hence in O. Each h there has the required witness b(h).

## Lean correspondence

Frozen declaration `GrassmannianYangyang.orbitPersistence` in `GrassmannianYangyang.Frozen.Paper.OrbitPersistence`, proved against frozen `GE-S5-continue`, `GE-S5-axis`, and `GE-S2-cont` by `GrassmannianYangyang.Provider.orbitPersistence` in `GrassmannianYangyang.Provider.Paper.OrbitPersistence` (sketch stage; `Frozen/Paper/OrbitPersistence.lean` stays at `by sorry` until children are formalized). Generalization of §5 to all Euler characteristics as in the persistence premise. The nonnegative case is vacuous by GE-S6-empty. Neighborhoods of metrics are relative to the interior.

- Adapt the premise of `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [filled] The empty case, nontrivial marked class and normalization are accounted for above. For the proof graph add GE-S5-axis and GE-S2-cont as proof inputs alongside GE-S6-empty and GE-S5-continue. The axis and continuity inputs already exist. The continuation interface must expose the local section point and marked time as in its Statement.
- [note] Proposed internal GE-S5-referenceLaw in package selection, consumed by GE-S5-move if Step 3 is split out. For any fixed r, relative open V⊆O and family b(h) of marked h-orbits with h↦radial(h,r)b(h).point and h↦b(h).period continuous on V, h↦referenceOrbit(r,h,b(h)) is weakly continuous on V. Statement inputs GE-D2-ref, GE-D2-radial, GE-D1-orbit and GE-D1-region. Proof inputs GE-S2-cont, GE-D1-sym and GE-D1-reverse. This helper takes no orbit existence or selection conclusion as a premise.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md
- 2026-12-14 | reviewer: ctx_7c8a7a6ed6c2 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-orbit-persistence-acceptance.md
