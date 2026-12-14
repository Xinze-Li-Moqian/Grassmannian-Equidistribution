# GE-X-lazragArc — Smooth control of a fixed surface arc

Proposal for the literature package, external theorem, project specialization. Suggested statement inputs GE-D1-metric, GE-D1-flow, GE-D2-return. No proof inputs. Consumer GE-S5-smoothReturn, then GE-S5-prime. No change to GE-X-primeReturnPerturbation.

## Statement

[A. Lazrag, *A geometric control proof of linear Franks’ lemma for geodesic flows*, arXiv:1401.8159v1, Theorem 1.1 and Proposition 1.2, p. 2](https://arxiv.org/pdf/1401.8159v1#page=2). Use the fixed-arc construction in [§3, pp. 8–9, (11)–(13)](https://arxiv.org/pdf/1401.8159v1#page=8), [surface calculation p. 12 and support argument p. 13](https://arxiv.org/pdf/1401.8159v1#page=12), and [Proposition 2.2, pp. 6–7](https://arxiv.org/pdf/1401.8159v1#page=6).

> “Let $g_0 \in R^k(M,G_1),\ 2\le k\le\infty$.”
> “$B(S(g_0),Kr)\cap \mathrm{Sp}(n-1)\subset S(B_{C^k}(g_0,r))$.”

Let M be a closed smooth surface, g a smooth Riemannian metric, c:[0,1]→M an embedded unit-speed g-geodesic arc and W an open tube around it. Choose a Fermi strip about the arc inside W, using a parallel unit normal along c. Write S(g) for the matrix taking scalar normal Jacobi data (y,y′) at 0 to their values at 1 in this transported frame. For **every** neighborhood U of g in the C∞ topology there is δ>0 such that **for every** D∈Sp(1) with ‖D−S(g)‖<δ there exists a smooth h∈U satisfying all the following conditions.

* h equals g off a compact subset of the strip over 0<s<1. In particular h agrees with g near both endpoints.
* The metric and its first derivatives agree along c. The same c(s) is an h-unit-speed geodesic with the same velocity at each s.
* S(h)=D in the fixed initial and final normal frames.

## Conventions

Sp(1) consists of the real two-by-two matrices preserving J=[[0,1],[−1,0]], equivalently matrices of determinant one. Take any fixed matrix norm. On a surface n=2 the class Rᵏ(M,G₁) is all Cᵏ metrics (p. 2). No curvature, orientability, nondegeneracy or genericity hypothesis is imposed here. Fix the arc and strip **before** U and δ. The radius may depend on all these data. No radius uniform in the tube width is needed.

Checked PDF SHA-256 `fae905948a01a71e3293754503e91f60d3f02b67e086c3e9a14858fd6267024f` (versioned URL above).

**Scope of citation.** Page 2 states a unit-arc result. The first jet and interior support are properties of the exhibited perturbation, not separate clauses printed in Theorem 1.1. Page 8 takes h=exp(f)g with f(s,0)=∂ᵣf(s,0)=0, hence also ∂ₛf(s,0)=0. Proposition 2.2 supplies smooth controls supported in the open interval. A transverse cutoff equal to one near r=0 preserves these prescribed normal second derivatives. Proposition 1.2 additionally permits avoidance of finitely many transverse segments. We use an isolated strip, so the avoidance family can be empty.

## Proof

Outline. This is a proposal for a literature obligation. The following checks spell out the fixed-arc specialization and distinguish it from the project application.

### Step 1: Verify the smooth topology and the center of the image

Justification: On pp. 5–7, equations (6)–(8) and Propositions 2.1–2.2 apply to Y′=(A+uE)Y, Y(0)=Id, A=[[0,1],[−K_g(c(s)),0]], E=[[0,0],[1,0]]. Both JA and JE are symmetric. On p. 12 the first three matrices are E, diag(−1,1) and [[0,−2],[−2K,0]]. They span the traceless matrices for every K. Thus there are three fixed smooth compactly supported controls uⱼ and a smooth coefficient map λ on a relative neighborhood of S(g) with λ(S(g))=0 and Y_{Σλⱼ(D)uⱼ}(1)=D for every D there. This is a right inverse through the unperturbed point, stronger than the existence of an open subset somewhere in the image.

### Step 2: Check that the chosen controls preserve the arc

Justification: With the positive lower-left control sign of p. 12, choose f_D(s,r)=r²ρ(r)Σλⱼ(D)uⱼ(s) in the strip, extended by zero, with fixed smooth normal cutoff ρ supported inside the width and equal to one near zero. Then h_D=exp(f_D)g has the same first jet along c. Its Gaussian curvature there is K_g−Δ_g f_D/2=K_g−Σλⱼ(D)uⱼ, as required by the lower-left entry −K_g+u. This explicit sign choice avoids relying on matching signs between (12) and (13). All jets depend continuously on the three coefficients on compact chart pieces. Consequently D↦h_D is continuous at S(g) in C∞ and h_{S(g)}=g. Restrict the relative neighborhood to the inverse image of the interior of U and take a relative ball there. This proves the stated quantifier order without interpreting a C∞ ball as a norm ball or assuming a C² bound controls higher derivatives.

## Lean correspondence

Proposed ExternalInputs theorem `externalLazragArc`. Keep the following reduction in GE-S5-smoothReturn outside that theorem.

1. For a fixed prime orbit of period T, GE-S5-self excludes only finitely many times modulo T. Choose [a,b] strictly inside a larger embedded interval I⊂(0,T) avoiding all such times. Its image is disjoint from the compact trace outside I. Choose an extended Fermi strip missing that compact set and meeting the trace in I only along its central line. The support in the proposal lies strictly over (a,b), so nothing changes on any other visit. No assertion about all prime periods being one is needed.
2. Put ℓ=b−a, g₀=ℓ⁻²g and c₀(s)=c(a+ℓs). This is a unit arc. Scaling metrics by ℓ⁻² is a homeomorphism, so use U₀=ℓ⁻²U and scale h₀ back by ℓ². In transported unit normals scalar Jacobi data change by H=diag(ℓ⁻¹,1), since the new unit normal is ℓ times the old and d/ds=ℓ d/dt. Thus an original arc matrix D becomes HDH⁻¹, which still has determinant one.
3. In the full marked frame write A=Q S P, with S the original arc matrix, P the incoming evolution and Q the outgoing evolution including the terminal normal sign and any fixed frame conversion. GE-X-symplecticReturn identifies these Jacobi maps with the return derivative. P and Q are fixed and invertible, with det(P)det(Q)=1. The target B requires D=Q⁻¹BP⁻¹. The continuous map B↦HDH⁻¹ sends A to S(g₀), so the preimage of the arc ball contains a relative neighborhood of A. For each B there the scaled-back perturbation has full return B.
4. The first jet agrees on the entire trace, including at crossings. Thus the original unit-speed curve solves the same geodesic equation with identical initial data for all real times. Its velocity lift in TM and its period T are unchanged. The initial slice may be taken unchanged near the marked point. In GE-S5-prime take U=O and B=RθA for all sufficiently small θ, where Rθ is the planar rotation in the chosen frame.

## Open issues

The coordinator should decide whether the external boundary may include the explicit construction from the proof. If only numbered statements are admissible, use the control conclusion of Step 1 verbatim with arbitrary smooth real K on [0,1] and S(g) replaced by Y₀(1). Register that as GE-X-lazragControls instead. Keep Step 2 and the closed-orbit reduction internal. Equivalently use [Rifford–Ruggiero, Proposition 2.2 p. 8 with Proposition 2.1 p. 6](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/RR_DEF.pdf#page=8), checked SHA-256 `c424f16dfee5946fa5a7d17e67f5ae5c7901903887548467dfe187d8ecf95adc`. For an application via GE-S5-Fermi write each signed compactly supported control as the difference of two nonnegative smooth bumps by adding and subtracting a sufficiently large compactly supported plateau equal to a constant on its support. Use negative coefficients for positive lower-left control. No new genericity statement is required.

### Other candidates checked

* Klingenberg–Takens (1972), Theorem 2 as restated by [Mitsutani, Theorem 2.3, Proposition 2.5 and Corollary 2.6, p. 5](https://math.uchicago.edu/~mitsutani/simplicity_mainv1.pdf#page=5). The restatement preserves the parametrization with Cᵏ approximation and hits an open dense jet condition, which does not prescribe a matrix. I could not verify the original 1972 PDF directly.
* [Contreras–Paternain, Corollary 4.2, pp. 16–17](https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf#page=16) gives a product of balls for fixed prime surface orbits in C². [Contreras, Theorem 7.1 and Corollary 7.2, pp. 781–782](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=22) uses C² neighborhoods in the curvature-separated setting. [Visscher, Theorem 1 and Corollary 3, pp. 2–3](https://arxiv.org/pdf/1307.6573#page=2) also uses C², including the surface case.
* [Lazrag–Rifford–Ruggiero, Theorem 1.1 p. 5](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/LRR_DEF.pdf#page=5) reaches a ball by smooth conformal changes preserving the geodesic in dimension ≥2, with a C² estimate only. [Bessa–Lopes Dias–Torres, Lemma 5.2 p. 6](https://arxiv.org/pdf/1605.03332#page=6) controls the trace on a closed surface orbit in C².
* [Rifford–Ruggiero, Theorem 1.2 p. 3](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/RR_DEF.pdf#page=3) preserves period and energy for a Tonelli closed orbit with a Cᵏ-small smooth potential and gives generic eigenvalues. Its separate control proposition above supplies the stronger local endpoint conclusion. [Carballo–Miranda, Theorem 2 pp. 3–4](https://arxiv.org/pdf/1106.3500#page=3) uses potentials to reach an open invariant jet condition.
