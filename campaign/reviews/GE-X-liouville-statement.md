# GE-X-liouville statement review (interface version 1)

- Reviewer: claude / claude-opus-5-5 / effort medium, role reviewer, stage statement; Dispatch `ctx_9fbe9b5a20d1`, Task `task_85bbcc65d46c`, Orca session `6ff2d84e-8a69-4f4a-9d67-f2d1c93f4124`. I authored nothing in package literature.
- Assigning lead: Task task_4458ab425f65 / Dispatch ctx_842d321192f9 (measures lead run_31f10e353a83).
- Candidate commit: `a9ec5bb8b12e841968d08e6f04fb62bc1d290f63` (contained in main HEAD 3b76ac402a05).
- Date: 2026-12-13.

## Reviewed blobs (sha256 of `git show a9ec5bb8…:PATH`, identical to the working tree)

| Path | sha256 |
| --- | --- |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalLiouville.lean` | `0f1ae84c894d50892733947dafc2dbc5b1445b54cc06ed0e07e8495374bde565` |
| `formalization/GrassmannianEquidistribution/Paper/External/Liouville.lean` | `ade325dfa65d6d699563a20300b8d9e1f97c5ae4c53987e01b3248b55851063d` |
| `blueprint/nodes/GE-X-liouville.md` (before my log line) | `604008229589c461d78a3e9a150407299b16b31e6943426d47b02880b2e42471` |
| PSU author PDF `GIP2D_driver.pdf`, downloaded from users.jyu.fi | `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6` (matches the node) |

## Mechanical check

`cd formalization_Yangyang && python3 …/check_blueprint.py --root ../blueprint --no-build --review GE-X-liouville`: exit 0, `[statement checked]`. Output is identical to the pre-generated `formalization_Yangyang/.lake/logs/measures/GE-X-liouville-review.log`. It has zero `⋯` and no printer failure or fallback marker. The print shows every binder with explicit universes:
`∀ (B : Type u) … [Fact (finrank ℝ B = 2)] (M : Type v) [TopologicalSpace M] [ChartedSpace B M] [IsManifold (modelWithCornersSelf ℝ B) ⊤ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] [MeasurableSpace M] [BorelSpace M], GrassmannianEquidistribution.External.Liouville.{u, v} B M`.
The predicate `External.Liouville` is a `def` in a separate module, so its body is not in the print. I judged the body from the source blob (ade325df…), lines 33–44. No lake build was run. The existing `ExternalLiouville-build.log` shows one `sorry` warning on this theorem, which is expected for an external stub.

## Cited source (PSU, *Geometric Inverse Problems*, 2022 author edition, §3.6.2, pp. 85–87)

The setting at the start of §3.6.2 (p. 85) is: "Let (M,g) be a compact, connected and oriented Riemannian manifold with smooth boundary, of dimension n = dim M ≥ 2." On p. 86 the integral of f ∈ C(SM) is $\int_M\int_{S_xM} f(x,v)\,dS_x(v)\,dV^n(x)$, and $d\Sigma^{2n-1}=dV^n\wedge dS_x$. Then: "Liouville's theorem in classical mechanics asserts that the geodesic flow preserves dΣ^{2n−1}. In terms of the Lie derivative L_X this can be written as follows:" followed by Lemma 3.6.4 on p. 87: $L_X(d\Sigma^{2n-1})=0$. I extracted this text from the PDF above with ghostscript txtwrite. The node's quotation matches it once typography is normalized.

## Findings

1. **Hypotheses (PASS).** The source assumes compact, connected, oriented and smooth, with n ≥ 2 and a possibly nonempty boundary.
   - The Lean statement assumes CompactSpace, T2, SecondCountable and ConnectedSpace, a C^∞ manifold modelled on `𝓘(ℝ,B)` (no boundary) with finrank B = 2, and a C^∞ metric `SmoothMetric = ContMDiffRiemannianMetric I ∞`.
   - Orientation appears as the antecedent `Nonempty (Orientation IB M (Fin 2)) → …`.
   - Every source hypothesis is present. The extra ones (closed, dimension 2, Hausdorff, second countable) only specialize the statement.
2. **Conclusion strength (PASS).**
   - The Lean conclusion says that for every metric g, every t ∈ ℝ and every F ∈ C(SM_g, ℝ), the integral of F∘φ_t equals the integral of F.
   - On a compact metrizable SM, this is equivalent to invariance of the finite Borel measure under φ_t.
   - The source sentence states this preservation directly: "the geodesic flow preserves dΣ". The step from L_XΣ = 0 to invariance under φ_t for all t, using completeness of the flow on a closed manifold, is standard. The node labels it a "project specialization".
   - The conclusion is not stronger than the source.
3. **Measure and normalization (PASS).**
   - `liouvilleIntegral g F` is ∫ over x with respect to `g.area` of ∫₀^{2π} F(framedDirection(frameAtPoint x, θ)) dθ.
   - `g.area` is `riemannianVolume` for g (GE-D1-area, accepted), which is dV².
   - `frameAtPoint x` is a real-linear isometry ℂ → T_xM for g's inner product, since the `RiemannianBundle` is set from g. `framedDirection` sends θ to frame(e^{iθ}), a unit-speed parametrization of S_xM, so dθ is the arclength measure dS_x.
   - Hence the Lean measure is PSU's dΣ³ = dV² ∧ dS_x. It is unnormalized (total mass 2π·area), as the node's Conventions say.
   - The choice of frame does not matter: `framedLaw_eq` gives O(2) invariance, and `integral_framedLaw` gives the identity with the integral over angularLaw. This also makes the inner integral continuous in x, so the outer Bochner integral is not trivially 0.
4. **Flow (PASS).** `g.flow` is `UnitTangent.flow`, the restriction of the geodesic spray flow to the unit bundle with its original time parameter (GE-D1-flow, accepted). That is PSU's φ_t.
5. **Universes (PASS).** B : Type u and M : Type v are independent universe variables, and the predicate appears as `External.Liouville.{u, v}`. So M := OrientationCover with M : Type (max u v) and B : Type u instantiates it.
6. **Node text (PASS).** The Statement section, Conventions and Lean correspondence agree with the frozen declaration and the predicate body. The citing paper (02-preliminaries.tex:11–13, 113–115) uses invariance of m_g without citation, which matches the node's "Project substitute" remark.

Minor remark, not blocking: the docstring and the node's Statement say "closed oriented", and the Lean statement also requires connectedness. That matches the source's "connected" and only weakens the statement.

## Verdict

GE-X-liouville: **PASS** (statement scope).

## Not checked

- No proof verdict. This is an external stub, and nothing here proves it.
- No lake build and no axiom audit.
- I did not elaborate the predicate body (`External.Liouville`) with `pp.explicit`. I judged it from source text, together with the accepted statuses of GE-D1-flow, GE-D1-angle and GE-D1-area.
- I did not check `angularVector` beyond its definition as `AddCircle.toCircle`.
