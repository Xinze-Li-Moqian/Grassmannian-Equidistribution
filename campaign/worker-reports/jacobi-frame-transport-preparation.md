# Smooth oriented frames and cotangent transport

Author preparation only • codex / gpt-6.3-astra / medium • worker_hard • task_71948034f4ad / ctx_68af61077594 • session 498cdbe6-b464-4b04-b194-7566dc38a53e • lead task_4932eea95e05 / ctx_ecf3b2e00f26.

**Recommendation.** Freeze the smooth oriented chart frame first. The strict library derives spanning and all three brackets. The main gap is connecting the actual smooth flow to the arbitrary-covector calculation across changing charts. A second gap is identifying the transported differential of a local first integral. No compilation, proof, review or status change was performed.

## Source and gates

I read paper/main.pdf pp. 4 (§2.2) and 7 (§3 after (3.1)) via PDFKit. The PDF gives the calculation inline. Overleaf labels it as a lemma and leaves a proof placeholder at line 137.

* GE-S2-frame covers paper/sections/02-preliminaries.tex:74–77 and overleaf/sections/02-preliminaries.tex:112–118, including the BLP references §2.1 and (2.1) respectively. Fix an orientation on the surface. V is infinitesimal positive fiber rotation, X is the unit geodesic generator, H=[V,X]. Require a frame, [X,H]=(K∘π)V and [H,V]=X. GE-D1-angle specifies an orientation-independent law. It cannot select positive rotation. Retain the same orientation for GE-S2-Fourier and GE-S2-covector.
* GE-S2-covector covers paper §2:78–87 and Overleaf §2:120–129. For every z, real covector ξ including zero, real t and differentiable local field W at Φₜz, the derivative of ξₛ(W(Φₛz)) at t is ξₜ([X,W]). Here ξₜ=ξ∘(D_zΦₜ)⁻¹. For j=ξₜ(V) require j′=−ξₜ(H), j″=−K(πΦₜz)j. Only the conclusion ∀t, j(t)=0 → j′(t)≠0 requires ξ≠0 and ξ(X_z)=0. No vertical sign or wavefront restriction.
* GE-L2.5 also includes Overleaf §2:131–136 and paper/sections/03-conjugate-points.tex:52–58. For real smooth h on an open neighborhood of the full orbit with Xh=0 there, ξ=−dh_z gives j(t)=−Vh(Φₜz). The paper uses h=Im F and explicitly transports dh. No global smooth extension, invariant open set, periodic quotient, or nonzero dh assumption. GE-S3-J needs this specialization with the same vertical sign and C² equation. GE-S3-positive needs simultaneous vanishing excluded for any nonzero characteristic covector. The sign bound is a separate input in both uses.
* All three targets are v1 scaffolds. GE-D1-flow v1 is frozen at n1:0000000074594bc4:000000009eb26a48, GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17–23, geodesicFlow (g : SmoothMetric B M) : Flow ℝ (UnitSphere g) abbreviating g.flow. GE-D1-angle v1 is statement-specified and blocks frame freeze. GE-D2-index v1 is scaffold and blocks covector and lemma freezes. Preserve proof edges frame → covector → lemma. Register any new public frame or transport definitions as statement inputs where used. Each target requires independent statement review. A later proof needs a fresh gated launch and applicable checked parent sketch.

## Suggested child contracts in dependency order

