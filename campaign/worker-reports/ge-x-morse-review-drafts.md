# Lead 10 • adoption packet for 21 Morse children

Draft only, ctx_1a7e69e3ec16. Statements below reuse the lead's extant statement-specified signatures verbatim. Each Proof paragraph is proposed replacement text. Work down the numbered waves, with siblings independent. Inputs after each name are proposed direct proof uses in addition to statement imports, including explicitly used frozen facts. Recheck live status before adoption. No gate changes. References by line are to .lake/logs/lead8-Morse_Gromov_Theorem.thy (MG), with the two other AFP theories and Lang as indicated in the lead plan. Write P for the product at f z.

## Wave 1 • SegmentGeometry

Inputs — SegmentBetween

### Statement

```lean
theorem segmentGeometry {X : Type*} [MetricSpace X] {G : Set X} {x y : X}
    (hG : SegmentBetween G x y) :
    IsCompact G ∧ x ∈ G ∧ y ∈ G ∧
    (∀ u v : X, u ∈ G → v ∈ G →
      dist u v = |dist x u - dist x v| ∧
        ∃ H : Set X, H ⊆ G ∧ SegmentBetween H u v)
```

### Proof

Isometries, geodesic_segment_dist and geodesic_subsegment_exists. Unpack c. The interval restriction is 1-Lipschitz, so its compact image contains both endpoints. At parameters i,j the distance from x is the parameter and the mutual distance is |i−j|. Use t ↦ c(i+t) for i≤j and c(i−t) otherwise. On [0,|i−j|] these stay in the domain, realize the endpoints and preserve distances, even when i=j.

## Wave 1 • Quasiconvex

Inputs — SegmentBetween

### Statement

```lean
def IsQuasiconvex {X : Type*} [MetricSpace X] (K : ℝ) (G : Set X) : Prop :=
  0 ≤ K ∧ ∀ x y : X, x ∈ G → y ∈ G →
    ∃ H : Set X, SegmentBetween H x y ∧ ∀ z : X, z ∈ H → Metric.infDist z G ≤ K
```

### Proof

MG 22–40. Unfold the conjunction. Project nonnegativity and choose the existential witness separately for each pair. The pointwise infimum bound requires no distance minimizer in G.

## Wave 1 • Frame

Inputs — SegmentBetween, Projection

### Statement

```lean
def MorseFrame {X : Type*} [MetricSpace X] (η u l z r v : ℝ)
    (f p : ℝ → X) (H : Set X) (m : X) : Prop :=
  l ∈ Icc u z ∧ r ∈ Icc z v ∧ SegmentBetween H (f z) m ∧
    (∀ t : ℝ, t ∈ Icc u v → IsProjection H (f t) (p t)) ∧
    14 * η ≤ dist (p u) (p l) ∧ 14 * η ≤ dist (p v) (p r) ∧
    (∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v → dist (p s) (p t) ≤ 20 * η) ∧
    ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc r v →
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η
```

### Proof

MG 1268–1539. Package exactly the two interval inclusions, segment, projection choice, two gaps and two uniform cross-tail estimates by conjunction. Reflection x ↦ −x exchanges the tails with parameters (−v,−r,−z,−l,−u), using symmetry of distance and of the final product arguments.

## Wave 1 • ReplacementInterpolation

Inputs — Geodesic

### Statement

```lean
theorem existsReplacementInterpolation {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (f : ℝ → X) (n : ℕ) (p : ℕ → ℝ) (hn : 0 < n)
    (hp : ∀ i : ℕ, i < n → 0 < p (i+1) - p i) :
    ∃ g : ℝ → X, (∀ i : ℕ, i ≤ n → g (p i) = f (p i)) ∧
      ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
        t ∈ Icc (p i) (p (i+1)) →
        dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|
```

### Proof

Isometries 2643–2696. For i<n choose a segment between consecutive samples and evaluate it at endpoint distance times (t−p i)/(p(i+1)−p i). The fraction lies in [0,1]. Strict increase on indices ≤n implies that two different closed cells intersect only at a shared knot, where both evaluations are the given sample. Choose any incident cell and use f t outside their union. Check the final knot on cell n−1. Segment isometry gives the formula also at zero image length.

