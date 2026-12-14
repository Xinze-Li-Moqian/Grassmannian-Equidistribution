---
id: GE-S4-diskGeometry
kind: step
status: audited
source: none
package: currents
statement_inputs: []
proof_inputs: [GE-S4-disk]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.diskGeometry
lean_module: GrassmannianYangyang.Frozen.Paper.DiskGeometry
provider_target: GrassmannianYangyang.Provider.diskGeometry
provider_module: GrassmannianYangyang.Provider.Paper.DiskGeometry
layer: paper
lean_fingerprint: n1:000000000f6a5053
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-diskGeometry: Lines, rays and hyperbolicity of the Poincaré disk

## Statement

On the open unit complex disk let d(x,y) be the Poincaré distance given by the formula of GE-S4-hyp. It is a proper metric inducing the disk topology. For every center a and unit complex number u, t ↦ m_a⁻¹(tanh(t/2)u), where m_a(z)=(z−a)/(1−conj(a)z), is an isometric real line with its center at t=0; this family is jointly continuous and its ordered ideal ends are m_a⁻¹(−u), m_a⁻¹(u). Every ordered pair of distinct points lies on such a line in that order. Every unit-speed ray starting at a is the nonnegative restriction of that formula and is uniquely determined by its ideal end. For every basepoint o and disk points x,y,z, the Gromov product satisfies (x,z)_o ≥ min((x,y)_o,(y,z)_o)−log 64.

## Conventions

The distance is 2 arsinh(|x−y|/sqrt((1−|x|²)(1−|y|²))), the boundary is the unit circle, and the Gromov product is half the sum of the distances from o minus the distance between the points.

## Proof

Outline. Realize the Poincaré distance by transfer from the upper half-plane. Use Möbius transformations to describe its signed lines and rays. Estimate the exponential of the Gromov product directly from the distance formula.

### Step 1: Transfer the proper metric and its topology to the disk

Justification: The Cayley map $zmapsto i(1+z)/(1-z)$ is a homeomorphism of the open disk onto the upper half-plane, with inverse $wmapsto(w-i)/(w+i)$. The denominators are nonzero on those open sets. Its imaginary part is $(1-|z|^2)/|1-z|^2$, and the distance between images of $z,w$ is $2|z-w|/(|1-z||1-w|)$ in the Euclidean plane. Insert those expressions into `UpperHalfPlane.dist_eq` to obtain exactly the frozen distance formula. Thus the pulled-back metric is compatible with the disk topology and is proper by the pinned upper-half-plane instance. Equivalently use `MetricSpace.ofDistTopology` with the pulled-back distance and the open-ball characterization of the same topology. This is the same disk distance as in [GE-S4-disk](GE-S4-disk.md).

### Step 2: Parametrize each signed line and its ideal endpoints

Justification: For $|a|<1$ the fractional-linear maps $m_a$ and $m_{-a}$ are inverses on the closed disk and have no vanishing denominator there. For disk points $x,y$,
[
 |m_a(x)-m_a(y)|=rac{(1-|a|^2)|x-y|}{|1-ar a x|,|1-ar a y|},
 qquad
 1-|m_a(x)|^2=rac{(1-|a|^2)(1-|x|^2)}{|1-ar a x|^2}.
]
Both follow by subtraction and expansion of squared norms. They give the disk and circle mapping properties and show that the two-point distance is invariant. The line $m_{-a}(	anh(t/2)u)$ starts at $a$ and is jointly continuous in $a,u,t$. On the diameter, use the subtraction identity for $	anh$ and $1-	anh^2 q=cosh(q)^{-2}$ to get $d(	anh(s/2)u,	anh(t/2)u)=|t-s|$. Möbius invariance gives the identity for the displayed line. The limits at signed infinity follow from the limits of $	anh$ and continuity of $m_{-a}$ on the closed disk. To pass through $y
e a$ after time zero use the direction $m_a(y)/|m_a(y)|$ and time $2operatorname{artanh}|m_a(y)|>0$.

### Step 3: Identify all based rays by their directions and ends

Justification: Move a based ray's starting point to zero by $m_a$. Its unit-speed distance from zero forces the radius at time $t$ to be $	anh(t/2)$. For two positive times its exact distance gives equality in the Euclidean reverse triangle inequality, by comparison with the radial formula in Step 2. Equality for two nonzero complex vectors implies they are positive multiples of each other, so the normalized value at time one is the single direction of the entire ray. This also proves uniqueness of the direction. Its ideal end is $m_{-a}(u)$. If the limit is given as $b$, uniqueness of limits gives $u=m_a(b)$. Substitution gives the frozen explicit formula for that ray.

### Step 4: Verify the Gromov-product constant

Justification: First take the base point to be zero. Write $A_x=1-|x|^2$, $r_x=1-|x|$, $u_{xy}=|x-y|$ and $m_{xy}=max(u_{xy},r_x,r_y)$. Using the distance formula and $d(0,x)=2operatorname{artanh}|x|$ gives
[
 exp(-(x,y)_0)=
 rac{u_{xy}+sqrt{u_{xy}^2+A_xA_y}}{(1+|x|)(1+|y|)}.
]
The denominator lies between one and four. The numerator is at most $4m_{xy}$, since $A_xle2r_x$ and $sqrt{u^2+v^2}le u+v$ for nonnegative $u,v$. It is at least $m_{xy}/2$. Indeed it is at least $u_{xy}$ and $sqrt{r_xr_y}$. If the smaller of $r_x,r_y$ is at least half the larger, the square root bounds half the larger. In the complementary case $u_{xy}ge |r_x-r_y|$ bounds half the larger. Consequently $m_{xy}/8leexp(-(x,y)_0)le4m_{xy}$. The triangle inequality in the Euclidean plane and the definition of $m$ give $m_{xz}le2max(m_{xy},m_{yz})$. Applying the two-sided estimate yields $exp(-(x,z)_0)le64max(exp(-(x,y)_0),exp(-(y,z)_0))$. Taking logarithms proves the required inequality at zero. Moving any other base point to zero by its disk Möbius isometry preserves all the distances in the Gromov product and gives the same constant.

## Lean correspondence

The candidate fixes the Poincaré distance explicitly and gives a proper metric structure compatible with the original disk topology. It uses one continuous family on the product of disk centers, circle directions and signed time. The ray clause identifies the direction uniquely and gives its formula from the ideal end. It states the Gromov-product inequality with the same sign convention as GE-X-morseTracking.

The provider transports the proper upper-half-plane metric through the Cayley homeomorphism. The Möbius norm identities give invariance of the explicit distance and classify signed lines and based rays. The exponentiated product estimate proves the four-point bound at zero, then Möbius invariance moves the base point to zero.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_852d9d991ad9 | scope: acceptance | verdict: pass | campaign/reviews/currents-disk-geometry-acceptance-v1.md
