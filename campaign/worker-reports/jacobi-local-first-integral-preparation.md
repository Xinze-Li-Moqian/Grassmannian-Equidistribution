# GE-L2.5 · A real local first integral in smooth angular charts

Author preparation only, codex / gpt-6.3-astra / medium, worker_hard pool 0. Task task_1283b8a2097f, dispatch ctx_b81a0c79616f, session 2525e286-eae5-4287-9032-02c2dd7888f4, lead task_4932eea95e05 / ctx_ecf3b2e00f26. Static source inspection only. No compilation or independent review.

**Use the time −t map based at the endpoint.** This gives the covector in the same direction as the inverse derivative in GE-S2-covector. The only shared transport fact needed for identification is that its inverse linear map is the derivative of that actual reverse chart map.

## Source and proposed contracts

I read paper/main.pdf pp. 4 and 7 via PDFKit, paper/sections/02-preliminaries.tex:74–87, paper/sections/03-conjugate-points.tex:52–58 and overleaf/sections/02-preliminaries.tex:120–136. The paper uses transport of dh for h = Im F. Overleaf specifies the real initial covector −dh and the negative vertical evaluation. GE-S3-J needs this sign for its separate lower bound. GE-S3-positive can keep using the general covector clause.

Write Φ for the frozen geodesicFlow g (formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17–23, GE-D1-flow v1 n1:0000000074594bc4:000000009eb26a48). Use the metric bundle instances of g, the same orientation o and coordinates e as the frame package. Write C = c.chart e, D = d.chart e, h_C = h ∘ C.symm, δ_C h(p) = fderiv ℝ h_C (C p). Use a real representative h on SM with regularity only on an open U containing every Φ s z. Its values outside U are immaterial. Smoothness on U supplies differentiability of each chart representative at each corresponding point. Xh = 0 there means δ_C h(p)(c.X e (C p)) = 0. If Xh is defined by a time derivative at zero, use step 1 at zero to identify it. No global extension of smoothness or invariant U is required.

1. **Local derivative bridge.** At each r with Φ r w ∈ U choose a smooth angular chart there. Obtain HasDerivAt (fun s ↦ h (Φ s w)) 0 r via hasDerivAt_orbit_of_le and comp_hasDerivAt. Remove the chart round trip by congr_of_eventuallyEq on the open chart source using continuity in time. Chart choices may vary with r and w. Only pointwise differentiability is needed. A single chart per point suffices for this step.
2. **Finite segment germ child.** For any real a and base p with Φ s p ∈ U throughout I = Icc (min 0 a) (max 0 a), return (h ∘ Φ a) =ᶠ[𝓝 p] h. Use generalized_tube_lemma on I × {p} in the preimage of U under the joint flow. This supplies one neighborhood of p for the whole compact interval. For each w there, use step 1 throughout I. Supply continuity on I and the right derivative on Ico to constant_of_has_deriv_right_zero. Compare the values at a and 0 to the common left endpoint and use map_zero_apply. This covers a < 0 and a = 0 without a reversed derivative convention. The child can be generic over Flow ℝ N with the pointwise orbit derivative input. Dynamics/Flow/StableTube.lean:28–36 has a local precedent for the product argument only.
3. **Angular differential child.** For any c,d of order ∞ containing z and q = Φ t z respectively, set x = C z, y = D q, G(v) = C (Φ (−t) (D.symm v)). Request the unsigned map equality (δ_C h(z)).comp (fderiv ℝ G y) = δ_D h(q). Apply step 2 at (q,−t), using Φ s q = Φ (s+t) z. Pull the germ back along D.symm at y. Intersect with the germ where Φ (−t) (D.symm v) belongs to c.source, by continuity and Φ (−t) q = z. The resulting equality is h_C ∘ G =ᶠ[𝓝 y] h_D. Differentiate this germ using EventuallyEq.fderiv_eq and fderiv_comp, with G y = x. Obtain differentiability of G from joint_flow with frames d,c in that order at (−t,y), restricted along v ↦ (−t,v). For the forward identity interchange the charts and use (z,t). At t = 0 the same result compares distinct chart representatives. If the smoothness interface supplies only one chart per point, transfer differentiability to the chosen endpoints by change_regular and the chart round trip on overlaps.
4. **Signed consumer.** Use the shared cotangent child’s identification of (D_x(D ∘ Φ t ∘ C.symm))⁻¹ with D_y G. Precomposition of −δ_C h(z) gives −δ_D h(q) on every vector. Evaluate on e (0,1), using hasDerivAt_rotate with eventually_rotate and rotate_zero for the real vertical derivative at zero. Thus j(t) = −deriv (fun r ↦ h (rotate o r q)) 0. No nonzero assumption on dh. This child needs neither the Lie variation equation nor curvature, index, angular probability, distributional invariance or analytic charts. GE-L2.5 combines it with GE-S2-covector for the Jacobi conclusion. Keep the recorded parent dependencies.

## Pinned signatures

