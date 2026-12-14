# Jacobi statement frontier

Jacobi lead, Codex `gpt-6.2-sol`, high. Main checkout on `formalize-thm11`.
Source Task `task_4932eea95e05`, Dispatch `ctx_ecf3b2e00f26`. The paper
coordinator Run is `run_cef001381d97` as verified with Orca `worker-show`
for the source Dispatch. The Jacobi lead Run is `run_ddd112c20fc9`.
All the node interfaces below are v1. The nine source nodes advanced to
`statement-specified` during preparation. The text below records statement
scope, proposed dependency corrections, and refinements for those statements.

## Earliest freeze candidates

**GE-D2-index** (paper §2 lines 40–50, Overleaf §2 lines 64–88). Suggested
Statement: For a metric \(g\), a unit direction \(z\) and a real smooth compactly
supported function \(b\), let \(\gamma_z(t)=\pi(\varphi_t^g z)\) and
\(I_{g,z}(b,b)=\int_{\mathbb R}((b')^2-(K_g\circ\gamma_z)b^2)\,dt\).
A direction has a negative compact test if some such \(b\) has
\(I_{g,z}(b,b)<0\). Suggested Conventions: use Lebesgue measure, the full real
parameter line, the parallel unit normal along that line, and Gaussian
curvature equal to half scalar curvature. A closed orbit still uses the real
parameter line, and the surface can be nonorientable.

Freeze a single real-valued diagonal index function, reusing
`GrassmannianEquidistribution.SmoothMetric.normalIndex` from
`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30`.
The definition uses the flow, the base projection and curvature. Consumers can
state strict negativity by quantifying a real smooth compact test. Remove
GE-D1-jacobi from `statement_inputs` because the index formula and its sign
contain no conjugacy predicate. Keep GE-D1-jacobi for GE-S2-segment and its
other actual consumers.

**GE-S2-frame** (paper §2 lines 74–77, Overleaf §2 lines 112–118).
Lean interpretation of the global Statement: use every smooth oriented
orthonormal angular chart for the unit tangent bundle, with chart coverage at
every unit direction. In each chart \(X\) is the geodesic generator, \(V\) the
positive angular vector and \(H=[V,X]\). Their chart representatives agree under
tangent coordinate changes. At every chart point they form a frame and
\([X,H]=(K_g\circ\pi)V\), \([H,V]=X\). The bracket is \([A,B]=DB\,A-DA\,B\)
in coordinates. The pinned `UnitTangent` is the unit-length subtype of the
ambient tangent bundle. The pinned code supplies angular charts and their
smooth coordinate changes without a manifold instance on that subtype. State
the global frame through those charts, including coverage and compatibility,
or freeze the smooth manifold interface first if consumers require intrinsic
tangent spaces. Chart parameters carry no assumed frame brackets. Pinned chart equations
start at `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean:62`.
Remove GE-D1-angle from `statement_inputs`. Its uniform direction law is a
probability measure. The chart and its positive vertical derivative come
from the smooth oriented orthonormal frame already quantified here.

## Index branch after the index definition

**GE-S2-persist** (paper §2 lines 56–60, Overleaf §2 lines 90–97).
Suggested Statement: Fix a reference metric \(g\), \(z\in S_gM\), and a smooth
compactly supported test \(b\) with \(I_{g,z}(b,b)<0\). Then for all
\((h,w)\) near \((g,z)\) in the chart C² metric topology times \(S_gM\), one
has \(I_{h,\operatorname{radial}_{g\to h}(w)}(b,b)<0\). Existence of a negative
test is invariant under each geodesic time map and under velocity reversal.
Suggested Conventions: the same function \(b\) appears throughout the
neighborhood conclusion. For a time shift \(s\) use the test \(t\mapsto b(t+s)\)
at the shifted direction. For reversal use \(t\mapsto b(-t)\).
Use the existing persistence and invariance modules in
`formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/`.
The forward radial map has domain \(S_gM\) and codomain \(S_hM\).

**GE-S2-square** (paper §2 lines 62–69, Overleaf §2 lines 100–107).
Suggested Statement: For every complete unit-speed orbit \(\gamma_z\),
every real function \(j\) of class C² with \(j>0\) and
\(j''+(K_g\circ\gamma_z)j=0\) everywhere, and every smooth compactly supported
real \(b\), one has \(I_{g,z}(b,b)=\int_{\mathbb R}j^2((b/j)')^2\,dt\).
Suggested Conventions: both integrals use Lebesgue measure on the full real
line, and positivity is pointwise strict. The pinned scalar identity
`GrassmannianEquidistribution.Microlocal.index_eq_of_positive_jacobi` accepts
a compact C¹ test. Its paper wrapper can state the source's smooth test class.
In the Statement keep the integral equality and its hypotheses. The expansion
of the total derivative belongs in Proof.

**GE-S2-segment** (paper §2 lines 50–55, Overleaf §2 lines 90–97).
Suggested Statement: A complete unit-speed orbit has conjugate times if
and only if it has a smooth real compactly supported test with strictly
negative normal index. Suggested Conventions: both conjugate times are
unrestricted in \(\mathbb R\). The cited Morse index statement concerns times
strictly inside the chosen segment after its left endpoint. The proof
dependency on GE-X-morseIndex remains explicit and the statement carries
no Morse-index assumption. The ready reuse point after that external freeze is
`GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex`.

**GE-L2.3** (paper §2 lines 40–60, Overleaf §2 lines 90–97).
Keep all four source conclusions in one statement: the conjugate-time
equivalence, joint persistence for the same fixed test, openness and time-flow
invariance of the conjugate directions for each fixed metric, and openness
of \(\mathcal C\) in the smooth metric topology. Use the chart C² topology
for the persistence conclusion, with the fixed reference direction in
the second coordinate and the radial map toward the perturbed metric.

**GE-L2.4** (paper §2 lines 62–71, Overleaf §2 lines 100–109).
Keep the square identity for every test and the exclusion of such a positive
global normal Jacobi solution on an orbit with conjugate points. The same
\(j\) is positive and C² on the entire line, and both conclusions use
\(K_g\circ\gamma_z\) of the same orbit.

## Transport branch

**GE-S2-covector** (paper §2 lines 78–87, Overleaf §2 lines 120–129).
Suggested Statement: On an oriented smooth surface and along a complete
unit-speed orbit of the geodesic flow, transport a real cotangent vector
\(\xi\) by \(\xi_t=(D\varphi_{-t}|_{\varphi_t z})^*\xi\). For each smooth
vector field \(W\) near the orbit point the derivative of
\(\xi_t(W_{\varphi_t z})\) is \(\xi_t([X,W]_{\varphi_t z})\).
For \(j(t)=\xi_t(V_{\varphi_t z})\), include the identities
\(j'=-\xi_t(H)\), \(j''+(K_g\circ\gamma_z)j=0\), and pointwise absence
of simultaneous zeros of \(j,j'\) when \(\xi\ne0\) annihilates \(X_z\).
Suggested Conventions: a chart for the derivative is fixed only near the
time under consideration, and the transported covector is defined by the
actual inverse time map. The pinned local differentiator is
`GrassmannianEquidistribution.Microlocal.hasDerivAt_cotangent_pairing` in
`formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean:24`.
`GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` has additional
distribution and variation fields. The intrinsic statement cannot require
these or accept a presumed inverse variational equation as a premise.
In the specified Statement, replace `(j,j′) never vanishes` with
`for every real t, j(t)=0 implies j′(t)≠0` to distinguish simultaneous
vanishing from zeros of the individual components.

**GE-L2.5** (Overleaf §2 lines 120–136, paper §2 lines 74–87 and §3 lines
52–58). Carry the source's oriented-surface assumption into the Statement
or Conventions. Preserve the arbitrary initial real covector and all its
stated conclusions. For a smooth real \(h\) with \(Xh=0\) on an open
neighborhood of the entire orbit, require the actual choice \(\xi=-dh_z\)
to yield \(j(t)=-(Vh)(\varphi_t z)\). The pinned
`GrassmannianEquidistribution.Surface.jacobi_of_first_integral` gives a
scalar specialization from a complex first integral via its imaginary part.
It does not by itself identify the transported arbitrary covector with the
differential of a real first integral. Keep that source clause in review scope.

## Proof and staffing checkpoint

GE-S2-closed has a v1 expanded proof in `blueprint/nodes/GE-S2-closed.md`.
From `formalization_Yangyang/`, `check_blueprint.py --root ../blueprint
--proof-layout GE-S2-closed` exited 0 and printed
`ok GE-S2-closed: Proof layout as the sketch gate requires`. The sketch awaits
frozen GE-S2-segment and GE-S2-persist. Its eventual proof is conditional
on GE-X-morseIndex through the segment child. No Lean module changed in
this checkpoint.

The same checker with `--root ../blueprint --check-names` on this report and
the two linked preparation reports exited 0. Final line:
`OK check-names: 3 file(s), 7 distinct name(s), 7 found in sources, 0 by Lean probe, 0 unresolved`.
The full blueprint structure check exited 0 with `OK 236 node(s)` and
warnings on pre-existing review records and other nodes' doubts.

Both retained workers were admitted in the Jacobi Run, with Orca confirming
their live session identities after the launch receipts returned null handles.

| Preparation job | Task | Dispatch | Session | Report or named wait |
| --- | --- | --- | --- | --- |
| Frame and cotangent transport, Codex `gpt-6.3-astra` medium | `task_71948034f4ad` | `ctx_68af61077594` | `structworker_315a5450-147b-490a-964a-70722d949b26` | `campaign/worker-reports/jacobi-frame-transport-preparation.md`, next frozen frame or transport child |
| Compact index, segment and positive square, Codex `gpt-6.3-astra` low | `task_65076d74f32a` | `ctx_10979e0ca7c9` | `structworker_ca1f95e0-d86b-444e-9a45-0550e20637e9` | `campaign/worker-reports/jacobi-index-segment-preparation.md`, next frozen segment or square child |

Preparation workers admitted: two. Both delivered and are retained for the
named next obligations. Proof workers admitted: zero. The next coordinator
decision is adjudication of the unused statement edges above. The lead's next
author batch is the first unlocked statements, followed by independent
statement review in the Jacobi Run with a direct paper Run copy. The segment
proof will also need canonical specification and freeze of GE-X-morseIndex.
