# Continuation from a constant patch

The starting point is the uncommitted main-workspace manuscript
`overleaf/sections/04-rigidity.tex`, final part of the proof preceding
“Finding the hyperbolic orbit”. [Proposed text](continuation.tex) gives two
proofs, both implemented here. All arguments concern tests on the whole
unit bundle. The manuscript uses a turn by −t. The Lean code uses a turn
by t, hence the characters of order −(n+1).

## Reproduction

From this checkout run `bash structural/arc-candidates/reproduce.sh`.
The script builds the current statement. It leaves the historical conditional
continuation in the previous snapshot, runs the two standalone proof files in isolation, and
checks eight declarations in the active library. Each standalone proof
imports the circle parametrization and Mathlib only. The standalone
files use overlapping theorem names, so each is checked in its own Lean
invocation. No main proof imports these files. The final Python step
also reads the archived rational version if its graph is available.
[Build output](build.log) and [active module counts](counts.log) record
the targeted run. The build reuses dependencies. It is separate from the
full independent build.

## Mathematical and formal comparison

* [Schwarz.lean](Schwarz.lean) proves the zero-boundary case used by the
  manuscript. In logarithmic angle coordinates, continue by zero under
  the real axis, locally on the zero arc. Clamping the imaginary part
  to be nonnegative gives a globally continuous function equal to the
  zero extension near the arc. Split any straddling rectangle into two
  at height zero. Use
  `Complex.integral_boundary_rect_eq_zero_of_continuousOn_of_differentiableOn`
  and `Complex.isConservativeOn_and_continuousOn_iff_isDifferentiableOn`.
  The identity theorem propagates vanishing to the upper half-plane.
  I found no dedicated Schwarz reflection principle in the pinned
  Mathlib. The Schwarz lemma for disk self-maps has a different hypothesis.
  This proof makes no claim for arbitrary real boundary values.
* [Peak.lean](Peak.lean) uses exponential weights and the maximum modulus
  principle to force vanishing inside a cap. Both prototypes infer
  constancy everywhere on the circle from constancy on an arc for the
  same series and print only standard axioms.
* [The active proof](../../formalization/Grassmannian/Analysis/Fourier/ArcMoments.lean)
  uses the same weight, proves the closed disk identity, then evaluates
  at zero. Since the series starts in degree one, a constant arc forces
  the entire series to vanish. The earlier rational multiplier covers
  the wider class of continuous functions satisfying moment conditions.
  Absolute summability needed here already follows from the test expansion.
  The old conditional `continuation` uses angular vanishing for the constant
  test to recover its exact original conclusion.

| Version | Arc theorem body objects | Bridge body objects |
|---|---:|---:|
| Archived rational multiplier, 0980bccf | 21,027 | 9,533 |
| Reflection prototype | 9,963 | — |
| Exponential prototype | 6,529 | — |
| Exponential, active stronger conclusion | 7,006 | 5,147 |
| Finite rotations, other checkout's reported counts | 4,906 | 5,147 |

These sums of Lean expression objects include generated local theorems.
They exclude statement sizes and library dependencies. Prototype counts
come from the local environment in each file. The active counts use
[CheckRotation.lean](CheckRotation.lean) on compiled modules. The
six modules in that check total 67,677, down from 93,504. Finite
rotations is the smallest reported version for these local metrics.
The exponential proof offers a different short mathematical argument
requiring neither reflection nor a finite covering.

## Provenance

The parallel worktree `manuscript-driven-optimization` supplied the
series-to-disk calculation shared by both prototypes, the stronger
vanishing application, ArcBridge, Propagate, ZeroGerm, Recovery,
ExtendTests, PositivePart, Proposition 4.2 Proof and CheckRotation.
These were read from its live checkout during the experiment. Later
updates there may differ. Its `research/manuscript/C.md` records the
finite rotation measurements. The exponential disk lemma, the
reflection argument and the adaptation of the conditional continuation
are specific to this checkout. The active manuscript was left unchanged.