1. **Smooth oriented frame.** For g on the closed connected smooth surface, choose o : TauCeti.Manifold.Orientation IB M (Fin 2), c : AngularFrame o ∞ and e : (B × ℝ) ≃L[ℝ] E. At w in c.target e take X=c.X e, H=c.H e, V constant e(0,1). Export the three brackets above and span = ⊤, with K at (c.decode e w).proj. Include the generator identifications and chart coverage below. If using an indexed basis, supply independence in dimension three. Surface/Intrinsic.lean:63–66 defines Gaussian curvature as half scalar curvature, matching Paper/Definitions/Geometry/Index.lean:30–34. Surface/ChartFields.lean:33–42 defines X,H. Use frame_equations_of_le at ∞ and the direct SurfaceFrameAt projections. Paper/ConjugatePoints/SurfaceAtlas.lean:41–66 also packages brackets but requires AngularData with a distribution and expansion.
2. **Smooth chart transport.** Choose finite-dimensional real inner-product coordinates E and represent arbitrary real dual elements by Riesz vectors with pairing ⟪W,ξ⟫. Include identification with all cotangent elements and independence of representatives. For start chart c and local target chart d let Fₛ=d∘Φₛ∘c⁻¹, yₛ=Fₛ(c z), Aₛ=D(Fₛ⁻¹)(yₛ). Supply invertibility, AₛX_d(yₛ)=X_c(c z), the inverse variation identity below, and overlap compatibility of X,H,V and paired values. Joint smoothness is available at ∞. Surface/TimeMap.lean:27–90, Motion.lean:28–53, Change.lean:29–81, Overlap.lean:29–65 and Orbit.lean:27–40 use default AngularFrame o of order ω. Extend those constructions to ∞ or give smooth local equivalents. In Dynamics/Flow/SmoothMotion.lean:32–44 the source and maps fields quantify over all s even outside I, so a local motion needs an extension there. Check differentiability of X from the lift formulas separately from analytic_XH.
3. **Transported pairing and frame components.** With the actual flow data use hasDerivAt_cotangent_pairing for arbitrary W in a fixed chart around t. Use jacobiTransport_of_local_charts for changing charts, then vertical and scalar. Derive ηₜ=Aₜ†ξ nonzero and annihilating Xₜ from initial conditions and transport identities before applying transverse_ne_zero. Paper/ConjugatePoints/Charts.lean:24–83,89–104 allows every ξ for supplied OrbitCharts, but requires distributional invariance and assumes variation and brackets. Its JacobiTransport output alone has no propagation of nonzero or annihilation. Avoid making these hypotheses of the source theorem.
4. **Local first integral.** Supply (D_zΦₜ)*dh_{Φₜz}=dh_z on every finite orbit segment, controlling nearby trajectories in the given open set for both time directions. Export the signed vertical identity for the same ξ and Φ as step 3. Surface.jacobi_of_first_integral below gives the scalar equation for the imaginary part of a complex function under chartwise C² and Xh=0. It supports the section 3 application directly (Paper/Section03/Lemma_3_1/StrongTransport.lean:78–97), but does not identify transported covectors. Encoding real h by i h preserves the desired imaginary component. Keep the identification as an explicit obligation.

## Pinned declaration signatures

Paths relative to formalization/GrassmannianEquidistribution. Signatures are source excerpts with section variables inherited at the cited locations. Namespaces relative to GrassmannianEquidistribution. Surface files use Surface.AngularFrame unless specified. IB is the real model on B, SM the unit tangent bundle, Φ its complete flow. Chart context is ChartFields:17–30 with smooth metric bundle and T2, compactness for flow, order n as specified. Frame projections use Microlocal.SurfaceFrameAt with h : SurfaceFrameAt (baseCoord e z) K a b p q. Transport namespace is Microlocal with real inner-product E, finite-dimensional for LieTransport and Charts.

**Geometry/Manifold/Riemannian/Surface/AngularFrame.lean** (99–101)