Source headers below omit proof bodies and inherit section variables. Strict paths start at formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface. Use GrassmannianEquidistribution.Surface.AngularFrame except Surface.rotate_zero. Context in JointAction:20–33 has finite-dimensional real B, normed real E, smooth Riemannian bundle, compact T2 manifold, oriented frames c,d of order n and e : (B × ℝ) ≃L[ℝ] E. Specialize n = ∞. Paper/Section02/Lemma_2_5/FirstIntegral.lean:31–72 fixes h valued in ℂ for vertical_eq_in_chart, geodesic_eq_in_chart and jacobi_of_first_integral. The last gives the scalar equation only. Surface/TimeMap.lean:27–54 defaults to analytic frames. Neither is a direct smooth real differential identity.

**AngularFrame.lean**

~~~text
99  theorem exists_centered_of_order (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (z : SM) :
    ∃ c : AngularFrame o n, z ∈ c.source ∧ c.center = z.val.proj ∧
      direction c.s z.val.proj c.δ = z.val.snd
~~~

**AngularChart.lean**

~~~text
36  theorem open_source : IsOpen c.source
69  def chart : OpenPartialHomeomorph SM E where
100  @[simp] theorem chart_source : (c.chart e).source = c.source
101  @[simp] theorem chart_target : (c.chart e).target = c.target e
109  theorem change_regular (d : AngularFrame o n) {w : E}
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    ContDiffAt ℝ n ((c.chart e).symm.trans (d.chart e)) w
~~~

**FlowEquation.lean**

~~~text
50  theorem hasDerivAt_orbit_of_le (hn : ∞ ≤ n) {z : SM} {t : ℝ} (ht : Φ t z ∈ c.source) :
    HasDerivAt (fun r ↦ c.chart e (Φ r z)) (c.X e (c.chart e (Φ t z))) t
~~~

**JointAction.lean**

~~~text
35  theorem AngularFrame.joint_flow (hn : ∞ ≤ n) {p : ℝ × E}
    (hx : p.2 ∈ c.target e) (hy : Φ p.1 ((c.chart e).symm p.2) ∈ d.source) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ d.chart e (Φ q.1 ((c.chart e).symm q.2))) p
~~~

**Vertical.lean**

~~~text
52  @[simp] theorem rotate_zero (z : SM) : rotate o 0 z = z
87  theorem eventually_rotate {z : SM} (hz : z ∈ c.source) :
    ∀ᶠ t : ℝ in 𝓝 0, rotate o t z ∈ c.source ∧
      c.chart e (rotate o t z) = c.chart e z + t • e (0, 1)
97  theorem hasDerivAt_rotate {z : SM} (hz : z ∈ c.source) :
    HasDerivAt (fun t ↦ c.chart e (rotate o t z)) (e (0, 1)) 0
~~~

Mathlib paths start at formalization_Yangyang/.lake/packages/mathlib/Mathlib. In the composition declarations x is explicit (Deriv/Comp:336 and FDeriv/Comp:42). Use real scalars. Flow.cont′ below is the structure field for joint continuity.

**Dynamics/Flow.lean**

~~~text
87    cont' : Continuous (uncurry toFun)
123  protected theorem continuous {β : Type*} [TopologicalSpace β] {t : β → τ} (ht : Continuous t)
    {f : β → α} (hf : Continuous f) : Continuous fun x => ϕ (t x) (f x)
130  theorem continuous_toFun (t : τ) : Continuous (ϕ.toFun t)
133  theorem map_add (t₁ t₂ : τ) (x : α) : ϕ (t₁ + t₂) x = ϕ t₁ (ϕ t₂ x)
138  theorem map_zero_apply (x : α) : ϕ 0 x = x
~~~

**Topology/Compactness/Compact.lean**

~~~text
472  theorem isCompact_singleton {x : X} : IsCompact ({x} : Set X)
748  theorem generalized_tube_lemma (hs : IsCompact s) {t : Set Y} (ht : IsCompact t)
    {n : Set (X × Y)} (hn : IsOpen n) (hp : s ×ˢ t ⊆ n) :
    ∃ (u : Set X) (v : Set Y), IsOpen u ∧ IsOpen v ∧ s ⊆ u ∧ t ⊆ v ∧ u ×ˢ v ⊆ n
~~~

**Topology/Order/Compact.lean**

~~~text
94  theorem isCompact_uIcc {α : Type*} [LinearOrder α] [TopologicalSpace α] [CompactIccSpace α]
    {a b : α} : IsCompact (uIcc a b)
~~~

**Topology/OpenPartialHomeomorph/Defs.lean**

~~~text
156  theorem left_inv {x : X} (h : x ∈ e.source) : e.symm (e x) = x
~~~

**Topology/OpenPartialHomeomorph/Continuity.lean**

~~~text
72  theorem continuousAt_symm {x : Y} (h : x ∈ e.target) : ContinuousAt e.symm x
~~~

**Analysis/Calculus/Deriv/Comp.lean**

