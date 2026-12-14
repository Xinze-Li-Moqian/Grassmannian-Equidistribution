---
id: GE-S6-convex
kind: step
status: audited
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:79-88"
package: special
statement_inputs: [GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitBlocks
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitBlocks
lean_fingerprint: n1:00000000b4ca8332
provider_target: GrassmannianYangyang.Provider.orbitBlocks
provider_module: GrassmannianYangyang.Provider.Paper.OrbitBlocks
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S6-convex: Equally weighted orbit blocks

## Statement

For any finite list of continuous tests on the compact quotient, invariance and finite convex approximation give a mean of k≥3 length-L time averages, allowing repetitions, within any prescribed positive tolerance.

For each L>0 and ε>0 one can choose k≥3 and k points with the mean of the L-time averages within ε of the invariant integral for each test.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Approximate the vector of integrals by rounding the masses of a finite partition. This gives equal weights for a common list of points, as required by paper/sections/06-conclusion.tex:79–88.

### Step 1: Integrate the block averages

Justification: For $i∈\mathrm{Fin}(n)$ let $A_i(x)=L^{-1}∫_0^L f_i(ψ_t x)\,dt$. The integrands are jointly continuous on a compact product, hence bounded and uniformly continuous. Integration gives continuous $A_i$ with $|A_i|≤‖f_i‖_∞$. Fubini and the map identity at each time give
$$
 ∫ A_i\,dν=L^{-1}∫_0^L ∫ f_i\,d((ψ_t)_*ν)\,dt=∫ f_i\,dν.
$$
Here $L>0$ justifies cancellation and the interval integral uses the forward interval.

### Step 2: Choose one finite partition for all coordinates

Justification: Cover the space by open sets on each of which every $A_i$ oscillates by less than $ε/3$, using the finite intersection of the inverse images of radius $ε/6$ intervals about the values at the center. Take a finite subcover and subtract earlier opens to get disjoint Borel pieces. Discard empty pieces and choose a representative $x_j$ in each remaining piece $E_j$. There is at least one piece because $ν$ is a probability. Their real masses $p_j$ sum to one. Integrating the oscillation bound shows that $∑_j p_j A_i(x_j)$ differs from the desired integral by at most $ε/3$ simultaneously for all $i$.

### Step 3: Replace masses by integer repetitions

Justification: With $m$ pieces and $B=1+∑_i‖f_i‖_∞$, take $k≥3$ so large that $2mB/k<ε/3$. Start with counts $⌊kp_j⌋$ and add all remaining counts to the first piece. They are nonnegative, sum to $k$ and their proportions differ from $p_j$ in total absolute error at most $2m/k$, since each rounding loss is below $1/k$. List $x_j$ on consecutive blocks of those sizes in $\mathrm{Fin}(k)$. The new average differs from the convex combination by at most $2mB/k$. The triangle inequality gives the strict required error, including the vacuous empty test list.

## Lean correspondence

`GrassmannianYangyang.Provider.orbitBlocks` proves continuity of each block average and uses interval Fubini and invariance to identify its integral. The vector of block averages has its mean in the closed convex hull of its range. Finite convex combinations approximate that mean, then the provider rounds the weights up to integer counts, normalizes by their sum, and lists the repeated points using a finite sigma type. The total count is at least the rounding scale, so it can be chosen at least three. The rounding error tends to zero simultaneously in the norm of the finite product.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
- 2026-12-14 | reviewer: ctx_caba422cdd1a | scope: acceptance | verdict: pass | campaign/reviews/lead-3-orbit-blocks-acceptance.md