## Wave 1 • SameDeltaExtension

Inputs — TightMetric, TightGeodesic, TightFourPoint, FourPoint, Geodesic

### Statement

```lean
theorem sameDeltaGeodesicExtension (X : Type u) [MetricSpace X] [Nonempty X]
    {δ : ℝ} (hδ : ProductBound X δ) :
    ∃ Y : Type u, ∃ m : MetricSpace Y,
      letI : MetricSpace Y := m
      ∃ i : X → Y, Isometry i ∧ ProductBound Y δ ∧ HasSegments Y
```

### Proof

Lang 3.1, 3.8 and 1.3. Use the subtype of tight functions with sup distance D. Bounded ranges and the coordinate criterion prove nonnegativity, symmetry, triangle and separation by extensionality. Install this metric locally with its induced topology. Evaluation gives D(dist x,dist y)=dist x y. Lift the chosen tight paths pointwise to the subtype and rewrite all distances as D. Transfer the sum inequality with loss 2δ through TightFourPoint and recover ProductBound by FourPoint with the original nonnegativity proof. No universe increase.

## Wave 2 • ThinPolygons

Inputs — SegmentGeometry, FourPoint, Geodesic

### Statement

```lean
theorem thinPolygons {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y z u : X, ∀ A B C : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C x z → u ∈ C →
      Metric.infDist u (A ∪ B) ≤ 4 * δ) ∧
    (∀ x y z t u : X, ∀ A B C D : Set X,
      SegmentBetween A x y → SegmentBetween B y z → SegmentBetween C z t →
      SegmentBetween D x t → u ∈ D → Metric.infDist u (A ∪ B ∪ C) ≤ 8 * δ)
```

### Proof

Gromov_Hyperbolicity, thin_triangles1 through thin_quadrilaterals. On xz take u at coordinate t. If t≤(y|z)ₓ choose w at t on xy. Chain u,z,y,w at x twice to get (u|w)ₓ≥t−2δ, hence d(u,w)≤4δ. Otherwise reverse from z since the complementary products sum to d(x,z). For xt split across xz, using the actual witness from the first triangle, then a second witness if on the diagonal. Pass to infDist only after obtaining membership.

## Wave 2 • ProjectionBounds

Inputs — TriangleSide, FourPoint, Quasiconvex

### Statement

```lean
theorem projectionBounds {X : Type*} [MetricSpace X] {δ K : ℝ}
    (hδ : ProductBound X δ) {G : Set X} (hG : IsQuasiconvex K G)
    {x y px py : X} (hx : IsProjection G x px) (hy : IsProjection G y py) :
    (∀ q : X, q ∈ G → dist x px + dist px q ≤ dist x q + 4 * δ + 2 * K) ∧
    (dist px py ≤ dist x y + 4 * δ + 2 * K) ∧
    (dist px py ≤ max (5 * δ + 2 * K)
      (dist x y - dist x px - dist y py + 10 * δ + 4 * K))
```

### Proof

MG 139–230. For px,q use their K-close witness side and its product-coordinate point m. Then d(x,px)≤d(x,m)+K by projection and ε-approximation in G, while d(x,m)≤(px|q)ₓ+2δ. Expand. Apply the result both ways with q the opposite projection. Adding and bounding the cross distances by paths through x,y gives the additive estimate. Bounding their sum instead by FourPoint gives either 2d(px,py)≤10δ+4K or the stated subtractive branch.

## Wave 2 • ContinuousReplacement

Inputs — ReplacementMesh, ReplacementInterpolation, ReplacementUpper, ReplacementLower

### Statement

```lean
theorem continuousReplacement {X : Type*} [MetricSpace X] (hX : HasSegments X)
    {a b L C : ℝ} {f : ℝ → X} (hf : QuasiGeodesicOn a b L C f)
    (hsep : 2*C ≤ dist (f a) (f b)) :
    ∃ g : ℝ → X, ContinuousOn g (Icc a b) ∧ g a = f a ∧ g b = f b ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      QuasiGeodesicOn a b L (4*C) g ∧ LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C
```

