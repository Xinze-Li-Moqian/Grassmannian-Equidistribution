# Lead 2: GE-S3-transverse acceptance review (v1)

- Reviewer identity: `ctx_c1dac309137c` (Dispatch). Agent claude / model claude-opus-5-5 / effort medium, role reviewer, stage acceptance. Task `task_960b040b0b54`, worker session `orca_session_id:d04c68ca-a775-4829-a293-8fced74de2e0`.
- Independence: I authored nothing in the analytic package and made no proof contribution. The recorded authors are codex/gpt-6.3-astra (ctx_f2436e50323e, ctx_621695412063, ctx_e7ae844b6193, ctx_8faa6c2760cb).
- Reviewed candidate: `fa9701f8cbf14bdec8ddbf34f23f3f41e3c1614b` on `formalize-thm11`. Integration manifest PASS at `cec5c0c6d6c51d9f9efe12029e273c4e40817a4b`.
- Date: 2026-12-14.

## Verdict

| Node | Verdict | Conditional on |
| --- | --- | --- |
| GE-S3-transverse | **PASS** (conditional; not complete) | GE-X-abbondandoloMajer, GE-X-symplecticReturn |

GE-S3-transverse is accepted as proved modulo exactly these two registered external stubs. It is not complete, and it cannot be audited while either stub remains.

## File hashes at the candidate

Computed by `campaign_ops.py receipt-hashes --commit fa9701f8cbf14bdec8ddbf34f23f3f41e3c1614b ...`. `git diff fa9701f8c` on the node, frozen and provider files is empty, so the working tree matches.

```
sha256 621f73e7191f443fd46c829b6f6c241217b1834912783159a30057bb1c948940  blueprint/nodes/GE-S3-transverse.md
sha256 2c66dd9708b446f1204b1f39a7fcb416497e032c4eb9ebdde265a63d7ca21698  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Crossings.lean
sha256 6004a525c61b851eeff572d0f2b37af3c70e616ec0b1e30eda91ed6e8011412c  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crossings.lean
sha256 d80ec12152cbf23cf12dd7a1228d912617d6ae8cc6bf07b41ba1a6b5ee9ab911  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crossings/SmoothBox.lean
sha256 505dc7e4daef554d05ee43136fcee7ef943306703e1ab09e9955c9e8943b1086  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Crossings/Trapping.lean
sha256 09359de392769fec1531dbc4bc248c28093faeb2438d2621b08b232b74a95d2d  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalStableGraph.lean
sha256 27773ab83c461ffaaa56b1fc6b43063f965bfb34fd1cea6dd47446fc2adb9fd5  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ExternalSymplecticReturn.lean
sha256 1b019b15bf6091cc41225d03ca7a6792bebca0e26be4b629bffdc33fad87dbb0  blueprint/nodes/GE-X-abbondandoloMajer.md
sha256 4a78139105828d8f756777bc59aafca85e9e6561c097b822947d8fe3718ba052  blueprint/nodes/GE-X-symplecticReturn.md
sha256 810433a026a0202f8523af60608782fdad37b686b58330525358fdac8c784922  campaign/reviews/lead2-transverse-integration-v1.json
sha256 afcfffc5aa4e15c5dbbe34eba2c501d53b964e23f5af6f5734b3d857bc2b5948  campaign/reviews/analytic-transverse-expansion-v1.md
sha256 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8  paper/sections/03-conjugate-points.tex
sha256 37b3d2eb86ab139109684112a3c130914b77a1080c8e0a81b71fe757fb211efa  formalization_Yangyang/GrassmannianYangyang/Library/Dynamics/SymplecticFlowBox.lean
```

## Mechanical baseline (reused, not repeated)

The integration manifest `campaign/reviews/lead2-transverse-integration-v1.json` (sha256 above, schema `campaign-integration-manifest/v2`) reports verdict PASS. These checks pass: status, node-gates, lean, fingerprints, freeze-to-current, review-chronology, import-closure, provider-chronology, file-hashes, source-provenance, quality, joint-import, holes and config-pins. Its `conditional_on` lists exactly `GE-X-abbondandoloMajer` and `GE-X-symplecticReturn`, and the status note reads "formalized, conditional on external stub(s) GE-X-abbondandoloMajer, GE-X-symplecticReturn". I did not rerun `--lean` or the build.

## Findings, one by one

### 1. Source fidelity of the frozen statement: PASS

Source: paper/sections/03-conjugate-points.tex:176–192. The source works in analytic section coordinates with p=(0,0) and the local stable curve y=0. It says: "Successive returns of the forward tail of the transverse homoclinic give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global unstable arcs cross the local stable curve transversely … The argument allows negative multipliers."

