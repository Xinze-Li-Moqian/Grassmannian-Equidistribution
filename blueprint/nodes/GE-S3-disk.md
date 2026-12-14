---
id: GE-S3-disk
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:229-240 · overleaf/sections/02-preliminaries.tex:299-305"
package: density
statement_inputs: [GE-D2-jet, GE-D2-return, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-L2.12]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diskCycle
lean_module: GrassmannianYangyang.Frozen.Paper.DiskCycle
provider_target: GrassmannianYangyang.Provider.diskCycle
provider_module: GrassmannianYangyang.Provider.Paper.DiskCycle
layer: paper
lean_fingerprint: n1:00000000faf94da8
---

# GE-S3-disk: Disk cycles are marked flow returns

## Statement

The area disk return in the jet data gives a positive total period for every local cycle, with derivative representing the transverse flow at that period. Every closing iterate is nondegenerate at the selected generic metric.

For the prime disk return at a generic mark, each closing iterate is nondegenerate and a hyperbolic disk cycle gives a hyperbolic flow orbit.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Choose a common disk for the marked return, compute each cycle's actual sum of hitting times and identify its spectrum at that time. Use the disk's symplecticity and generic simplicity to derive nondegeneracy and the trace criterion.

### Step 1: Every point in a common smaller disk has a regular return germ

Justification: The given symplectic disk-return data include a regular flow box at the mark, smoothness of the disk map and time, the exact hit equation, and preservation of planar area in a germ. The time at zero is the given positive period. Shrink to a neighborhood of zero on which the time is positive and continuous, the disk map differentiable with determinant one, and the hit identity holds in a neighborhood of every point. Shrink further so the flow box can be recentered at each disk point, with slice given by translation of the original slice in the real disk coordinates. This follows by continuity of the original slice and restricting inside the chart domain. The determinant-one condition follows by evaluating the preserved area form on the coordinate basis.

### Step 2: Every closing cycle has the stated positive total time and spectrum

Justification: Consider $n>0$ and $x$ with $F^n(x)=x$ and all the first $n$ points in the smaller disk. Let $z=e.\mathrm{slice}(Lx)$ for the fixed real linear equivalence $L:\mathbb C\to\mathbb R^2$. Concatenate the hit identities using the flow law. The sum $T=\sum_{j<n}\tau(F^jx)$ is positive and closes the orbit of $z$. Because the finitely many initial iterates stay in the disk and are continuous at $x$, the same concatenation holds as a germ at $x$ with continuous total time. In the recentered box at $z$, changing this time to the constant $T$ adjusts only the time coordinate. The projected section germ at $T$ is thus $y\mapsto L(F^n(x+L^{-1}y)-x)$. The derivative at zero is the real conjugate by $L$ of $D(F^n)(x)$. Chart-invariance of multipliers at the closing time and extension of scalars identify the actual flow multipliers with the complex eigenvalues of the latter derivative.

### Step 3: Simplicity excludes degeneracy at the exact closing time

Justification: By the chain rule the cycle derivative is a finite product of the individual area-one derivatives, so its determinant is one. Apply the simple-returns conjunct of the frozen generic jets to the marked orbit with point $z$ and time $T$. This is an eligible marked period even when it is a positive multiple of the prime period. It yields two distinct multipliers. By Step 2 these are eigenvalues of the area-one planar derivative. If one eigenvalue were $1$, the characteristic polynomial with constant term one would force both roots to be $1$, contradicting simplicity. Thus no multiplier at time $T$ equals $1$. This is the nondegeneracy argument in Lemma 2.12 specialized to a disk that already carries the invariant area form.

### Step 4: A strictly large absolute trace gives a hyperbolic marked return

Justification: A real two-by-two matrix of determinant one and trace $s$ has characteristic polynomial $X^2-sX+1$. If $|s|>2$ its discriminant is positive, and neither root is $1$ or $-1$ since these would force trace $2$ or $-2$. The two real roots consequently have modulus different from one. Transfer this property to the multipliers from Step 2 at the same period $T$.

## Lean correspondence

Port the disk shrink and centered cycle in `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Cycles.lean:46–71` and the root argument from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:38–48`. The current target retains the sum of hit times and the full multiplier identity.

## Open issues

- [filled] The nonlinear area germ is already in the disk-return hypothesis. The determinant and simple-spectrum argument uses the jets of the induced marked period directly, since the standalone Lemma 2.12 declaration also takes a transversality hypothesis absent here.

## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
- 2026-12-13 | reviewer: ctx_a8e9ef54f790 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-dynamics-ports-v1.md
- 2026-12-13 | reviewer: ctx_19723b8cbc1c | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v2.md