### Proof

Isometries 2324–3161. For C=0 take f directly. Otherwise h=C/L and endpoint separation forces b−a≥h. Up to 2h use one cell. Its speed is ≤2L, the lower estimate is vacuous and its diameter ≤3C gives the upper estimate. At a nearest parameter endpoint the original distance is ≤2C and the interpolated distance ≤3C/2, giving both pointwise and two image bounds. Above 2h use the mesh and interpolation, passing the upper lemma's Lipschitz proof into the lower lemma. Weaken 3C to 4C and use Lipschitz continuity.

## Wave 3 • QuasiconvexThickening

Inputs — SegmentGeometry, ThinPolygons, Geodesic

### Statement

```lean
theorem quasiconvexThickening {X : Type*} [MetricSpace X] {δ : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) :
    (∀ x y : X, ∀ G : Set X, SegmentBetween G x y → IsQuasiconvex 0 G) ∧
    (∀ K r : ℝ, ∀ G : Set X, IsQuasiconvex K G → 0 ≤ r →
      IsQuasiconvex (K + 8 * δ) (⋃ g ∈ G, Metric.closedBall g r))
```

### Proof

MG 41–138. Subsegments give zero. For points in the union choose centers and join them by a K-close witness. Connect each point to its center and take any fourth side. The radial sides stay in the respective balls and G lies in the union. Every point of the three sides thus has infDist ≤K to the union. Transfer along the 8δ estimate by ε-approximation or compact attainment. Empty G has no pairs.

## Wave 3 • ProjectionFirstCrossing

Inputs — ProjectionBounds

### Statement

```lean
theorem projectionFirstCrossing {X : Type*} [MetricSpace X] {δ η K a b d : ℝ}
    (hδ : ProductBound X δ) (hη : δ < η) {G : Set X} (hG : IsQuasiconvex K G)
    {f p : ℝ → X} (hab : a ≤ b) (hf : ContinuousOn f (Icc a b))
    (hp : ∀ t : ℝ, t ∈ Icc a b → IsProjection G (f t) (p t))
    (hd : d ∈ Icc (4 * η + 2 * K) (dist (p a) (p b))) :
    ∃ t : ℝ, t ∈ Icc a b ∧ dist (p a) (p t) ∈ Icc (d - 4 * η - 2 * K) d ∧
      ∀ s : ℝ, s ∈ Icc a t → dist (p a) (p s) ≤ d
```

### Proof

MG 256–486. Uniform continuity gives a finite equal partition with oscillation ≤4(η−δ) throughout each cell. The projected jump between any two times in one cell is ≤J=4η+2K. For prefix control take the infimum of times with distance from p a strictly above d. If there are none take b. Otherwise choose a point strictly before that infimum arbitrarily close to an above-d time, within the continuity scale. This gives ≥d−J and the entire prefix ≤d. The infimum is strictly above a since d≥J. For suffix use precomposition by negation.

## Wave 4 • RadialContraction

Inputs — ProjectionBounds, QuasiconvexThickening, ThickProjection, FourPoint

### Statement

```lean
theorem radialContraction {X : Type*} [MetricSpace X] {δ η C M : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ ≤ η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ x y px py : X} (hG : SegmentBetween G g₀ g₁)
    (hx : IsProjection G x px) (hy : IsProjection G y py)
    {c d : ℝ → X} (hc : SegmentMap c px x) (hd : SegmentMap d py y)
    (hxy : dist x y ≤ 10 * η + C) (hM : 15 * η / 2 ≤ M)
    (hMx : M + 5 * η + C / 2 ≤ dist px x) (hMy : M + 5 * η + C / 2 ≤ dist py y) :
    dist (c M) (d M) ≤ 5 * η
```

### Proof