~~~text
theorem exists_centered_of_order (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (z : SM) :
    ∃ c : AngularFrame o n, z ∈ c.source ∧ c.center = z.val.proj ∧
      direction c.s z.val.proj c.δ = z.val.snd
~~~

**Geometry/Manifold/Riemannian/Surface/ChartFields.lean** (62–66)

~~~text
theorem frame_equations_of_le [T2Space M] (hn : ∞ ≤ n) {w : E} (hw : w ∈ c.target e) :
    let f := (chartAt B c.center).symm
    SurfaceFrameAt (baseCoord e w) (gaussianCurvature IB (c.decode e w).proj)
      (mpullback IB IB f (c.s 0)) (mpullback IB IB f (c.s 1))
      (spin c.s 0 ∘ f) (spin c.s 1 ∘ f)
~~~

**Geometry/Manifold/Riemannian/Surface/Frame.lean** (71–72, 96–96, 101–102, 109–110, 117–118)

~~~text
theorem frame_span : Submodule.span ℝ ({geodesicField e a b p q z,
    normalField e a b p q z, e (0, 1)} : Set E) = ⊤
theorem normal_differentiableAt : DifferentiableAt ℝ (normalField e a b p q) z
theorem bracket_VX : lieBracket ℝ (fun _ ↦ e (0, 1)) (geodesicField e a b p q) z =
    normalField e a b p q z
theorem bracket_HV : lieBracket ℝ (normalField e a b p q) (fun _ ↦ e (0, 1)) z =
    geodesicField e a b p q z
theorem bracket_XH : lieBracket ℝ (geodesicField e a b p q) (normalField e a b p q) z =
    K • e (0, 1)
~~~

**Geometry/Manifold/Riemannian/Surface/Vertical.lean** (97–98)

~~~text
theorem hasDerivAt_rotate {z : SM} (hz : z ∈ c.source) :
    HasDerivAt (fun t ↦ c.chart e (rotate o t z)) (e (0, 1)) 0
~~~

**Geometry/Manifold/Riemannian/Surface/FlowEquation.lean** (50–51)

~~~text
theorem hasDerivAt_orbit_of_le (hn : ∞ ≤ n) {z : SM} {t : ℝ} (ht : Φ t z ∈ c.source) :
    HasDerivAt (fun r ↦ c.chart e (Φ r z)) (c.X e (c.chart e (Φ t z))) t
~~~

**Geometry/Manifold/Riemannian/Surface/AngularChart.lean** (109–111)

~~~text
theorem change_regular (d : AngularFrame o n) {w : E}
    (hw : w ∈ ((c.chart e).symm.trans (d.chart e)).source) :
    ContDiffAt ℝ n ((c.chart e).symm.trans (d.chart e)) w
~~~

**Geometry/Manifold/Riemannian/Surface/JointAction.lean** (35–37)

~~~text
theorem AngularFrame.joint_flow (hn : ∞ ≤ n) {p : ℝ × E}
    (hx : p.2 ∈ c.target e) (hy : Φ p.1 ((c.chart e).symm p.2) ∈ d.source) :
    ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ d.chart e (Φ q.1 ((c.chart e).symm q.2))) p
~~~

**Dynamics/Flow/Variation.lean** (71–74)

~~~text
theorem inverse_variation (ht : t ∈ I) (hx : x ∈ U)
    (hX : DifferentiableAt ℝ X (m.e t x)) :
    HasDerivAt (fun s ↦ fderiv ℝ (m.e s).symm (m.e s x))
      (-(fderiv ℝ (m.e t).symm (m.e t x)).comp (fderiv ℝ X (m.e t x))) t
~~~

**Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean** (27–32, 42–50)

~~~text
theorem hasDerivAt_cotangent_pairing {t : ℝ} {y : ℝ → E} {A : ℝ → E →L[ℝ] E}
    {X W : E → E} (hy : HasDerivAt y (X (y t)) t)
    (hA : HasDerivAt A (-(A t).comp (fderiv ℝ X (y t))) t)
    (hW : DifferentiableAt ℝ W (y t)) (ξ : E) :
    HasDerivAt (fun s ↦ ⟪W (y s), ((A s)†) ξ⟫)
      ⟪lieBracket ℝ X W (y t), ((A t)†) ξ⟫ t
