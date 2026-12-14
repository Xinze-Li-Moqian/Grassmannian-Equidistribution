---
id: GE-S2-abel
kind: step
status: audited
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-233 · paper/sections/03-conjugate-points.tex:22-32"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D1-metric, GE-D1-sphere, GE-D1-liouville]
proof_inputs: [GE-S2-disint, GE-D1-area, GE-D1-base, GE-D1-normal, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.abel
lean_module: GrassmannianYangyang.Frozen.Paper.Abel
lean_fingerprint: n1:00000000f0040484
provider_target: GrassmannianYangyang.Provider.abel
provider_module: GrassmannianYangyang.Provider.Paper.Abel
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-abel: Abel integral and limit

## Statement

For each probability conditional and 0<r<1 sum the geometric series under the integral. Rapid decay on tests yields distributional convergence as r tends up to one.

For every r∈(0,1), F_r=∫(1+r e^{i(θ−φ)})/(1−r e^{i(θ−φ)})dμ_x(φ) almost everywhere and F_r→F distributionally as r↑1.

## Conventions

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Sum the angular kernel first and test on the whole bundle second (paper/sections/03-conjugate-points.tex:22–32 and overleaf/sections/02-preliminaries.tex:222–233). Adapt `angular_abel_eq`, `angular_abel_pairing`, `angular_abel_limit` and `Surface.angular_abel_limit`, restoring the constant mode in the bundle formula.

### Step 1: Evaluate the kernel for any circle probability

Justification: For fixed 0<r<1 put z=r exp(i(θ−φ)). The identity (1+z)/(1−z)=1+2∑_{j≥1}zʲ follows from the geometric series. The bound 2rʲ is summable independently of θ,φ. Integrate termwise against ν. The constant integrates to one and the jth term is twice (r exp(iθ))ʲ times the moment ∫exp(−ijφ)dν. This proves the first clause at every θ, with j=k+1.

### Step 2: Match each global pairing with the opposite test degree

Justification: Apply [GE-S2-disint](GE-S2-disint.md) to μ and use normalized Haar measure dθ/(2π) for the conditional direction of m_g. At almost every x the density for mode j at θ is ∫exp(ij(θ−φ)) dμₓ(φ). The angle character is measurable and bounded by one, so the kernel integrals are measurable and Fubini applies to each bounded test f. Integrate against f(x,θ) in θ first and substitute t=θ−φ. The inner integral is exactly dualMode(j,f)(x,φ). Integration in φ and x therefore gives μⱼ(f). The calculation is independent of the choice of angular origin.

### Step 3: Take the one-sided limit against smooth tests

Justification: For fixed r the density sum times f is dominated by ‖f‖∞ times 1+2r/(1−r), so the function pairing is m_g(f)+2∑_{j≥1}rʲμⱼ(f). Two integrations by parts in the Haar integral for dualMode give |μⱼ(f)|≤‖V²f‖∞/j² since the test is smooth on the compact unit bundle. This second majorant is independent of r. Dominated convergence for counting measure gives the unweighted series as r tends to one from below. Its partial sums are exactly those in the assumed Series predicate, so uniqueness of the limit identifies the result with F(f).

## Lean correspondence

- `GrassmannianYangyang.Provider.abel` splits the constant term from `GrassmannianEquidistribution.hasSum_herglotz` for the pointwise probability formula.
- The pairing proof adapts `GrassmannianEquidistribution.SmoothMetric.pairing_modeDensity`. It applies [GE-S2-disint](GE-S2-disint.md) and identifies its witness with the kernel used in the mode densities by uniqueness of disintegration. It then pairs the Fourier character using Haar rotation on each fiber.
- The radial integration proof adapts the geometric domination argument of `GrassmannianEquidistribution.angular_abel_pairing`. It retains the constant Liouville pairing and applies `Complex.tendsto_tsum_powerSeries_nhdsWithin_lt` to the convergent partial sums in the frozen hypothesis.

## Open issues

- [note] Step 3 uses Abel's limit theorem on the convergent test-pairing partial sums supplied by the statement. This yields the stated limit directly.


## Review log
- 2026-12-13 | reviewer: ctx_5dd555bf6c72 | scope: statement | verdict: pass | campaign/reviews/fourier-positive-statement-v1.md
- 2026-12-14 | reviewer: ctx_bc5a13626bbc | scope: acceptance | verdict: pass | campaign/reviews/fourier-abel-acceptance-v1.md
