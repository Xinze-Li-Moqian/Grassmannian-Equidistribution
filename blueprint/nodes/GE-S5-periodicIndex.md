---
id: GE-S5-periodicIndex
kind: step
status: audited
source: "Periodic index argument · paper/sections/05-selection.tex:62–95"
package: geodesics
statement_inputs: [GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base, GE-D1-region, GE-D5-class]
proof_inputs: [GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.periodicIndex
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicIndex
lean_fingerprint: n1:0000000091f2c171
provider_target: GrassmannianYangyang.Provider.periodicIndex
provider_module: GrassmannianYangyang.Provider.Paper.PeriodicIndex
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-periodicIndex: Length second variation for a periodic normal field

## Statement

For every smooth metric h with NoConjugatePoints h and every γ:MarkedOrbit h, take σ∈{−1,1}, a smooth parallel unit normal N along c and any smooth real function y on ℝ. Assume for all real t that N(t+T)=σN(t) and y(t+T)=σy(t). Then

I = ∫₀ᵀ ((y′(t))² − K_h(c(t)) y(t)²) dt ≥ 0.

The length of the periodic loop t↦exp^h_{c(t)}(s y(t)N(t)) on [0,T] has the expansion T + s² I/2 + o(s²) as real s→0.

## Conventions

Work on a closed connected smooth surface of arbitrary Euler characteristic, without an orientation choice. For a marked unit orbit γ write T=γ.period>0 and c(t)=π(φ_t γ.point). A smooth parallel unit normal N is a section t↦N(t)∈T_{c(t)}M whose total-space map is C∞, with DₜN=0, ⟨N,c′⟩=0 and ⟨N,N⟩=1 at every real time. Compare values at t+T and t by transport along the equality c(t+T)=c(t). Use K=scalarCurvature/2. Here h is the metric throughout, including in the connection and exponential. Length means the real integral of speed. Any smooth periodic normal field has this form by projecting onto N. The test field need not be Jacobi, compactly supported or zero at the seam. No hypothesis on the monodromy being nontrivial is needed.

## Proof

Outline. Compute length directly along radial geodesics, then use the marked minimization theorem (paper/sections/05-selection.tex:9–25,89–94).

### Step 1: Build a smooth variation through loops

Justification: Put J=yN. Its two signs cancel under t↦t+T, so J is periodic as a field. The exponential is smooth near the zero section. By compactness of [0,T] the map α(s,t)=exp^h_{c(t)}(sJ(t)) is jointly smooth on a common strip about s=0 and T-periodic in t. Write V=∂ₜα and W=∂ₛα. Since ‖V(0,t)‖=1, after shrinking the strip ‖V‖≥1/2 uniformly. In particular speed has two continuous s derivatives there and the second derivative is uniformly continuous on a smaller closed strip.

### Step 2: Compute the speed derivatives with the curvature sign

Justification: For each t the s-curve is an affinely parametrized geodesic, hence DₛW=0. Torsion freeness gives DₛV=DₜW and varying these radial geodesics gives Dₛ²V=−R(V,W)W with ⟨R(V,W)W,V⟩=K_h(‖V‖²‖W‖²−⟨V,W⟩²). At s=0 we have V=c′, W=yN, DₛV=y′N. For e=⟨V,V⟩/2 this gives eₛ=0 and eₛₛ=(y′)²−K_h y² at zero. Since speed is √(2e) with value one and vanishing first derivative, its second derivative at zero is eₛₛ. This calculation also holds at zeros of J.

### Step 3: Integrate the expansion uniformly

Justification: Taylor's formula with integral remainder bounds the absolute speed error after the quadratic term by s²/2 times the supremum of |∂ₛ²‖V(r,t)‖−∂ₛ²‖V(0,t)‖| over |r|≤|s| and 0≤t≤T. This supremum tends to zero. Integrating on the fixed interval gives the claimed real length expansion with the factor 1/2.

### Step 4: Retain the same deck transformation when the base point moves

Justification: Choose the universal cover based at c(0), lift the initial traversal r↦c(Tr) on [0,1], and let δ carry its initial lift to its terminal lift. Thus γ represents δ. Lift the rectangle (u,r)↦α(us,Tr) from this initial edge by covering homotopy lifting. The terminal and initial edges in u project to the same path. Applying δ to the initial edge gives the terminal edge by uniqueness of path lifting. Hence r↦α(s,Tr) has exactly the required monodromy, even when the base point moves.

### Step 5: Apply minimality and take the quadratic limit

Justification: This competitor is smooth, hence piecewise C¹. Apply [GE-L5.1](GE-L5.1.md) at h, γ, δ to bound its length below by T. The path length on [0,1] is the extended nonnegative real of the finite speed integral on [0,T] by the substitution t=Tr, so the inequality holds in ℝ. Subtract T and divide by s²/2 for small nonzero s. The limit is I, proving I≥0.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.periodicIndex` proves the frozen inequality. Compactness supplies an everywhere-defined exponential variation. The transported signs cancel in its tangent input, so each varied curve is a loop. The monodromy is locally constant in the variation parameter by covering homotopy lifting, allowing `GrassmannianYangyang.minimizingPeriod` to give a local length minimum after rescaling to [0,1].

The provider uses TauCeti's moving-endpoint second variation of length and the nonnegativity of the normal index at a local minimum. The test field is orthogonal to the unit velocity, so its normal projection is the field itself. The scalar formula follows from the covariant derivative of yN and the surface curvature tensor with Gaussian curvature equal to half the scalar curvature. The frozen conclusion is the nonnegativity of the real interval integral.

## Open issues

## Review log
- 2026-12-14 | reviewer: ctx_f5ace7c946d1 | scope: statement | verdict: pass | campaign/reviews/geodesics-periodic-statement-v1.md
- 2026-12-14 | reviewer: ctx_6d7a44327257 | scope: expansion | verdict: pass | campaign/reviews/geodesics-periodic-children-expansion-v1.md
- 2026-12-14 | reviewer: ctx_2d9ff44d6395 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-periodic-index-acceptance-v1.md
