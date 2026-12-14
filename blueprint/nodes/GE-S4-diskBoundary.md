---
id: GE-S4-diskBoundary
kind: step
status: statement-frozen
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
---

# GE-S4-diskBoundary: Boundary extension of Poincaré disk isometries

## Statement

Every bijective isometry for the Poincaré distance on the open disk extends uniquely to a homeomorphism of the closed disk preserving the boundary circle. For any group action by these isometries, the extensions and the circle restrictions are compatible group homomorphisms. Permit both orientation types.

Internal child of [GE-S4-hyp](GE-S4-hyp.md) (its sole consumer), split out from Step 4 of its independently passed expansion (campaign/reviews/currents-hyperbolic-model-expansion-v1.md). Variant project: paper §4:9–13 uses the ideal boundary circle without constructing it.

## Conventions

The Poincaré distance on the open unit disk is 2 arsinh(|z−w|/sqrt((1−|z|²)(1−|w|²))), the formula of [GE-S4-disk](GE-S4-disk.md). The closed disk carries the subspace topology of ℂ. Orientation-reversing isometries are included.

## Proof

Outline. Normalize the image of zero by a Möbius map, classify the normalized isometry using Euclidean inner products, and extend the resulting factors to the closed disk. Prove the group laws and compatibility by uniqueness.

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

### Step 2: Recover the Euclidean orthogonal map

Justification: For a distance-preserving permutation $F$ let $a=F(0)$ and $G=m_a\circ F$. Then $G(0)=0$. The function $\rho\mapsto 2\operatorname{arsinh}(\rho/\sqrt{1-\rho^2})$ is strictly increasing for $0\le\rho<1$, giving $|G(z)|=|z|$. The positive denominator in the two-point distance formula is therefore preserved. Injectivity of $\operatorname{arsinh}$ now gives $|G(z)-G(w)|=|z-w|$. The identity $2\langle z,w\rangle=|z|^2+|w|^2-|z-w|^2$ gives preservation of real inner products. Fix $r=1/2$. The vectors $G(r)/r$ and $G(ri)/r$ are orthonormal and hence span the real two-dimensional plane. For every disk point $z$, taking inner products against those two vectors gives coordinates $\operatorname{Re}z$ and $\operatorname{Im}z$, respectively. Thus $G$ agrees on the disk with the orthogonal linear map $L$ carrying $1,i$ to this basis. Both determinants of $L$ are allowed.

### Step 3: Prove existence and uniqueness for each isometry

Justification: The map $A=m_{-a}\circ L$ is a homeomorphism of the closed disk. The equality $G=m_a\circ F$ on the disk gives the required equality of underlying complex values there. Both factors preserve the unit circle in both directions, so $A$ satisfies the boundary equivalence. If two such homeomorphisms extend $F$, they agree on the open disk. This set is dense in the closed disk, as every boundary point is a limit of its inward radial rescalings. The closed disk is Hausdorff, so equality extends to the entire closed disk.

### Step 4: Assemble the compatible actions

Justification: For each group element take the unique extension from Step 3. The identity and the composition of two extensions meet the extension conditions for the identity and the product in the original action, respectively. Indeed, they give the same values on the open disk, and each preserves the boundary circle in both directions. Uniqueness gives the identity and multiplication laws for the closed-disk action. Restrict each homeomorphism to the circle. The boundary equivalence permits restriction of the inverse as well, so the restrictions are homeomorphisms and inherit the group laws. Their underlying complex values agree with the closed-disk action on included boundary points by construction. Any compatible pair of actions has the same closed-disk maps by Step 3 and the same circle maps by equality of their underlying complex values. This proves uniqueness of the pair.

## Lean correspondence

Candidate `GrassmannianYangyang.poincareDiskBoundary` includes the unique extension of each individual bijective Poincaré isometry and the unique compatible pair of closed-disk and circle group actions. Its open and closed disks and boundary circle are subspaces of `ℂ`, and the distance is given explicitly on the open disk.

## Open issues

- [note] Created by the coordinator on the currents lead request msg_174faf662a81; sole consumer GE-S4-hyp.

## Review log
