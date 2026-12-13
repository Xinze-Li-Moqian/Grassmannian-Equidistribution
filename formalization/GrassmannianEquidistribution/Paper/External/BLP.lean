module

public import GrassmannianEquidistribution.Paper.Definitions.Fourier.Transport
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Index
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville

/-!
# Distributional results used in `lem:positive-modes` and `thm:singular-support`

J. Bohr, T. Lefeuvre and G. P. Paternain, *Invariant distributions and
the transport twistor space of closed surfaces*, arXiv:2301.07391v3,
https://arxiv.org/pdf/2301.07391v3 . Closed oriented Riemannian surfaces.

* §2.1.2, p. 8, (2.4) and the paragraph after (2.5), smooth projections
  and the Fourier expansion of a distribution evaluated on a test.
* Definition 2.3 and (2.8), p. 9, and their use for distributions in
  (4.1), p. 16. We only need the unattenuated invariant case of (4.1)
  with smooth modes 0, −1 and 1. The signs are those of (2.1)–(2.2), p. 7.
* Corollary 4.2, p. 17, for modes 0 and 1.

We pair bilinearly, so the test for mode k has degree −k. Densities are
expressed relative to Liouville probability throughout. Multiplication of
the reference density by a constant does not affect the differential
operators. The proof that the probability is invariant is separate.
-/

@[expose] public section

open MeasureTheory Filter TopologicalSpace
open Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open SmoothMetric
local notation "IB" => 𝓘(ℝ, B)
open Finset Surface

namespace External

variable (B M) in
def BLPSmoothProjection : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (f : g.Sphere → ℂ) (k : ℤ), SmoothTest o f → SmoothTest o (dualMode o k f)

variable (B M) in
def BLPExpansion : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ u : (g.Sphere → ℂ) → ℂ, IsDistribution o u →
      ∀ f, SmoothTest o f →
        Tendsto (fun n : ℕ ↦ u (dualMode o 0 f) + ∑ k ∈ range n,
          (u (dualMode o ((k : ℤ) + 1) f) + u (dualMode o (-((k : ℤ) + 1)) f)))
          atTop (𝓝 (u f))

variable (B M) in
def BLPSzego : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (u : (g.Sphere → ℂ) → ℂ) (a b c : g.Sphere → ℂ),
      IsDistribution o u → WeakFirstIntegral o u →
      SmoothTest o a → SmoothTest o b → SmoothTest o c →
      HasMode o u 0 (functionPairing g.liouville a) →
      HasMode o u (-1) (functionPairing g.liouville b) →
      HasMode o u 1 (functionPairing g.liouville c) →
      ∃ S, IsSzego o u S ∧
      ∀ f, SmoothTest o f → -S (flowDerivative f) =
        functionPairing g.liouville
          (fun z ↦ (flowDerivative a z + Complex.I * horizontalDerivative o a z) / 2 -
                   (flowDerivative b z - Complex.I * horizontalDerivative o b z) / 2) f

variable (B M) in
def BLPSingularSupport : Prop :=
  ∀ (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation IB M (Fin 2)),
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (u : (g.Sphere → ℂ) → ℂ) (a b : g.Sphere → ℂ),
      IsDistribution o u → WeakFirstIntegral o u → SmoothTest o a → SmoothTest o b →
      HasMode o u 0 (functionPairing g.liouville a) →
      HasMode o u 1 (functionPairing g.liouville b) →
      let S := singularSupport o g.liouville u
      IsClosed S ∧ (∀ (t : ℝ) (z : g.Sphere), g.flow t z ∈ S ↔ z ∈ S) ∧
        ∀ z ∈ S, ¬g.conjugateDirection z

end External
end GrassmannianEquidistribution
