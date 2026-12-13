module

public import GrassmannianEquidistribution.Paper.External.AbbondandoloMajer

/-!
# The analytic local stable manifold

A. Abbondandolo and P. Majer, On the global stable manifold,
https://arxiv.org/pdf/math/0506292v2 , pp. 9–10, equation (2),
the definition of the local stable set on p. 9 and Theorem 3.1, p. 10.
Published in Studia Math. 177 (2006), DOI 10.4064/sm177-2-2.

This is the planar case k = ω with stable and unstable axes, max norm,
and all sufficiently small positive closed-ball radii. Only analyticity
of the graph at the center is needed. The inverse function theorem,
adapted norm inequalities, trapping of late marks and passage from the
flow to the section are separate applications in the strict library.
-/

@[expose] public section

open GrassmannianEquidistribution
namespace ExternalInputs

theorem abbondandoloMajer : External.AbbondandoloMajer := by sorry

end ExternalInputs
