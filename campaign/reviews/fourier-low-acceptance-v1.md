# fourier GE-S2-low acceptance review v1

## Identity and provenance

- Reviewer: Dispatch ctx_5e12bd5a359d, Task task_0fb8949994ea (Lead 7), Orca session orca_session_id:0db98841-eb7a-4995-bd80-7457f4751cd8
- Configuration: claude / claude-opus-5-5 / medium, role reviewer, stage acceptance
- Independence: I authored nothing in the fourier package and made no proof contribution.
- Date: 2026-12-14

## Reviewed versions

Candidate commit (manifest commit for the integration run is recorded inside the manifest):

3e31f5c713b46392abc7eb57ab76a6fc72adc23e

File hashes on the candidate blobs, computed by `campaign_ops.py receipt-hashes --commit 3e31f5c713b46392abc7eb57ab76a6fc72adc23e <paths>`:

sha256 e4e8a09e153fa32588bf5db4bb3f07d000af7af5eb21228af31811c5dc9834a7  blueprint/nodes/GE-S2-low.md
sha256 608dad56ebe9b78b8187328b940e61744789d327cb0420da640fd8b9da8adf80  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/LowModes.lean
sha256 dded0439f24014622368f40d0a6d7073fbb5bfd9e13f0b64ac26ac9b7dd9141c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/LowModes.lean
sha256 967f7e5e6ee418034a42d761d308cf880072b01488c863201bd4cd49ecdda107  campaign/reviews/fourier-low-integration.json
sha256 b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376  overleaf/sections/02-preliminaries.tex
sha256 d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99  paper/sections/02-preliminaries.tex

These three Lean/node files are unchanged between the candidate and main HEAD (`git diff --stat` empty, no uncommitted change). Fingerprint n1:00000000d2ef76de as recorded and live in the manifest's `fingerprints` check (not recomputed).

## Mechanical evidence reused (not repeated)

The integration manifest (sha256 above) reports PASS for status, node-gates, lean (`GE-S2-low: proved`), fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes and config-pins, with `conditional_on: {}`. I did not run `lake build` or any rebuild.

## Commands I executed

- `lake env lean .lake/logs/fourier-low-acceptance/Axioms.lean` (single scratch file over existing oleans, log `formalization_Yangyang/.lake/logs/fourier-low-acceptance/axioms.log`, exit 0):
  - `'GrassmannianYangyang.lowModes' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianYangyang.Provider.lowModes' depends on axioms: [propext, Classical.choice, Quot.sound]`
  - `'GrassmannianEquidistribution.SmoothMetric.integral_disintegrate_admissible' depends on axioms: [propext, Classical.choice, Quot.sound]`
- A targeted import-graph walk from `GrassmannianYangyang.Provider.Paper.LowModes` (reads only the `import` lines of each reached module file; no recursive grep): 2462 modules reached, 0 module names containing the substrings "Lemma_2_6" or "ModePairing".
- From inside `formalization_Yangyang/`: `check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S2-low.md`, exit 0:
  - `OK ../blueprint/nodes/GE-S2-low.md: 37 name(s) resolved, 0 unresolved`
  - `OK check-names: 1 file(s), 37 distinct name(s), 37 found in sources, 0 by Lean probe, 0 unresolved`
- `git log` of the node, frozen and provider files.

## Findings by check

### 1. Source fidelity: PASS

Source overleaf/sections/02-preliminaries.tex:167-204 (lem:positive-modes and its proof) says that for μ∈P_g the hypotheses of the lemma hold: μ is real, Xμ=0, μ₀=1, μ₁=0. The proof gives a_k(y)=∫e^{-ikθ}dμ_y, μ_k=a_k e^{ikθ} a.e., a_0=1, |a_k|≤1 and a_k=(-1)^k a_k, so odd modes vanish. paper/sections/02-preliminaries.tex:106-123 gives the same content: disintegration over normalized area, Xμ=0, μ_k=a_k(x)e^{ikθ}, |a_k|≤1, μ₀=1, μ_k=0 for odd k by reversal. The F/u series part belongs to the consumer GE-L2.6 and is outside this node.

How the frozen `GrassmannianYangyang.lowModes` corresponds to the source:
- "real": `IsRealDistribution o (pairing μ)`.
- "Xμ=0 distributionally": `WeakFirstIntegral o (pairing μ)`.
- "distribution": `(verticalModes g o u).1`, which is `IsDistribution o u` (Frozen/Paper/VerticalModes.lean:34).
- "μ₀=1 relative to Liouville": `HasMode o u 0 (pairing (liouville g))`.
- "μ₁=0", and odd modes in general: `HasMode o u 1 0` and `Odd k → HasMode o u k 0`.
- "μ_k=a_k e^{ikθ}": `HasMode o u k (functionPairing (liouville g) (g.modeDensity o μ k))`. Here `modeDensity k z = ∫ angleCharacter o k (w,z) dκ_{πz}(w)`, where the character of the angle from w to z is e^{ik(θ_z−φ_w)}. This equals e^{ikθ}∫e^{−ikφ}dκ_x = a_k e^{ikθ}, which matches the source's negative-phase convention.
- "|a_k|≤1 a.e.": proved everywhere (`∀ z, ‖modeDensity‖ ≤ 1`). This is stronger than the source and harmless.

