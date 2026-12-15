# Rotation and propagation in Proposition 4.2

The manuscript inspected was the main workspace's uncommitted
`overleaf/sections/04-rigidity.tex`, especially the proof immediately
preceding “Finding the hyperbolic orbit”. The optional replacement in
[C.tex](C.tex) uses its conventions. No manuscript file was edited.

## Argument and scope

The rotation pairing has absolutely summable coefficients by
`hasSum_dualMode` on the smooth test. The Lean convention composes with
the turn by θ, giving characters of order −(n+1). The manuscript turns
by −θ, giving the positive signs instead. Reversing θ identifies the two.
Neither argument evaluates a distribution at a point. The transport
of support uses the preimage inclusion for the closed support of a
composition with a continuous map.

The closed disk function has a uniformly convergent series by domination
by the summable coefficient norms. It is holomorphic inside by
`Complex.differentiableOn_tsum_of_summable_norm`. For a function equal to a
constant on an open arc, subtract the constant and take the product of
finitely many rotations whose zero arcs cover the circle. The product
vanishes in the disk by `Complex.eqOn_of_eqOn_frontier`. A nonzero analytic
function cannot vanish arbitrarily close to the origin on a punctured
disk. Since rotations preserve radius this rules out a nonzero factor
function. The identity theorem and continuity finish `disk_arc_unique`.

For this application the disk series starts in degree one. Evaluation
at the origin forces the arc constant to vanish. In `propagate` the first
rotation thus gives a zero patch, even for the identity rotation. Flow
and further rotations propagate zero. This avoids the final constant-mode
test and a second use of rotational invariance of Liouville measure.
`recoverPositivePart` still uses positivity-mode reconstruction and reality.
The same smooth-test approximation now proves convergence on the base
and equality on the bundle, the latter via a constant sequence of
probability measures. The caller in `GenericBase.lean` also compiled.

## Alternatives and limitations

* The rational multiplier in `0980bccf` treats the more general continuous
  moment criterion without assuming absolute summability. Its proof and
  former callback interface remain available at that revision. Here the
  actual test expansion supplies absolute summability. No assumption
  was added to Proposition 4.2. Historical scripts targeting the old
  interface belong with that revision.
* Schwarz reflection is mathematically sufficient. A search in the
  pinned mathlib complex analysis sources did not locate a direct
  boundary-arc reflection theorem for this setting. Finite rotations use
  the existing disk maximum theorem and isolated-zero API. A separate
  route through moment conversion or approximation would duplicate the
  available series representation.
* At a homoclinic crossing we retained real Rolle applied to the squared
  modulus. The unordered segment reduces its two orientations to one
  call of `exists_deriv_eq_zero`. Applying real Rolle directly to complex
  functions would fail, as the exponential on a full period shows.
  The manuscript's factorization needs division along an entire axis
  with analytic parameter dependence. The one-variable isolated-zero
  lemma alone does not provide this. The existing repeated-Rolle proof
  already controls all vertical derivatives on a common rectangle.
* `positivePart` still proves the uniform chart bounds needed by
  `clear` but now returns only the distribution, invariance, mode sum
  and local representatives consumed by `analyticRigidity`. It still
  uses the analytic regularity proof. This change gives no new smooth
  support theorem.

## Local measurements

The old data are the `thm` rows of `research/optimized/deps.tsv.gz`
at `0980bccf`. Reproduce the new counts from a built project with
`cd formalization && lake env lean ../research/manuscript/CheckRotation.lean`.
These counts sum `Expr.numObjs` of theorem bodies per module, including
generated lemmas. They omit types and transitive library dependencies.
See the global audit for shared closure sizes.

| Module | Lines before → after | Theorems | Body objects |
|---|---:|---:|---:|
| ArcMoments | 215 → 114 | 19 → 10 | 21,027 → 4,906 |
| ArcBridge | 119 → 76 | 10 → 2 | 9,533 → 5,147 |
| ZeroGerm | 117 → 106 | 5 → 4 | 4,077 → 3,890 |
| Propagate | 156 → 149 | 5 → 7 | 24,676 → 23,834 |
| Recovery | 189 → 148 | 4 → 5 | 25,532 → 18,584 |
| ExtendTests | 96 → 110 | 4 → 6 | 8,659 → 9,216 |
| Total | 892 → 703 | 47 → 34 | 93,504 → 65,577 |

The two shared modules PositivePart and Proof are excluded from these
totals. Together with the changes for analytic regularity they went from
464 to 437 lines. Targeted `lake env lean -o` compilation passed for
all eight modules. The eight declarations printed by CheckRotation
depend only on propext, Classical.choice and Quot.sound. This scoped
axiom check excludes analytic regularity and the global theorem chain.