~~~text
373  theorem HasFDerivAt.comp_hasDerivAt (hl : HasFDerivAt l l' (f x)) (hf : HasDerivAt f f' x) :
    HasDerivAt (l ∘ f) (l' f') x
~~~

**Analysis/Calculus/Deriv/Basic.lean**

~~~text
354  theorem HasDerivAt.hasDerivWithinAt (h : HasDerivAt f f' x) : HasDerivWithinAt f f' s x
613  theorem HasDerivAt.congr_of_eventuallyEq (h : HasDerivAt f f' x) (h₁ : f₁ =ᶠ[𝓝 x] f) :
    HasDerivAt f₁ f' x
895  theorem HasDerivAt.continuousAt (h : HasDerivAt f f' x) : ContinuousAt f x
~~~

**Analysis/Calculus/MeanValue.lean**

~~~text
358  theorem constant_of_has_deriv_right_zero (hcont : ContinuousOn f (Icc a b))
    (hderiv : ∀ x ∈ Ico a b, HasDerivWithinAt f 0 (Ici x) x) : ∀ x ∈ Icc a b, f x = f a
~~~

**Analysis/Calculus/ContDiff/Defs.lean**

~~~text
996  theorem ContDiffAt.differentiableAt (h : ContDiffAt 𝕜 n f x) (hn : n ≠ 0) :
    DifferentiableAt 𝕜 f x
~~~

**Analysis/Calculus/FDeriv/Const.lean**

~~~text
136  theorem differentiableAt_const (c : F) : DifferentiableAt 𝕜 (fun _ => c) x
~~~

**Analysis/Calculus/FDeriv/Basic.lean**

~~~text
703  theorem differentiableAt_id : DifferentiableAt 𝕜 id x
~~~

**Analysis/Calculus/FDeriv/Prod.lean**

~~~text
88  theorem DifferentiableAt.prodMk (hf₁ : DifferentiableAt 𝕜 f₁ x) (hf₂ : DifferentiableAt 𝕜 f₂ x) :
    DifferentiableAt 𝕜 (fun x : E => (f₁ x, f₂ x)) x
~~~

**Analysis/Calculus/FDeriv/Comp.lean**

~~~text
126  theorem DifferentiableAt.comp {g : F → G} (hg : DifferentiableAt 𝕜 g (f x))
    (hf : DifferentiableAt 𝕜 f x) : DifferentiableAt 𝕜 (g ∘ f) x
165  theorem fderiv_comp {g : F → G} (hg : DifferentiableAt 𝕜 g (f x)) (hf : DifferentiableAt 𝕜 f x) :
    fderiv 𝕜 (g ∘ f) x = (fderiv 𝕜 g (f x)).comp (fderiv 𝕜 f x)
~~~

**Analysis/Calculus/FDeriv/Congr.lean**

~~~text
258  theorem Filter.EventuallyEq.fderiv_eq (h : f₁ =ᶠ[𝓝 x] f) : fderiv 𝕜 f₁ x = fderiv 𝕜 f x
~~~

## Snapshot and remaining gate

Brief b1390888f4d49f4ed064873018394095b023341d, inspected HEAD 2a34d364b2a3c30c351644eb0758d54f5d1347ac. The intervening GE-D2-index correspondence change leaves the statement intact (brief SHA-256 b1a1632fd4c0d53b33f2809dff21057ec7fa2cbc297f26c4e26639cd050e8558). Campaign Lean v4.37.0-rc2, mathlib a7bad5ae42e320dcf36ebf887120108d5239c727, TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909, strict dependency ../formalization. SHA-256 at inspection follows.

~~~text
2cf530a9150791fa80d593df31733a65bb4c0bb28870ae2c7715b16eb79552ec  formalization.json
dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4  paper/main.pdf
b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
b133f0c59a5c48c9db094b62bb30903a3669cc851d236d4d133e04387fa0d41f  blueprint/nodes/GE-L2.5.md
1c6a1f700c554ee21dffc31dce58c023c363b93ab15f2174cb4aa71f044d8e4d  blueprint/nodes/GE-D1-flow.md
515c2533caa1f96bcb9387f958253bef9abe6f78f4699d4721f2bcc6e8053485  blueprint/nodes/GE-D1-angle.md
80d33f44c58d1ad0cd2c47d632c594b3ef3e98cd85038b1fae3b89dc90fed3fc  blueprint/nodes/GE-D2-index.md
c7f3a6ec18661bdfd07a859128eac3f5183fbabf6144624c1fb3ae4ef8618dc7  blueprint/nodes/GE-S2-covector.md
~~~

GE-D1-angle and GE-D2-index were statement-specified at inspection. GE-L2.5 and GE-S2-covector v1 have no frozen cotangent representation yet. The precise conversion to the inverse map or its Riesz representative depends on that interface. The next obligation is the frozen cotangent child after statement and parent sketch checks under a fresh gated proof launch. No proof or elaboration claim is made.