This agrees with the earlier statement review (ctx_5dd555bf6c72). I found no mismatch.

### 2. Provider route and no wrapping: PASS

The provider imports only `Dynamics.Flow.Generator`, `Jacobi.FirstIntegral`, `Surface.FlowEquation`, two Mathlib modules and `TauCeti...Bind`, together with the frozen module's public imports. Neither the direct imports nor the transitive closure (walk above) contains `Paper.Section02.Lemma_2_6.Admissible`, `Lemma_2_6.Generator` or `Section03.Proposition_3_4.ModePairing`. No declaration from those modules is called.

The five reference results are re-proved in the provider file:
- `zero_admissible` → `hasMode_zero_of_admissible`
- `odd_admissible` → `hasMode_odd_of_admissible`
- `firstIntegral_admissible` → `weakFirstIntegral_of_admissible` with the orbit-derivative helpers
- `modeDensity_bound` → `modeDensity_norm_le_one`
- `pairing_modeDensity` → `hasMode_modeDensity_of_admissible`

These satisfy msg_54c1f3f45341. GE-X-blpSmoothProjection is not used. `integrable_dualMode` gets integrability of `dualMode o k f` from joint continuity on the compact space `UnitSphere g × AddCircle (2π)` and Fubini (`integral_prod_left`). That is all the pairing with a probability measure needs.

The mathematical route is correct:
- Flow invariance and `integral_generator_eq_zero` give the weak first integral.
- The canonical fibre kernel (Markov everywhere) gives the everywhere bound.
- `integral_disintegrate_admissible` plus `conditional_admissible` (a.e. fibre support) together with `map_turn_haar` and `angleCharacter_from_turn` give the mode pairing.
- Pushing forward along the area projection and using `Measure.integral_bind` gives mode 0.
- Reversal invariance together with `dualMode_turn_pi` gives odd modes.

### 3. Unconditionality: PASS

The node's proof_inputs are [GE-S2-disint, GE-S2-generator], both audited. The manifest has `conditional_on: {}`. The axioms are exactly [propext, Classical.choice, Quot.sound] for both the frozen and the provider declarations. This is my own `#print axioms` run, quoted above.

### 4. Chronology: PASS

The frozen module was first committed at 44ce31d51 (statement candidate) and frozen at ea33603ae4 on 2026-12-13 20:32. The provider was first committed at 23a6878c6 on 2026-12-14 02:21, after the freeze. The node's statement and frozen body are unchanged since the freeze; the manifest's freeze-to-current check confirms this.

### 5. Name check: PASS

37 names resolved, 0 unresolved (output above).

## Non-blocking findings

- N1 (prose): Proof Step 3 of `blueprint/nodes/GE-S2-low.md` still says dualMode(k,f) is "smooth by [GE-X-blpSmoothProjection]". After adf4f5a12 that node is no longer a proof input, and the Lean route does not need smoothness, only continuity and integrability. I recommend the coordinator reword Step 3, for example: "continuous, hence integrable against μ; smoothness is not needed". The Lean correspondence section is already accurate.
- N2 (prose vs Lean): Step 1 describes extending tests radially to the tangent bundle before applying GE-S2-generator. The Lean proof instead differentiates angular-frame tests along unit orbits and applies the reference library lemma `integral_generator_eq_zero`. It uses the canonical-kernel lemmas `integral_disintegrate_admissible` and `conditional_admissible` instead of the existential frozen `disintegrationAdmissible`. The mathematical dependencies match the declared proof_inputs, and the Lean correspondence documents the route. I have no objection.
- N3 (quality): `modeDensity_norm_le_one`, `measurable_modeDensity_aux` and `modeDensity_turn_aux` are verbatim copies of `SmoothMetric.modeDensity_bound`, `measurable_modeDensity` and `modeDensity_turn` from `Paper/Definitions/Fourier/ModeDensity.lean`, which the frozen module already imports publicly. The duplication follows the instruction in msg_54c1f3f45341 but is redundant. I do not count it against acceptance.

## Verdict

- GE-S2-low: **PASS** (unconditional; no external stubs).

## Not checked

- Full build and global axiom audit (remote_verify.py).
- I did not recompute fingerprints and did not rerun the manifest's mechanical checks.
- I did not check the reference-library proofs of `integral_disintegrate_admissible`, `conditional_admissible`, `integral_generator_eq_zero`, `map_turn_haar`, `dualMode_turn_pi` or `angleCharacter_*` beyond their axiom closure. The axiom closure was checked for `integral_disintegrate_admissible` directly, and for the rest transitively through `Provider.lowModes`.
- I did not review the other fourier nodes.
- paper/sections/01-introduction.tex:114-117 was read only as context (reversal symmetry motivating vanishing of the first mode).