MG 488–628. The max estimate for G gives d(px,py)≤5η. At either base px or py, all consecutive products of c M,x,y,d M are ≥M by radial projection, the depth bounds and the link bound. Chain twice. With h=d(c M,d M) the two cross distances are each ≥M−4η+h. FourPoint gives 2M−10η+2h≤max(5η+h,2M). Since 2M≥15η both alternatives imply h≤5η. ThinPolygons is unnecessary here.

## Wave 4 • FrameExists

Inputs — TriangleSide, SegmentGeometry, ProjectionFirstCrossing, Geodesic, QuasiconvexThickening, ProjectionBounds, Frame

### Statement

```lean
theorem existsMorseFrame {X : Type*} [MetricSpace X] {δ η u z v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f : ℝ → X} (hz : z ∈ Icc u v) (hf : ContinuousOn f (Icc u v))
    (hlarge : 18 * η < Metric.gromovProduct (f z) (f u) (f v)) :
    ∃ l r : ℝ, ∃ p : ℝ → X, ∃ H : Set X, ∃ m : X, MorseFrame η u l z r v f p H m
```

### Proof

MG 1268–1539. Take m on the endpoint side at the product coordinate from f u. Then P≤d(f z,m)≤P+2δ. Choose nearest points on the compact connector H. Endpoint projection coordinates from f z are ≥P by the triangle inequality and comparison with m, and p z=f z. From either endpoint cross at 18η plus its coordinate excess over P, reflecting on the right. Both prefixes have coordinates in [P−18η,P+2δ], proving the gaps and cross distance. ProjectionBounds toward f z gives each outer image/projection product ≥P−18η−2δ. The projection pair product is the smaller coordinate. Chain twice to lose at most 22η.

## Wave 4 • NearCase

Inputs — Frame, Quasi, Potential

### Statement

```lean
theorem morseNearCase {X : Type*} [MetricSpace X] {η L C u l z r v s t : ℝ}
    (hη : 0 < η) {f p : ℝ → X} {H : Set X} {m : X}
    (hf : QuasiGeodesicOn u v L C f) (hF : MorseFrame η u l z r v f p H m)
    (hs : s ∈ Icc u l) (ht : t ∈ Icc r v)
    (hsH : Metric.infDist (f s) H ≤ 55 * η + 4 * C)
    (htH : Metric.infDist (f t) H ≤ 55 * η + 4 * C) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u)
```

### Proof

MG 1544–1612. Put h=d(f s,f t)≤130η+8C by the projections. Twice the replacement product is ≤L²(h+C)+2C−h from the two upper estimates and the lower estimate between s,t. Since L²−1≥0, substitute the upper bound for h directly. Add 44η for the frame loss and divide by two. This is ≤L²(83η+11C/2)−2η and the exponential correction is nonnegative. This avoids the source's 12η split.

## Wave 5 • DyadicContraction

Inputs — RadialContraction, ProjectionBounds, QuasiconvexThickening, Geodesic, ThickProjection

### Statement

```lean
theorem dyadicContraction {X : Type*} [MetricSpace X] {δ η C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)
    (k : ℕ) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k → 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k)) ≤ 5 * δ
```

### Proof

MG 659–759. Induct generalizing C and both chains. For one link the subtractive branch is ≤10η+C−15η−C+10δ≤5δ. In the successor retract each vertex radially to M=5ηk+15η/2, retaining projections. Consecutive new points are within 5η, so even indices form a chain for k with C=0. Its two extreme projections are unchanged.

## Wave 6 • SegmentExpContraction

Inputs — DyadicContraction, SegmentGeometry

### Statement

```lean
theorem segmentExpContraction {X : Type*} [MetricSpace X] {δ η a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + C / 2 ≤ D)
    {G : Set X} {g₀ g₁ pa pb : X} (hG : SegmentBetween G g₀ g₁)
    {f : ℝ → X} (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - C / 2) * Real.log 2 / (5 * η)))
```

### Proof

