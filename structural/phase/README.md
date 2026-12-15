# Real finite jets for manuscript Section 4

This isolated prototype starts at the normalized angular phase in the current manuscript. The original proof extends the local inverse and a Taylor polynomial in the cutoff variables to a complex disk, then bounds the highest derivative by Cauchy's estimate. Here a real analytic inverse with parameters and a weighted bilinear estimate suffice. The complete mathematical statement and proof are in [phase.tex](phase.tex).

## Endpoints after the first prototype

[Substitution.lean](Substitution.lean) now proves the integral estimate on the original angular interval, including strict increase, injectivity, matching analytic germs, zero extension, compact support, the Jacobian identity and change of variables. Its theorem phase_integral uses a positive angular derivative on the compact parameter region and an interior compact set containing the nonzero amplitude in the interval. [Summation.lean](Summation.lean) proves absolute convergence and the bound 2M/(1+r)^(n+1) from the individual bounds M/(k+1+r)^(n+2) by a telescoping comparison. Neither result presupposes a Fourier summation rule for a distribution on the surface.

Run python3 structural/phase/substitution.py for all five modules. See [full-check.log](full-check.log) and [the substitution proof](substitution.tex). The two-module comparison below records the earlier measurement separately.

[Integrated.lean](Integrated.lean) now combines the original one-dimensional integral, the measurable coefficient bound, base integration and the summation comparison. The parameter may include the base variable and normalized frequencies. For a finite base measure μ and coefficient bound A, its conclusion is absolute summability and a norm bound 2μ(X)AH/(1+r)^(n+1) with derivative order n+2. H includes the compact phase image measure. The inputs include integrability of each base mode. There is no exchange of a distribution and a conditionally convergent series.

| Module | Lines | Proof objects | Theorem type objects |
|---|---:|---:|---:|
| Phase and Decay | 333 | 48,933 | 5,601 |
| Substitution | 206 | 16,022 | 2,716 |
| Summation | 46 | 5,653 | 331 |
| Integrated | 66 | 3,725 | 856 |
| Total | 651 | 74,333 | 9,504 |

The total is 33,939 bytes, 30 theorem declarations and 1,284 other body objects. Against the five older modules this is one additional line and 1,099 additional proof objects. The two endpoints have different downstream uses. The direct route could still save a much larger pullback argument after the surface application is proved.

## Initial formal result

* [Phase.lean](Phase.lean) constructs a joint inverse germ of the map sending (parameter, angle) to (parameter, phase). The only condition on the angular derivative is nonvanishing. Compactness furnishes the same derivative constants for every point of the parameter set. The derivative of the last component of the inverse in the last coordinate is the signed Jacobian. The estimate holds for arbitrary smooth complex cutoffs on a real Banach space in universe zero.
* The ordinary Mathlib bound for a composition introduces a factorial on top of the derivative scale. That would spoil the desired estimate. Instead, differentiate the composition once. Its derivative pairs the analytic differential of the inner map with the composition of the outer differential and the inner map. At fixed scale D at least the derivative order, all further analytic factors obey a geometric Leibniz bound. Strong induction allows the target to change to a space of linear maps at each step. This gives M(2CD)^n. Specializing D to the cutoff scale D₀n and using the exponential series gives precisely factorial growth.
* [Decay.lean](Decay.lean) gives the Fourier endpoint for the reparametrized amplitude using Mathlib's Real.fourier_iteratedDeriv. With the convention used by Mathlib, evaluate the transform at −λ/(2π). The bound on the right is 2CM(2CDe)^n n! times the length of the support. No supplied estimate on derivatives of the transformed amplitude is required. Its germ formula is an explicit hypothesis at every point of its support.
* Both public endpoints use only propext, Classical.choice and Quot.sound. Their sole project import is Grassmannian.Analysis.Analytic.DerivativeBounds. The private geometric majorant is shared mathematically with WeightedLeibniz, and reproduced here so the prototype does not import that module.

## Reproduction

From this checkout, with dependencies and the reference modules built, run `python3 structural/phase/check.py`. This compiles both files into a new temporary directory under LEAN_NUM_THREADS=2 in separate sequential Lean invocations and runs [Check.lean](Check.lean). The latter uses the same expression object count as formalization/tools/Graph.lean and includes generated declarations. It imports the reference implementation solely for measurement. The prototype has no dependence on that comparison file. Run `pdflatex -halt-on-error phase.tex` from this directory to typeset the two-page argument.

## Module measurements

| Module | Lines | Bytes | Theorems | Proof objects | Theorem type objects | Other body objects |
|---|---:|---:|---:|---:|---:|---:|
| Phase | 270 | 15007 | 10 | 42781 | 4442 | 796 |
| Decay | 63 | 3532 | 2 | 6152 | 1159 | 0 |
| Prototype | 333 | 18539 | 12 | 48933 | 5601 | 796 |
| Symbol | 118 | 5994 | 4 | 11488 | 1471 | 0 |
| PhaseDirection | 154 | 7636 | 7 | 19277 | 2577 | 498 |
| WeightedLeibniz | 150 | 7708 | 12 | 16032 | 3299 | 271 |
| PhaseIntegral | 143 | 7644 | 6 | 12814 | 2394 | 293 |
| NonstationaryPhase | 85 | 4495 | 3 | 13623 | 1771 | 0 |
| Five reference modules | 650 | 33477 | 32 | 73234 | 11512 | 1062 |

A sequential check took 6.95 s for Phase and 6.35 s for Decay with a peak individual child RSS of 1,962,950,656 bytes on Darwin. Timing includes Lake startup and olean output. The table counts module contents and excludes imports, the measurement tool and documentation. In particular the five reference modules support substantially more general results, and Symbol and WeightedLeibniz have other applications. The raw differences of 317 lines and 24,301 proof objects do **not** measure a verified saving in any principal theorem. Even excluding only Symbol leaves 61,746 reference proof objects. The unmatched obligations below could readily exhaust that difference.

## Remaining obligations and comparison

1. The manuscript fixes a sign by choosing a time for each transverse direction. For each of the three times take the compact closure of its normalized frequency set paired with its compact angular box. Maximize the three resulting constants. Verify the derivative sign up to the boundary and map the smaller cutoff support strictly into each box. The prototype accepts this analytic data abstractly.
2. Strict monotonicity is used on one convex interval. A nonvanishing partial derivative on disjoint intervals by itself would not justify a single inverse. This step is now checked in the substitution module.
3. On the original distribution establish the transverse flow-box pairing, normalized product cutoffs and transport to angular coordinates. Supply the base integrability and identify the resulting Fourier expression with the sum bounded by integrated_modes. Connect its decay to local Fourier inversion and analytic representatives. Uniform chart densities and parameter bounds remain necessary.
4. The reference NonstationaryPhase accepts an arbitrary analytic change of coordinates between equal-dimensional spaces and a separating frequency inequality. It constructs cutoffs, handles low frequencies, controls any fixed surplus order, and supplies the estimate consumed by the existing pullback theorem. The new angular result gives none of these general conclusions automatically. Its natural application bypasses that pullback by working directly with the manuscript's scalar phase. Replacing the original generic lemma in isolation would require a different proof architecture downstream.
