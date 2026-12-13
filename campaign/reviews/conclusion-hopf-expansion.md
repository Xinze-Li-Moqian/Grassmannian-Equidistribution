# Expansion review: GE-S6-Hopf (package conclusion)

- Reviewer: Dispatch `ctx_27fdd043f0ee`, Task `task_3819d15e5017`; agent claude, model claude-opus-5-5, effort medium, role reviewer, stage expansion. I wrote nothing in the conclusion package.
- Source lead Task: task_fe941e125b86 / Dispatch ctx_58bf1285d338 (paper Run run_cef001381d97).
- Candidate commit: 6aa62cf2cc9a149effbe719b9f17c4519381e6b7 (Expand the orientation-free Hopf curvature argument). The node file in the working tree has no diff against the candidate (`git diff --stat 6aa62cf2cc9a -- blueprint/nodes/GE-S6-Hopf.md` printed nothing).
- Date: 2026-12-13

## Verdict

**GE-S6-Hopf: PASS (expansion).** Every step is correct. Each frozen input states the exact case used. A formalizer can work from the node alone. One advisory, A1, is about labelling and does not block the sketch.

## Hashes

Computed by `campaign_ops.py receipt-hashes --commit 6aa62cf2cc9a149effbe719b9f17c4519381e6b7 ...`:

```
sha256 0d853cf1f2c81e4c88ebe097aeb3367b87e18021b8d7cc47deda976d7424af6f  blueprint/nodes/GE-S6-Hopf.md
sha256 22987bfe93dd212328b52fa019f3668b70ae9af97af9f407e1b706564add4734  audit/CLOSING_LEMMA.md
sha256 97094e7404431a9765048982b83f1c6249507754c09c51d2ac4ff167239d2b75  paper/sections/06-conclusion.tex
sha256 751fe64a951c9b0e6b750973c8395ca30f460bdea177e4d003dcaf0e2a8bfa58  blueprint/nodes/GE-S2-segment.md
sha256 447915f9af54cea8484853c013df47b88361225cda873b8cf1dd167f57e84767  blueprint/nodes/GE-S2-liouville.md
sha256 300b00597ec3b998f201775d4ba5774528c99e8762821561731e9852ac80380e  blueprint/nodes/GE-D2-index.md
sha256 2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178  blueprint/nodes/GE-D1-region.md
sha256 33238d2c4b68aa3f3314b05a30749c02e8d1734fc9eb018314b9f00fa821bd5b  blueprint/nodes/GE-D1-area.md
sha256 70aac30fcdac40012f823af3339e5590fd4817136343778a278391cd6f910882  blueprint/nodes/GE-D1-admissible.md
sha256 9bb30521f762ebcb9e6be117a9ea23216d167eae31670c556aae7f91b6a12222  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/HopfCurvature.lean
sha256 7941fcce070a7c106d27f4decb3dfaa0cac3a9568fafc72c987b4e37f06fcc20  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ConjugateDirectionIffNegativeIndex.lean
sha256 e0b56ec74a1397dd8fb5b2fb28f1a1014d06bfa3a1c0f1fab6b573d6a59624a8  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LiouvilleAdmissible.lean
sha256 e958827241f46d29f52d57dc2d69978ffe319b65713c201cfb77413a9c1f2ac5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/NormalIndex.lean
```

## Mechanical checks

- `check_blueprint.py --proof-layout GE-S6-Hopf` printed `ok GE-S6-Hopf: Proof layout as the sketch gate requires` (exit 0). The sketch gate would accept this layout.
- `check_blueprint.py --review` for GE-S6-Hopf, GE-S2-segment, GE-S2-liouville and GE-D1-area printed `FAIL ...: module file(s) not found` and gave no statement text. The checker looks for the modules under a root `GrassmannianYangyang/` directory. The files are in `formalization_Yangyang/GrassmannianYangyang/`. I therefore read the frozen Lean files directly at those paths, and followed the `abbrev` bodies into the `formalization/GrassmannianEquidistribution` library they reuse. This is a checker-path observation, not a finding against the node. For GE-D1-region, `--review` failed on a constitutional-review gate. I read its Lean body directly as well.
- I made no `--check-names` call, because the node cites no report or packet.

## Frozen inputs against the exact case used

- **GE-S2-segment** (`conjugateDirection_iff_negativeIndex`). For each `z : UnitSphere g` it states `HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)) ↔ ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0`. Here `normalIndex g z b = ∫ t, (deriv b t)^2 - scalarCurvature(base(flow t z))/2 * b t ^ 2`. This is the exact case Step 1 uses: real smooth compactly supported b, full parameter line, K = Scal/2, and the actual unit bundle and flow. Step 1 uses only the ← direction.
- **GE-D1-region** (`NoConjugatePoints`, which unfolds to `SmoothMetric.noConjugatePoints`). Its body is `∀ z : g.Sphere, ¬ HasConjugatePoints I (fun t ↦ g.base (g.flow t z))`, with the same `RiemannianBundle` instance. This is literally the negation of the left side of segment. Step 1's contradiction therefore needs no reduction, and `¬(normalIndex < 0)` gives `normalIndex ≥ 0` directly.
- **GE-S2-liouville** (`liouvilleMemAdmissible : liouville g ∈ admissible g`). `admissible g` is `admissibleProbabilities g.flow g.reverse g.base g.areaProbability` on `g.Sphere`, the actual unit bundle, with no reference-bundle transport. `IsAdmissible` gives `flowInvariant t : μ.map (φ t) = μ` for every real t and `areaProjection : μ.map π = area`. Here `g.areaProbability = g.area.normalize`, which is dA_g/A_g. Both properties that Step 1 attributes to this input follow from these bodies. The statement has no orientability hypothesis. `liouville` and `admissible` require `[Nonempty M]`, which the Hopf statement's `[ConnectedSpace M]` supplies.
- **GE-D1-area** (`area g : FiniteMeasure M`, the Riemannian volume). Finite mass comes from the type. Step 4 uses positivity of A_g, and Step 5 uses full support. Both exist in the library as `SmoothMetric.area_ne_zero` (under `[Nonempty M]`) and `area_open_pos` / `areaProbability_open_pos` (`IsOpenPosMeasure`). The node justifies them as "full support of metric area", which is correct.
- **Flow as velocity lift** (Step 2). The library has `UnitTangent.velocity_lift`: `(flow t z).val` is the velocity of `maximalGeodesic` at time t. So d/dt f(π φ_t z) = df(φ_t z) follows from the definition, as Step 2 claims.
- **Target statement** (`hopfCurvature`). The conclusion is `∫ Scal/2 d(area g) ≤ 0 ∧ (… = 0 → ∀ x, Scal x / 2 = 0)`. It uses unnormalized area, which matches Step 4's final multiplication by A_g, and pointwise vanishing, which matches Step 5. There is no orientability hypothesis.