MG 760–959. Put k=floor((D−C/2−15η/2)/(5η)), A=L(b−a)/(10η). For A≤2^k use 2^k equal links and retain 5δ. Otherwise take least N with A≤2^N, so 2^N≤2A. Choose projections by compactness, overriding first and last indices separately. Apply the dyadic bound to each of 2^(N−k) consecutive blocks of 2^k links. Sum to get ≤L(b−a)2^(−k), then use k≥(D−C/2)/(5η)−5/2. This gives the factor 4 exp(log 2/2).

## Wave 7 • QuasiconvexExpContraction

Inputs — SegmentExpContraction, ProjectionBounds, SegmentGeometry, QuasiconvexThickening

### Statement

```lean
theorem quasiconvexExpContraction {X : Type*} [MetricSpace X] {δ η K a b L C D : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hab : a ≤ b) (hL : 0 ≤ L) (hC : 0 ≤ C) (hD : 15 * η / 2 + K + C / 2 ≤ D)
    {G : Set X} (hG : IsQuasiconvex K G) {pa pb : X} {f : ℝ → X}
    (hpa : IsProjection G (f a) pa) (hpb : IsProjection G (f b) pb)
    (hf : ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (f s) (f t) ≤ L * |s-t| + C)
    (hfar : ∀ t : ℝ, t ∈ Icc a b → D ≤ Metric.infDist (f t) G) :
    dist pa pb ≤ 2 * K + 8 * η + max (5 * δ)
      (4 * Real.exp (Real.log 2 / 2) * L * (b-a) *
        Real.exp (-(D - K - C / 2) * Real.log 2 / (5 * η)))
```

### Proof

MG 960–1100. Take the K-close witness H joining pa,pb. infDist to H is ≥D−K by ε-approximation. Project endpoints onto H and apply segment contraction there. Each new projection q costs ≤4δ+K to reach the corresponding old one by ProjectionBounds on H toward that old point and d(f a,pa)≤d(f a,q)+K (likewise b). Add both errors.

## Wave 8 • CylinderSearch

Inputs — ProjectionFirstCrossing, ThickProjection, ProjectionBounds, SegmentExpContraction, QuasiconvexExpContraction, QuasiconvexThickening, Geodesic

### Statement

```lean
theorem morseCylinderSearch {X : Type*} [MetricSpace X] {δ η L C u l d : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    (hL : 1 ≤ L) (hC : 0 ≤ C) (hul : u ≤ l) (hd : 55 * η + 4 * C ≤ d)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁) {f p : ℝ → X}
    (hf : ContinuousOn f (Icc u l))
    (hup : ∀ s t : ℝ, s ∈ Icc u l → t ∈ Icc u l → dist (f s) (f t) ≤ L * |s-t| + C)
    (hp : ∀ t : ℝ, t ∈ Icc u l → IsProjection G (f t) (p t))
    (hfar : ∀ t : ℝ, t ∈ Icc u l → d ≤ Metric.infDist (f t) G)
    (hgap : 14 * η ≤ dist (p u) (p l)) :
    ∃ k : ℕ, ∃ s t : ℝ, s ∈ Icc u t ∧ t ∈ Icc u l ∧
      Metric.infDist (f s) G ≤ ((2 : ℝ) ^ (k+2) - 1) * d ∧
      5 * η ≤ 4 * Real.exp (Real.log 2 / 2) * L * (t-s) *
        Real.exp (-((2 : ℝ) ^ k * d - C / 2 - (if k = 0 then 0 else 8 * η)) *
          Real.log 2 / (5 * η))
```

### Proof

MG 1624–1985. Write B=2^k d, K=0 at zero and 8η otherwise. On a prefix ending at t maintain depth ≥2B−d and projected endpoint gap ≥14η+7K in the radius B−d union, using fixed radial lifts. Initially t=l. Cross at 9η+4K to w. If some s≤w in the prefix has depth ≤4B−d, the s,t gap is ≥5η+3K. Apply segment contraction at zero or quasiconvex contraction otherwise on [s,t] at depth B. The additive loss is 3K and 5δ<5η forces the required branch. Otherwise the prefix through w has next depth. Its current gap ≥5η+2K excludes the small ProjectionBounds branch for the next lifts projected back to the current union. Their separation is ≥2B−5η−2K≥70η. Iterate. Infinite continuation contradicts finite depth at u.

