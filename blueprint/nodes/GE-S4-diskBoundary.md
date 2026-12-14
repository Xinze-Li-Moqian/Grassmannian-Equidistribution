---
id: GE-S4-diskBoundary
kind: step
status: audited
source: none
package: currents
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.poincareDiskBoundary
lean_module: GrassmannianYangyang.Frozen.Paper.PoincareDiskBoundary
lean_fingerprint: n1:00000000bcdf0710
provider_target: GrassmannianYangyang.Provider.poincareDiskBoundary
provider_module: GrassmannianYangyang.Provider.Paper.PoincareDiskBoundary
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-diskBoundary: Boundary extension of Poincaré disk isometries

## Statement

Every bijective isometry for the Poincaré distance on the open disk extends uniquely to a homeomorphism of the closed disk preserving the boundary circle. For any group action by these isometries, the extensions and the circle restrictions are compatible group homomorphisms. Permit both orientation types.

Internal child of [GE-S4-hyp](GE-S4-hyp.md) (its sole consumer), split out from Step 4 of its independently passed expansion (campaign/reviews/currents-hyperbolic-model-expansion-v1.md). Variant project: paper §4:9–13 uses the ideal boundary circle without constructing it.

## Conventions

The Poincaré distance on the open unit disk is 2 arsinh(|z−w|/sqrt((1−|z|²)(1−|w|²))), the formula of [GE-S4-disk](GE-S4-disk.md). The closed disk carries the subspace topology of ℂ. Orientation-reversing isometries are included.

## Proof

Outline. Normalize the image of zero by a Möbius map. The normalized map preserves the Euclidean distance, so it and its inverse extend by uniform continuity to the closed disk. Prove the group laws and compatibility by uniqueness.

### Step 1: Extend the Möbius maps and check the distance formula directly

Justification: For $|a|<1$ and $|z|\le 1$, the denominator of $m_a(z)=(z-a)/(1-\bar a z)$ is nonzero because $|\bar a z|\le |a|<1$. The identity
\[
1-|m_a(z)|^2=\frac{(1-|a|^2)(1-|z|^2)}{|1-\bar a z|^2}
\]
shows preservation of the closed disk, the open disk and the unit circle. Substitution gives inverse $m_{-a}$, and both formulas are continuous on the closed disk. In the open disk the difference identity
\[
m_a(z)-m_a(w)=\frac{(1-|a|^2)(z-w)}{(1-\bar a z)(1-\bar a w)}
\]
shows that the factor multiplying the numerator norm in the frozen distance formula also multiplies its denominator. Thus $m_a$ preserves that distance directly.

### Step 2: Recover the Euclidean distance and the radius

Justification: For a distance-preserving permutation $F$ let $a=F(0)$ and $G=m_a\circ F$. Then $G(0)=0$. The formula for the distance to zero and injectivity of $\operatorname{arsinh}$ give equality of the ratios $\rho/\sqrt{1-\rho^2}$ at the two radii. Squaring and clearing the positive denominators gives equality of their squares, hence $|G(z)|=|z|$. The denominator in the two-point distance formula is therefore preserved. Injectivity of $\operatorname{arsinh}$ now gives $|G(z)-G(w)|=|z-w|$. The inverse of $G$ is a Euclidean isometry as well. This argument applies to both orientation types.

### Step 3: Prove existence and uniqueness for each isometry

Justification: The open disk embeds isometrically with dense image in the closed disk, as every boundary point is a limit of its inward radial rescalings. The closed disk is complete as a closed subset of the Euclidean plane. Extend $G$ and its inverse by uniform continuity into the closed disk. The two continuous composites equal the identity on the dense open disk, so they equal the identity throughout the closed disk. The extension $K$ is therefore a homeomorphism. The identity $|K(z)|=|z|$ also extends by continuity to the whole closed disk. The homeomorphism $A=m_{-a}\circ K$ agrees with $F$ on the open disk, and both factors preserve the boundary in both directions, giving the stated equivalence. Any two continuous extensions agree on the closed disk by density and the Hausdorff property.

### Step 4: Assemble the compatible actions

Justification: For each group element take the unique extension from Step 3. The identity and the composition of two extensions meet the extension conditions for the identity and the product in the original action, respectively. Indeed, they give the same values on the open disk, and each preserves the boundary circle in both directions. Uniqueness gives the identity and multiplication laws for the closed-disk action. Restrict each homeomorphism to the circle. The boundary equivalence permits restriction of the inverse as well, so the restrictions are homeomorphisms and inherit the group laws. Their underlying complex values agree with the closed-disk action on included boundary points by construction. Any compatible pair of actions has the same closed-disk maps by Step 3 and the same circle maps by equality of their underlying complex values. This proves uniqueness of the pair.

## Lean correspondence

`GrassmannianYangyang.poincareDiskBoundary` includes the unique extension of each individual bijective Poincaré isometry and the unique compatible pair of closed-disk and circle group actions. Its open and closed disks and boundary circle are subspaces of `ℂ`, and the distance is given explicitly on the open disk. The provider `GrassmannianYangyang.Provider.poincareDiskBoundary` uses Mathlib's uniform extension from dense subspaces for the normalized Euclidean isometry and its inverse.

## Open issues

- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.

## Review log

- 2026-12-14 | reviewer: ctx_508d9bdbe1d6 | scope: acceptance | verdict: pass | campaign/reviews/currents-definitions-boundary-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_57943116ca52 | scope: statement | verdict: pass | campaign/reviews/currents-disk-limits-and-boundary-statement-v1.md