theorem jacobiTransport_of_local_charts {K : ℝ → ℝ} {X H V η : ℝ → E} (ξ : E)
    (hframe : ∀ t, Submodule.span ℝ ({X t, H t, V t} : Set E) = ⊤)
    (h : ∀ t, ∃ (y : ℝ → E) (A : ℝ → E →L[ℝ] E) (Y G W : E → E),
      HasDerivAt y (Y (y t)) t ∧ HasDerivAt A (-(A t).comp (fderiv ℝ Y (y t))) t ∧
      DifferentiableAt ℝ W (y t) ∧ DifferentiableAt ℝ G (y t) ∧
      lieBracket ℝ Y W (y t) = -G (y t) ∧ lieBracket ℝ Y G (y t) = K t • W (y t) ∧
      ∀ᶠ s in 𝓝 t, ⟪V s, η s⟫ = ⟪W (y s), ((A s)†) ξ⟫ ∧
        ⟪H s, η s⟫ = ⟪G (y s), ((A s)†) ξ⟫) :
    JacobiTransport K X H V η
~~~

**Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean** (19–21, 52–55, 70–72)

~~~text
theorem transverse_ne_zero {X H V ξ : E}
    (hf : Submodule.span ℝ ({X, H, V} : Set E) = ⊤)
    (hξ : ξ ≠ 0) (hx : ⟪X, ξ⟫ = 0) (hv : ⟪V, ξ⟫ = 0) : ⟪H, ξ⟫ ≠ 0
structure JacobiTransport (K : ℝ → ℝ) (X H V η : ℝ → E) : Prop where
  frame : ∀ t, Submodule.span ℝ ({X t, H t, V t} : Set E) = ⊤
  vertical : ∀ t, HasDerivAt (fun s ↦ ⟪V s, η s⟫) (-⟪H t, η t⟫) t
  transverse : ∀ t, HasDerivAt (fun s ↦ ⟪H s, η s⟫) (K t * ⟪V t, η t⟫) t
theorem scalar (h : JacobiTransport K X H V η) (hK : Continuous K) :
    ContDiff ℝ 2 (fun t ↦ ⟪V t, η t⟫) ∧
    ∀ t, deriv (deriv (fun s ↦ ⟪V s, η s⟫)) t = -K t * ⟪V t, η t⟫
~~~

**Paper/ConjugatePoints/Charts.lean** (91–91, 93–94)

~~~text
def covector (ξ : E) (t : ℝ) : E := ((o.time t).back†) ξ
theorem jacobi (ξ : E) : JacobiTransport o.K (fun t ↦ (o.c t).X (o.c t).z)
    (fun t ↦ (o.c t).H (o.c t).z) (fun t ↦ (o.c t).V) (o.covector ξ)
~~~

Surface namespace with h : SM → ℂ, z : SM and o fixed (lines 22–34,48).
**Paper/Section02/Lemma_2_5/FirstIntegral.lean** (66–72)

~~~text
theorem jacobi_of_first_integral (e : (B × ℝ) ≃L[ℝ] E)
    (hreg : ∀ t : ℝ, ∃ c : AngularFrame o ∞, Φ t z ∈ c.source ∧
      ∀ᶠ w in 𝓝 (c.chart e (Φ t z)), ContDiffAt ℝ 2 (h ∘ (c.chart e).symm) w ∧
        fderiv ℝ (h ∘ (c.chart e).symm) w (c.X e w) = 0) :
    let j := fun t ↦ -(deriv (fun r ↦ h (rotate o r (Φ t z))) 0).im
    ContDiff ℝ 2 j ∧ ∀ t, deriv (deriv j) t =
      -gaussianCurvature IB (Φ t z).val.proj * j t
~~~

## Input provenance