The frozen statement `GrassmannianYangyang.crossings` (Frozen/Paper/Crossings.lean) matches it piece by piece:
- Analytic coordinates, p at the origin, stable curve y=0: given by `he`. This bundles `ReturnChart`, `AnalyticAt` of the Poincaré germ, an analytic slice, and `∃ r>0, ∀ᶠ x near 0, x ∈ trappedStable (e.poincare T) r ↔ x.2 = 0`. Here `trappedStable` (GrassmannianEquidistribution/Dynamics/Flow/Saddle.lean:24) is the set of points whose forward iterates stay in the closed r-ball and converge to 0. That is the local stable set, so the hypothesis says exactly that "the local stable curve is y=0".
- Distinct, nonzero, tending to 0: `Function.Injective x`, `x n ≠ 0` and `Tendsto x atTop (𝓝 0)`.
- A global unstable arc through (x_n,0): a curve `c` with `c 0 = (x n,0)`, `ContDiffAt ℝ 1 c 0`, and `∀ᶠ t near 0, Approaches φ p (e.slice (c t)) atBot`. `Approaches` (Asymptotic.lean:18) is convergence to the orbit's neighbourhood filter, so this says the points of the arc approach Γ backward in time.
- Crosses y=0 transversely: `(deriv c 0).2 ≠ 0`.
- Negative multipliers allowed: `HyperbolicReturn` (Multipliers.lean:42) only excludes modulus one. It imposes no sign.

