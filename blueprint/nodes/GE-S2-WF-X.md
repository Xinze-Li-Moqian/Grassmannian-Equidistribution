---
id: GE-S2-WF-X
kind: step
status: audited
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:281-284 · paper/sections/02-preliminaries.tex:253-257 · paper/sections/03-conjugate-points.tex:144-147"
package: fourier
statement_inputs: [GE-D2-wave, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: [GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic]
lean_target: GrassmannianYangyang.characteristic
lean_module: GrassmannianYangyang.Frozen.Paper.Characteristic
lean_fingerprint: n1:00000000acfc4360
provider_target: GrassmannianYangyang.Provider.characteristic
provider_module: GrassmannianYangyang.Provider.Paper.Characteristic
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-WF-X: Transport characteristic set

## Statement

For the homogeneous analytic vector field equation Xu=0, each analytic wavefront covector annihilates X.

If X is analytic and Xu=0 distributionally, every (z,ξ)∈WF_A(u) satisfies ξ(X_z)=0.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-wave](GE-D2-wave.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Prove the first-order characteristic inclusion directly by constructing a forbidden regular direction (overleaf/sections/02-preliminaries.tex:281–284, paper/sections/02-preliminaries.tex:253–257 and paper/sections/03-conjugate-points.tex:144–147). Rewrite the arguments of `Microlocal.SolvesAnalyticTransport.characteristic` and `Microlocal.inner_eq_zero_of_analytic_vector_field` in the chart.

### Step 1: Localize where the symbol is invertible

Justification: Unpack weak transport as X=∑ aⱼvⱼ on Ω, with analytic scalar coefficients and ∑ aⱼ∂ᵥⱼu=0. Wavefront membership gives p∈Ω and ξ≠0. Suppose ⟨X(p),ξ⟩≠0. Choose a closed ball K about p inside Ω and an open cap around ξ/‖ξ‖ so that s(x,ω)=⟨X(x),ω⟩ stays bounded away from zero on K times the closed cap. On K the coefficients of X/s and their first derivatives have uniform analytic bounds A B^k k! for derivatives of order k by compactness and analyticity. Any smooth extension needed outside Ω is obtained by multiplying the entire equation by one plateau equal to one near K.

### Step 2: Choose a bounded localizing family

Justification: Fix an order m and constant bounding u on tests supported in K by their derivatives through m. For N≥1 put L=N+m. Convolve a fixed smooth inner plateau with L probability mollifiers each of radius δ/L, choosing δ small enough to leave a common neighborhood W of p unchanged at value one and all supports inside K. The resulting b_N have uniform bounds through m by differentiating the plateau, and bounds C(CL)^k through k=L by placing one derivative on each of k separate mollifiers. Thus b_N u are uniformly bounded by Leibniz, supported in K and equal to u on W. Use b₁ also for index zero and one fixed outer test equal to one near K.

### Step 3: Iterate the transposed equation

Justification: For η=rω in the cone, r=‖η‖>0, put e(x)=exp(−ir⟨x,ω⟩). Testing the equation with e b/s gives ir u(e b)=u(e T b), where T b=div(b X/s). Each iterate preserves support inside K. For 0≤j≤L and k≤L−j the sup norm of the k-th derivative of T^j b_N is bounded by C D^j (H L)^(j+k). Indeed choose H above the cutoff constant and 2B. In the Leibniz expansion for a first-order or zeroth-order coefficient, h derivatives on that coefficient cost at most A binom(k,h) B^h h!/(H L)^h ≤ A(B/H)^h relative to the next bound. Sum the geometric series and absorb the fixed number of terms into D.

### Step 4: Obtain the cone bound

Justification: For r≥1 iterate L times. The order-m estimate on e T^L b_N costs at most C(1+r)^m D^L(HL)^L. Dividing by r^L cancels r^m and leaves r^(−N). Since m is fixed, the extra polynomial in N from L=N+m is absorbed into C′(C′(N+1))^N. For r≤1 use the uniform order-m bound directly on the fixed outer test times e. These estimates give the chart Fourier witnesses on the open cone over the cap, contradicting wavefront membership. Hence ⟨X(p),ξ⟩=0.

## Lean correspondence

The provider adapts the direct Fourier estimate from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/VectorField.lean` at `836d63c`. It localizes the weak equation, constructs an inverse symbol on a cone, iterates the transport identity and uses the resulting cutoff sequence to exclude a noncharacteristic covector from the project's analytic wavefront set.

- The original source declarations are `GrassmannianEquidistribution.Microlocal.inner_eq_zero_of_analytic_vector_field` and `GrassmannianEquidistribution.Microlocal.SolvesAnalyticTransport.characteristic`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_40dcd2d61c14 | scope: statement | verdict: pass | campaign/reviews/fourier-wavefront-statement-v1.md
- 2026-12-14 | reviewer: ctx_eab99c189814 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-characteristic-acceptance.md