## Mathematics, step by step

1. **Orientation-free segment use.** The index involves only the scalar K along the parameter line. A parallel unit normal exists along any line on either orientation type, and the frozen `normalIndex` needs no normal at all. Liouville invariance and the marginal come from an orientation-free statement. Correct.
2. **Cutoff derivative.** D_f(z) = df_{πz}(z) is continuous on the unit bundle and is bounded by compactness. The chain rule identity holds by velocity lift. K∘π is continuous. Correct.
3. **Averaged index.** The test is b = ρ(t/T)F(φ_t z) and its derivative is b' = T⁻¹ρ'(t/T)F + ρ(t/T)D_f. Expanding:
   - (b')² = T⁻²ρ'²F² + 2T⁻¹ρρ'FD_f + ρ²D_f².
   - The integrands are jointly continuous and supported in (T·supp ρ) × S_gM, which is compact. Fubini therefore applies, and z ↦ I_z is continuous, hence integrable.
   - Flow invariance makes each z-integral of the form ∫h(φ_t z) independent of t.
   - The time factors are ∫T⁻²ρ'(t/T)² dt = c₁/T, ∫T⁻¹ρρ'(t/T) dt = ∫ρρ' = 0, and ∫ρ(t/T)² dt = Tc₀.
   - This gives 0 ≤ (c₁/T)∫F² + Tc₀∫(D_f² − K∘π F²). Dividing by Tc₀ leaves a first term c₁/(c₀T²)∫F², which tends to 0.

   I checked the arithmetic and it is correct.
4. **Sign.** With f = 1, ∫K∘π dm_g ≤ 0. The marginal gives A_g⁻¹∫K dA_g, and multiplying by A_g ∈ (0,∞) gives the sign. Correct.
5. **Quadratic equality argument.** With f_s = 1 + sK, F = 1 + sK∘π and D = sD_K. Then −K∘π F² = −K∘π − 2s(K∘π)² − s²(K∘π)³. Using ∫K∘π = 0, Step 3 gives 0 ≤ −2sB + s²A. I checked this.
   - If B > 0, take s = B/(|A|+1). Then s|A| < B, so −2sB + s²A ≤ s(−2B + s|A|) < −sB < 0, a contradiction. Hence B = 0.
   - The marginal then gives ∫K² dA_g = 0. Continuity of K and full support give K ≡ 0.

   Correct, and complete for every real A.

The node does not take the time limit for each z separately. It averages first and then lets T → ∞, so no pointwise limit claim is needed. Neither Gauss–Bonnet nor the orientation cover is used. This is consistent with the "either orientation type" clause of the statement.

## Comparison with the source

- Paper §6 (lines 3–7) cites Hopf p. 47 for the sign and the equality case, and treats nonorientable surfaces through the orientation cover.
- audit/CLOSING_LEMMA.md (III.H, "Euler characteristic check") sketches the averaged-index argument with tests f on S_gM, followed by "Take f=1 and use Gauss–Bonnet" and "Equality forces ∫Kf dm=0 for every f by varying the constant in both directions".
- The node keeps the audit's route with base tests f∘π, which is enough. It drops Gauss–Bonnet, which is unnecessary for the integral statement. It replaces the audit's compressed equality sentence with the explicit quadratic argument f = 1 + sK, which proves ∫K² = 0 directly. That is mathematically sound and strictly clearer than the source.

## Findings

- **A1 (advisory, labelling, non-blocking).** Open issues has one entry, `[note] The audit proof replaces the citation to Hopf p. 47.` The node fills a source gap in two ways:
  - It supplies a proof where the paper cites Hopf, without the paper's orientation-cover reduction.
  - It replaces the audit's compressed "varying the constant in both directions" with the f = 1 + sK quadratic argument.

  Under blueprint README "Expanded proof", this is better recorded as `- [filled] ...`, naming both points, rather than `note`. The mathematics is unaffected. I do not treat this as a FAIL, because the existing line already records the provenance.
- **Observation (not a node defect).** `check_blueprint.py --review` does not find the frozen modules under `formalization_Yangyang/`. Reviewers of other nodes will hit the same issue.

There are no FAIL findings.

## Not checked

- I did no compilation and ran no Lean. I read only the Lean statements and bodies listed above. I did not check provider proofs or the axiom closure.
- The proof is conditional on the external stubs GE-X-liouville and GE-X-morseIndex, as the brief records. I did not review those stubs.
- I did not re-review statement fidelity, which the prior statement review covers. I did look at the target Lean statement, and it matches.
- I did not consult Hopf's paper (p. 47) itself.