The consumer GE-P3.4 needs exactly this: u is constant along each arc (via `Approaches` plus invariance), and dividing by y^m and passing to the limit at the crossing needs C¹ and a nonzero second velocity component. The hypotheses `ha : g.IsAnalytic`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace` and `ConnectedSpace` are unused by the provider (it discards them with `have _ := …`). They mirror the source context, so they are harmless. Before the freeze, the statement review `campaign/reviews/analytic-bridges-statement-v1.md` (ctx_c76aff2037d2) passed. I agree with it.

### 2. External stubs: list and fidelity: PASS

- Transitive external inputs: `proof_inputs: [GE-X-symplecticReturn, GE-X-abbondandoloMajer]`, both `external: true`. The provider imports `Frozen.Paper.ExternalSymplecticReturn` and `Frozen.Paper.ExternalStableGraph`. It also imports the shared library module `GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox`, which imports the same `ExternalSymplecticReturn` stub and derives the old predicate `GrassmannianEquidistribution.External.SymplecticReturn` from it (SymplecticFlowBox.lean:703–718). That predicate's module (formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean) contains only `def`/`theorem`s with no `sorry`. A targeted `rg sorry|admit|axiom` over the three provider files returns nothing. No third stub enters.
- `externalStableGraph` (GE-X-abbondandoloMajer): this is Abbondandolo–Majer Thm 3.1 for a Cᵏ (k ≥ 1, ω allowed via `WithTop ℕ∞`) open partial homeomorphism of A×B fixing 0, with derivative `(a,b)`, ‖a‖<1 and ‖b⁻¹‖<1. On `A × B` Lean uses the max norm, matching the adapted maximum norm in the node's Conventions. For small r it gives a Cᵏ graph `w` with w(0)=0 and Dw(0)=0, equal to the set of points whose iterates stay in the closed r-ball and converge to 0. This is the cited W^s_{loc,r} statement. Requiring convergence on the right is harmless, since the theorem asserts it. Faithful.
- `externalSymplecticReturn` (GE-X-symplecticReturn): this is the Contreras §2 construction: a section σ tangent to ker λ_θ = θ⊥⊕θ⊥ via the horizontal/vertical splitting, a local return P with inverse Q, a differentiable hitting time δ with δ(0)=a, preservation of dλ by D₀P, and the Jacobi-field identity. Faithful. It passed its third statement review (ctx_3541524a39d7).

### 3. Each cited input states the exact case used: PASS

- Step 2a, `hyperbolic_saddle_diagonalization` (SmoothBox.lean:514): it obtains a regular section `d` with an Ω-preserving derivative via `symplecticReturn_of_external`. It identifies `Q` with `d.poincare T` near 0, using `flowCoords_shift` and the hitting identity, and gets det = 1. It moves to `e` through `Regular.transition_equiv`/`deriv_commutes`, then excludes modulus one through `hasMultiplier_iff` and `HyperbolicReturn`. This is the "project application outside the stub" exactly as the stub node describes it.
- Steps 2b/2c, `unstable_graph_of_hyperbolic`/`stable_graph_of_hyperbolic`: these apply `externalStableGraph 2` to the conjugated local saddle homeomorphism built by `build_reversed_saddle_homeo`. All hypotheses (C², diagonal derivative, norms below 1) are discharged from the eigenbasis. See the nit in finding 7 about k=2 versus "analytic order".
- `HasTransverseHomoclinic` (Homoclinic.lean:33) is unpacked into q ∉ orbit, `Approaches` atTop and atBot, a probe Φ that is differentiable at q and kills every forward `BranchCurve`, and a reverse `BranchCurve` d with nonzero probe derivative. All of this follows from the Lean bodies of `TransverseBranches` and `BranchCurve` (WeakTransversality.lean:32–42). No unproved property is attributed to these definitions.

### 4. Mathematical route: PASS

The provider follows the expanded Proof step by step:
- Steps 1–2: smooth ambient extensions of `e.project`/`e.clock`, the saddle diagonalization, and the stable and unstable graphs.
- Step 3: trapping and late visits (`Trapping.lean`: `orbit_trap`, `trapped_of_stableBranch`, `approaches_of_trapped`, `exists_late_trapped_visit`).
- Step 4: `smooth_unstable_arc`, a C² arc D through q with the same nonzero probe derivative whose points approach Γ backward.
- Step 5, `exists_transverse_crossing_lt`: at a late forward visit, `c u = Ep(φ_t(D u))`. The mark (x,0) has x ≠ 0 because q is off the orbit. Transversality is proved by contradiction (`transverse_deriv_ne_zero`): if (deriv c 0).2 = 0, flowing back `((c u).1, 0)` gives a forward `StableBranch` (`stableBranch_of_axis_curve`) through q with the same velocity. Its probe derivative would then be both v₀ ≠ 0 and 0.
- Step 6: a recursive choice with |x_{k+1}| < min(1/(k+2), |x_k|/2). This gives strict antitonicity of |x_n| (hence injectivity) and |x_n| < 1/(n+1) (hence convergence), with no assumption on the sign of the multipliers.

The argument is correct and the Lean kernel has checked it modulo the two stubs.

### 5. Chronology and provenance: PASS

- `git log` of the node, frozen and provider files: frozen module created at `accd02dcc`, freeze `b0f2572b5` (2026-12-13 20:27), expansion `281384570`, provider first committed at `b6e3ca840` (2026-12-14 06:46), link at `74472d2e4`, layer change at `5257f94bf`.
- The diff at `74472d2e4` on Frozen/Paper/Crossings.lean only replaces `by sorry` with `Provider.crossings g ha a hh ht e he` and adds the provider import. The statement is unchanged.
- `Provider/Paper/Crossings.lean` and `Provider/Paper/Crossings/{SmoothBox,Trapping}.lean` have no history before `b6e3ca840`, so no provider or helper predates the freeze.
- The shared library modules `SymplecticFlowBox` (d06140799/db497ae0a) and `OrientationCoverEquivariance` (db497ae0a) belong to the dynamics package, not to this package's helpers.

### 6. API and decomposition: PASS

The split is clear: `Trapping` (flow-only topology: reversal, trapping, late visits), `SmoothBox` (smooth extensions, saddle diagonalization, stub applications) and the main file (Steps 4–6). The provider's public surface is `Provider.crossings` plus the named `Provider.Crossings.*` lemmas listed in the node's Lean correspondence. Every one of these names resolves (finding 8).

### 7. Nits (non-blocking)

- (a) Proof Step 2 says to apply GE-X-abbondandoloMajer "at analytic order". The Lean applies it with k = 2, which is weaker and enough for the C¹ conclusion. The node text could say "at order ≥ 2". No correctness impact.
- (b) The frozen statement carries unused hypotheses (`ha`, `SecondCountableTopology`, `MeasurableSpace`, `BorelSpace`, `ConnectedSpace`). This was accepted at statement review and is harmless to consumers.

### 8. check-names on cited evidence

Command, run from `formalization_Yangyang` (the lake dir), with the log at `formalization_Yangyang/.lake/logs/lead2-transverse-acceptance-checknames.log`, exit 1:
`check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/analytic-transverse-expansion-v1.md ../blueprint/nodes/GE-S3-transverse.md`

- `OK ../blueprint/nodes/GE-S3-transverse.md: 14 name(s) resolved, 0 unresolved`
- `FAIL ../campaign/reviews/analytic-transverse-expansion-v1.md: 1 of 28 name(s) unresolved: atBot (line 56); atBot (line 57); atBot (line 61)`
- The Lean fallback probe failed on an unrelated environment clash: "import TauCeti.Analysis.Calculus.TangentCone.Basic failed, environment already contains 'HasDerivWithinAt.mem_posTangentConeAt' from Mathlib.Analysis.Calculus.TangentCone.Deriv". That failure is why the bare name could not be resolved.

Finding (minor, evidence hygiene): the expansion review names the bare `atBot`. It is Mathlib's `Filter.atBot`, the same filter the frozen statement uses under `open Filter`, so the name exists. The FAIL comes from the bare spelling combined with the probe's import clash. It is not a missing declaration, and it does not affect GE-S3-transverse. A correction would spell it `Filter.atBot`. (Run from the repository root, the same command reports 39 unresolved names only because the probe finds no build output there. That run is not evidence.)

## Not checked

- I did not rerun `check_blueprint.py --lean`, `lake build`, the axiom check (`remote_verify.py`) or the integration linters. I relied on the integration manifest at cec5c0c6d6c5.
- I did not re-check the cited PDFs (Abbondandolo–Majer arXiv math/0506292v2, Contreras Annals 172). Stub fidelity was judged against the quotations recorded in the stub nodes and their passed statement reviews.
- I did not read line by line the internals of `smooth_unstable_arc`, `stable_axis_contraction`, `build_reversed_saddle_homeo` or `smooth_ambient_extensions` beyond their signatures and the role each plays. Their correctness rests on the Lean kernel.
- I did not review the other analytic nodes (GE-L3.3, GE-P3.4, GE-S3-*), which are outside this assignment.