Checkout a26bbb15a540c3d4dcb9fc02166fd58c46d551f0. The relevant strict files are unchanged from the node references at 836d63c. The root lacks Lake pins. formalization_Yangyang/lakefile.toml uses ../formalization. Its lean-toolchain is leanprover/lean4:v4.37.0-rc2 and manifest revisions agree with local package HEADs for TauCeti c7c4564a2d2b8569c6b0b754ab2de02515355909 and mathlib a7bad5ae42e320dcf36ebf887120108d5239c727. Source inspection only. Proposed child contracts have no checked declaration or freeze here.

SHA-256 for inputs and signature source files

~~~text
331344e032b323eae4f3fa4a2c10c787e47b775fc5735135c5cad8aa08ab031f  formalization.json
f8e3c191b0c887dbd7b453b191f7f56a2994d0ea077eb9c428ff514ee852f8c4  paper/main.pdf
d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex
01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24  formalization_Yangyang/lean-toolchain
fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44  formalization_Yangyang/lake-manifest.json
ed8191fbaad00099e80b1f9ed1125e4accdf1b15f68d51d4b6bc3ee46c396b27  formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean
7c683ca3e960d5d6119455a07d2a0c7a7dc977c196d8716269e721938619b892  blueprint/nodes/GE-S2-frame.md
c7f3a6ec18661bdfd07a859128eac3f5183fbabf6144624c1fb3ae4ef8618dc7  blueprint/nodes/GE-S2-covector.md
b133f0c59a5c48c9db094b62bb30903a3669cc851d236d4d133e04387fa0d41f  blueprint/nodes/GE-L2.5.md
0f7b951a499626d1465190107d4608b7e30218879d0919adda9b565942abfcf9  blueprint/nodes/GE-D1-angle.md
b5aa331043fa2d82be98278868cc7ad2d63b78e11c5e2179622f0181bdd4733c  blueprint/nodes/GE-D1-flow.md
735bca10465f76c60aa8ac32cc0e1b6a009c503e4af8a418297acd7ad28e0411  blueprint/nodes/GE-D2-index.md
8ffa6617f59bbc33099a8822bd10ef0f9c3677c59ef8cdac182891ccefedd42d  blueprint/nodes/GE-S3-J.md
a860cf9c0e14c5235badf58e9e2ecad54527c59fda10d84370fa3eed28ffb37d  blueprint/nodes/GE-S3-positive.md
c836bcc13f8f5a36557506cd04dcba37b42b37418537d0f2708faa4767ea397c  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularFrame.lean
e4157b738e60d0462dc63f055dea470051f6015823deb60ab9fb7c3de9005793  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean
f9e98b525346b90d3cdb5c3162effc0f91a38b2e89227d14c64c92dc4d89f4a2  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Frame.lean
acb85965195ecc28a269752b2c028a2f11dff19f8b403725dc671715fdfd456e  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Vertical.lean
0fff071c0078f07f423662c6e2d6e5cc94e52e8d82eebe80fe1e0bdc6a13ed35  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FlowEquation.lean
74bab792dba0dc2f31ff223204c63ee54434e10771b3fd0c6340910ce51739c6  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/AngularChart.lean
25e44ad804567616d0ba949993f76d39407976f8d93233049446de8f30a688aa  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/JointAction.lean
a5a94c9c4b14bf687dad9d6f2250e79c2e787cbbef991b09225bd1a057227cd7  formalization/GrassmannianEquidistribution/Dynamics/Flow/Variation.lean
88ef154c6f9d9e58b1db0866aeebeb217d7ec848f509eba4caf2864d8365091c  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/LieTransport.lean
955f330383b4b1856befb0c1af9844efa71a1cf9e3caaeb37d1195fab04bdc0d  formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Jacobi/Cotangent.lean
a4328d373ea8839bc2a66f1fb5304d27d02ebda8190e55d2f4d0a55ad9303a27  formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean
c7ab4296b70a6e08cbab0f64009367f3a22d0dd80846fd891f4bb59bb9992317  formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_5/FirstIntegral.lean
~~~