## Wave 9 • PotentialGain

Inputs — NearCase, CylinderSearch, Frame, Potential

### Statement

```lean
theorem morsePotentialGain {X : Type*} [MetricSpace X] {δ η L C u l z r v : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f p : ℝ → X} {H : Set X} {m : X} (hf : QuasiGeodesicOn u v L C f)
    (hcont : ContinuousOn f (Icc u v)) (hF : MorseFrame η u l z r v f p H m) :
    Metric.gromovProduct (f z) (f u) (f v) ≤ morsePotential η L C (v-u) ∨
    ∃ s t : ℝ, s ∈ Icc u z ∧ t ∈ Icc z v ∧
      t-s + η / (4*L) ≤ v-u ∧
      Metric.gromovProduct (f z) (f u) (f v) ≤ Metric.gromovProduct (f z) (f s) (f t) + 22 * η ∧
      morsePotential η L C (t-s) + 22 * η ≤ morsePotential η L C (v-u)
```

### Proof

MG 1612–2007. Attain both minima by continuity. If either exceeds 55η+4C orient the larger d on the left by reflection, and let y attain the other minimum. For CylinderSearch output k,s,t put B=2^k d. The new pair is t,y. The frame and quasi lower bound give y−s≤L(4B+20η+C)≤L(4+20/55)B using d≥55η+4C. With α=3/25 and K the potential decay, K(y−s)≤αB log 2/(5η). Also B−C/2−(if k=0 then 0 else 8η)≥(1−α)55η+αB by splitting k. Thus 5η≤4L·2^(−459/50)(t−s)exp(−K(y−s)). This forces t−s≥η/(4L). Multiply by 22/5 and use K(t−s)≤exp(K(t−s))−1 and y−s≤v−u. The coefficient becomes exactly 3200 L²η·2^(−459/50)/log 2. Apply the frame comparison and undo reflection.

## Wave 10 • ForwardTracking

Inputs — FrameExists, PotentialGain, TriangleSide, Potential

### Statement

```lean
theorem continuousForwardTracking {X : Type*} [MetricSpace X] {δ η a b L C z : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) (hz : z ∈ Icc a b) :
    Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 91 * η)
```

### Proof

MG 1193–1267 and conclusion of aux1. Induct on n bounding the span by nη/(4L), generalizing both endpoints around z. Products ≤18η are covered by the constant term. Otherwise form a frame and apply PotentialGain, whose second branch is impossible at zero and uses the predecessor on the restricted interval. Choose n by Archimedean growth. Bound the coefficient by 8L²η using log 2≥0.693 and 2^(9/50)≥1+x+x²/2 for x=(9/50)log 2. Drop the subtracted exponential and add 2δ by TriangleSide.

## Wave 11 • ContinuousTracking

Inputs — ForwardTracking, ReverseTracking

### Statement

```lean
theorem continuousMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤
      L ^ 2 * (11 * C / 2 + 92 * δ)
```

### Proof

MG 2345–2470. At each path point take η down to δ by continuity of the affine right side, including δ=0. ReverseTracking adds δ≤L²δ. Both images are nonempty by endpoint membership, so the two infDist bounds give the Hausdorff conclusion.

## Wave 12 • GeodesicTracking

Inputs — ContinuousReplacement, ContinuousTracking

### Statement

```lean
theorem geodesicMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L^2 * (C+δ)
```

### Proof

MG 2471–2554. At endpoint distance ≤2C the span is ≤3LC and both images lie within 4L²C of the common initial point. Otherwise apply the replacement and continuous result to the same segment. Chain directed approximations via the replacement image (bounded by continuity on a compact interval), obtaining 2C+L²(22C+92δ)≤92L²(C+δ). Avoid a real Hausdorff triangle application without first establishing finite distances.
