# Acceptance review: jacobi cotangent transport (GE-S2-covector, GE-L2.5)

## Reviewer provenance

- Reviewer identity (registered): `ctx_30c2d660181e` (Dispatch). Orca session `orca_session_id:d3d9f3ea-f34f-4ff7-a0f3-7fc3bcce04d3`, terminal env handle `structworker_88658d0b-bb71-4225-9a64-f8c40b166a27` (no `term_` handle is set, so the Review log verdict lines use the Dispatch id).
- Agent / model / effort: Antigravity / Gemini 4 Neon (Medium) / default; role reviewer, stage acceptance, package jacobi.
- Task `task_eba1f0cb2ccd`; assigning lead Run `run:run_ddd112c20fc9` (lead Task provenance `task_4932eea95e05`, Dispatch `ctx_ecf3b2e00f26`).
- Independent report copy: intake `dispatch:ctx_6b3063b291d6` (fallback: paper coordinator Run `run:run_cef001381d97`).
- Independence: I authored nothing in the jacobi package and made no proof edits, scratch files, dependency rebuilds or watcher restarts.
- Date: 2026-12-13.

## Reviewed objects and hashes

Candidate commit `46e6458c6a93e5dd0dc9cd0e9c53185580c0dd11` on branch `formalize-thm11`, contained in checkout HEAD `82e4d1061aa9d99201c0cb160bb672ef7dadeb6b` (`git merge-base --is-ancestor` exited 0). `git diff --stat 46e6458c6a93e5dd0dc9cd0e9c53185580c0dd11` on the target nodes, Frozen/Provider Lean files, pin files, source `.tex` files, and prior reports returned empty output (only `campaign/reviews/jacobi-transport-integration.json` was added after the candidate), confirming the working tree matches the candidate.

Computed by `campaign_ops.py receipt-hashes --commit 46e6458c6a93e5dd0dc9cd0e9c53185580c0dd11 ...`:

| sha256 | path |
| --- | --- |
| c81e1ea356f06fb833569e727121d019ffd2e5de56a694689796c4f9b3a13afa | blueprint/nodes/GE-S2-covector.md |
| 54650fb2ccece13b8c00da53b5949c6d4fbc0364b00ec0c9f18ee15bc7c7fa50 | blueprint/nodes/GE-L2.5.md |
| 016cdac127fcab3971cc9a5d83d753003699b3fcda698bd2c6607e6f2a1fbf8c | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/CovectorTransport.lean |
| c90efa522622fab8848f4b50abef13bc58cd4ecb52473823c9864d1a8b40e7d2 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/CovectorTransport.lean |
| 37921d54a6c409a7b97454e9bba312cae6ab9eb889c24bcbd8916bdab8dc1bfd | formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/JacobiCotangentTransport.lean |
| b6942fb67f0e38b3029a272fe586bab5237f3046e16fb495c1bbb975749ef828 | formalization_Yangyang/GrassmannianYangyang/Provider/Paper/JacobiCotangentTransport.lean |
| 68bb050bad6976d30e98c7eb8bccdefc092da07305b1065bf0cd2a775285fab3 | formalization_Yangyang/lakefile.toml |
| fd7fe8725d04948ee7e249dbc5f3fa808188b1d62c4fcf2382e64f87de167a44 | formalization_Yangyang/lake-manifest.json |
| dd887f346b2068798cec33dc94cd7c82c7c461a4e01f57dcc353f35f8a565c24 | formalization_Yangyang/lean-toolchain |
| b211f56488fa9d6d012d106f5a9554906ea901660348f83b074ba17c95531376 | overleaf/sections/02-preliminaries.tex |
| d77e9a84b028787e741f53f5afd01c0c3de952fb42e933c903b6a8d54a430b99 | paper/sections/02-preliminaries.tex |
| 01ec78c3af8d4fa5bb2033cefce3675497bd90d35bcf1d97c00ea1562fdfa1b8 | paper/sections/03-conjugate-points.tex |
| 590cd6ad254760220bd77d79afdac30c8ef04c714868da6b8d84db0c7bbede98 | campaign/worker-reports/jacobi-covector-proof.md |
| 1d9cd0f5c483981a43f794eabe9719dcffaf0d8fda63601f8740928a2331343d | campaign/worker-reports/jacobi-transport-linked.md |
| 723a9bfc177545a433dde8078fba389fc6b58e3c9e19cdb4af5224ede39744a3 | campaign/reviews/jacobi-remaining-theorem-statements.md |

The integration manifest was committed after `46e6458c6a93`; computed by `campaign_ops.py receipt-hashes --commit 82e4d1061aa9d99201c0cb160bb672ef7dadeb6b campaign/reviews/jacobi-transport-integration.json`:

- `6153347023e88536ee7f7c8765f3c5c31fb6956d019b57598293cd4550d63cd7` `campaign/reviews/jacobi-transport-integration.json` (matches the brief).

## Integration manifest: raw verdict FAIL preserved

The manifest `campaign/reviews/jacobi-transport-integration.json` (`campaign-integration-manifest/v2`, generated at `2026-12-13T23:26:19+00:00` for commit `46e6458c6a93e5dd0dc9cd0e9c53185580c0dd11`) records raw verdict **FAIL**, with `failed: ["config-pins"]`. This review preserves that raw integration verdict `FAIL`.

- **PASS**: `status`, `node-gates`, `lean` (both `proved`), `fingerprints` (`GE-S2-covector`: `n1:000000000676142e`, `GE-L2.5`: `n1:0000000019fd6da7`, recorded equals live), `freeze-to-current`, `review-chronology`, `import-closure`, `provider-chronology`, `file-hashes`, `source-provenance`, `quality` (4 modules, linters enabled, exit 0), `joint-import` (0 unnamed instances), `holes` (no `sorry`, `admit` or `axiom` outside frozen stubs).
- **SKIP**: `integration-baseline`, `consumer-uses` (no definitions in scope), `importers` (no other frozen node imports the 4 changed modules).
- **FAIL**: `config-pins` only. Its sole finding verbatim is: `"GrassmannianEquidistribution is not installed under formalization_Yangyang/.lake/packages"` (details: `"GrassmannianEquidistribution": null`, toolchain `leanprover/lean4:v4.37.0-rc2`, `config_exit: 0`).
- **Conditional list in manifest**: `{}` (empty; neither node depends on any external stub).

## Independent verification of the config-pins finding (`msg_1f331733d177`)

Under coordinator disposition `msg_1f331733d177` authorizing acceptance review while preserving the raw integration verdict `FAIL`, I independently verified the sole `config-pins` finding:

1. **Relative Lake path**: `formalization_Yangyang/lakefile.toml` lines 7–9 declare `[[require]] name = "GrassmannianEquidistribution" path = "../formalization"`. `formalization_Yangyang/lake-manifest.json` lines 4–11 record `{"type": "path", "scope": "", "name": "GrassmannianEquidistribution", "manifestFile": "lake-manifest.json", "inherited": false, "dir": "../formalization", "copy": false, "configFile": "lakefile.toml"}`. Lake never copies path dependencies into `formalization_Yangyang/.lake/packages`, which holds only the 10 pinned git dependencies (`Cli`, `LeanSearchClient`, `Qq`, `TauCeti`, `aesop`, `batteries`, `importGraph`, `mathlib`, `plausible`, `proofwidgets`).
2. **Lake `LEAN_PATH` and compiled oleans**: Running `lake env printenv LEAN_PATH` from `formalization_Yangyang/` includes `/Users/yli68/Documents/AI4Math/Grassmannian-Equidistribution/formalization/.lake/build/lib/lean` alongside the pinned Mathlib, TauCeti and campaign build directories. `formalization/.lake/build/lib/lean/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/` contains the compiled oleans (`FlowEquation.olean`, `JointAction.olean`, `AngularFrame.olean`, `ChartFields.olean`, etc.).
3. **Clean tracked strict library source**: `formalization/` is tracked in the same repository. Both `git status --porcelain -- formalization/` and `git diff --stat 46e6458c6a93e5dd0dc9cd0e9c53185580c0dd11 -- formalization/` returned empty output, confirming the tracked strict library source is clean and unchanged from the candidate.

**Conclusion**: The sole `config-pins` failure is confirmed to be the known path-dependency checker defect. The raw integration verdict `FAIL` is preserved; canonical disposition remains with the coordinator.

## Chronology, unconditional status, and name checks

- **Provider and freeze chronology** (`git log --stat`, `git merge-base --is-ancestor`, and `git diff 139837a5beaa 46e6458c6a93`):
  - `GE-S2-covector`: frozen at `139837a5beaa83149d7b7347c2adf139331caf13`; `Provider/Paper/CovectorTransport.lean` was first committed at `3919afe17343d8fd962e5e6f04f35aeb1669ebb7` (strictly after freeze: `git merge-base --is-ancestor` exited 0). Diff of `Frozen/Paper/CovectorTransport.lean` from freeze to candidate only adds `public import GrassmannianYangyang.Provider.Paper.CovectorTransport` and replaces `by sorry` with `Provider.covectorTransport g z`.
  - `GE-L2.5`: frozen at `139837a5beaa83149d7b7347c2adf139331caf13`; `Provider/Paper/JacobiCotangentTransport.lean` was first committed at `67384deacd68656a378c77525f95e303a92aa1d0` (strictly after freeze: `git merge-base --is-ancestor` exited 0). Diff of `Frozen/Paper/JacobiCotangentTransport.lean` from freeze to candidate only adds `import GrassmannianYangyang.Provider.Paper.JacobiCotangentTransport` and replaces `by sorry` with `Provider.jacobiCotangentTransport g z`.
- **Unconditional status (no external stubs)**: Executed `check_blueprint.py --root ../blueprint --no-build --lean GE-S2-covector GE-L2.5` from `formalization_Yangyang/`:
  - `OK   GE-S2-covector: proved`
  - `OK   GE-L2.5: proved`
  - Neither node is conditional on any external stub.
- **Name check of cited evidence**: Executed `check_blueprint.py --root ../blueprint --no-build --check-names` from `formalization_Yangyang/` on the three cited reports:
  - `campaign/worker-reports/jacobi-covector-proof.md`: `OK: 2 name(s) resolved, 0 unresolved`
  - `campaign/worker-reports/jacobi-transport-linked.md`: `OK: 4 name(s) resolved, 0 unresolved`
  - `campaign/reviews/jacobi-remaining-theorem-statements.md`: `OK: 13 name(s) resolved, 0 unresolved`
  - Aggregate: `OK check-names: 3 file(s), 15 distinct name(s), 15 found in sources, 0 by Lean probe, 0 unresolved`.

## Per-node findings and verdicts

### GE-S2-covector (`GrassmannianYangyang.covectorTransport`) — PASS (unconditional)

- **Source fidelity**: Matches `overleaf/sections/02-preliminaries.tex:120-129` (`lem:jacobi-transport`) and `paper/sections/02-preliminaries.tex:78-87`. For any $z \in S_g M$, orientation $o$, initial smooth angular chart $c$ with $z \in c.\text{source}$, time-dependent family $d : \mathbb{R} \to \text{AngularFrame } o\ \infty$ covering the full orbit, and covector $\xi : (B \times \mathbb{R}) \to_L[\mathbb{R}] \mathbb{R}$, defines `pairing a t v` via the Fréchet derivative of the actual negative-time map $y \mapsto c(\varphi_{-t}(a^{-1}(y)))$ at $a(\varphi_t z)$ and sets $j(t) = \text{pairing}(d(t), t, (0, 1))$. All five conclusions match the source: fixed-chart pairing derivative with $[X, W]$ (Mathlib `lieBracket` matches $[A,B]f = A(Bf) - B(Af)$), $j'(t) = -\xi_t(H(z_t))$, $j \in C^2(\mathbb{R})$, $j''(t) = -K_g(\pi z_t) j(t)$, and simultaneous nonvanishing of $(j, j')$ whenever $\xi \neq 0$ and $\xi(X(z)) = 0$.
- **Actual smooth angular flow and fixed-chart variational calculation**:
  - `chartCalculus` invokes `AngularFrame.joint_flow` (checked in strict `Surface/JointAction.lean:35-52`, proved without `sorry`) to obtain joint $C^\infty$ regularity of both $F_a(s, w) = a(\varphi_s(c^{-1}(w)))$ at $(t, x)$ and $G_a(s, w) = c(\varphi_{-s}(a^{-1}(w)))$ at $(t, y_a(t))$. From this it establishes differentiability of $G_a(t)$ at $y_a(t)$, $C^2$ regularity of $s \mapsto A_a(s) = D(G_a(s))(y_a(s))$ via `ContDiffAt.fderiv`, and the left-inverse identity $A_a(t) \circ D(F_a(t))(x) = \mathrm{id}$ by differentiating the local germ $G_a(t) \circ F_a(t) = \mathrm{id}$ near $x$.
  - Section `Variation` proves `spaceDerivative`, `mixedDerivative` (using symmetry of the second Fréchet derivative `isSymmSndFDerivAt`), `partialTime`, `forwardVariation` ($B'(t) = DX(y_t) \circ B(t)$), and `pairingDerivative` (using finite-dimensionality `LinearMap.surjective_of_injective` on the left-invertible $B(t)$ to deduce $A'(t) = -A(t) \circ DX(y_t)$ from $(A \circ B)' = 0$, then the product and chain rules for $\xi(A(s)(W(F(s, x))))$).
  - `fixedPairing` connects this to the actual geodesic flow using `AngularFrame.hasDerivAt_orbit_of_le` (checked in strict `Surface/FlowEquation.lean:50-81`) and differentiability of $X_a$ via `differentiableAt_rotateFrame`.
- **Overlap laws**: `overlapPairings` uses accepted frozen `GE-S2-frame` (`GrassmannianYangyang.orientedFrameBrackets`) to transport $V = (0, 1)$ and $H$ across the transition $\tau = (d(s).\text{chart } e)^{-1} \circ (d(t).\text{chart } e)$ for $s$ near $t$. From $G_{d(s)}(s) = G_{d(t)}(s) \circ \tau$ near $y_{d(s)}(s)$, the chain rule gives $A_{d(s)}(s) = A_{d(t)}(s) \circ D\tau$, identifying both $j(s)$ and $k(s) = \xi_s(H(z_s))$ with their fixed-chart expressions in $d(t)$ near $t$ without differentiating the chart choice $d$.
- **Scalar Jacobi and nonvanishing clauses**:
  - Applying `fixedPairing` to $V = (0, 1)$ with $[V, X] = H$ (from `GE-S2-frame`) and `overlapPairings` yields $j'(t) = -k(t)$.
  - `ContDiff ℝ 2 j` follows from `ξ.contDiff` composed with `hsmooth` (`ContDiffAt ℝ 2 (A (d t)) t`) applied to `(0, 1)` and transferred via `overlapPairings`.
  - Applying `fixedPairing` to $H_{d(t)}$ (differentiable via `differentiableAt_rotateNormal`) with $[X, H] = K_g(\pi z_t) V$ (from `GE-S2-frame`) and `overlapPairings` yields $k'(t) = K_g(\pi z_t) j(t)$, hence $j''(t) = -K_g(\pi z_t) j(t)$.
  - `characteristic` differentiates $\varphi_{-t} \circ \varphi_s(z) = \varphi_{-t+s}(z)$ at $s = t$ to get $A_{d(t)}(t)(X_{d(t)}(y_t)) = X_c(x)$. Thus $\xi(X_c(x)) = 0$, $j(t) = 0$, and $j'(t) = 0$ force $\xi \circ A_{d(t)}(t)$ to vanish on $\{X_{d(t)}, H_{d(t)}, (0, 1)\}$, which spans $\top$ by `GE-S2-frame`; precomposing with $D(F_{d(t)}(t))(x)$ and using $A \circ B = \mathrm{id}$ yields $\xi = 0$, contradicting $\xi \neq 0$.
- **API and conditionality**: Clean decomposition, zero external stubs, and `Provider/Paper/CovectorTransport.lean` matches blueprint Steps 1–4.
- **Verdict**: **PASS** (complete, unconditional).

### GE-L2.5 (`GrassmannianYangyang.jacobiCotangentTransport`) — PASS (unconditional)

- **Source fidelity**: Matches `overleaf/sections/02-preliminaries.tex:120-136` (`lem:jacobi-transport`), `paper/sections/02-preliminaries.tex:74-87`, and `paper/sections/03-conjugate-points.tex:52-58`. Covers both the arbitrary-covector conclusions ($j' = -\xi_t(H)$, $j \in C^2$, $j'' = -K_g(\pi z_t) j$, simultaneous nonvanishing under $\xi \neq 0, \xi(X_z) = 0$) and the local first-integral specialization: for open $U \supseteq \{\varphi_t z : t \in \mathbb{R}\}$ and $h : S_g M \to \mathbb{R}$ smooth with $Xh = 0$ in every angular chart on $U$, the choice $\xi = -dh_{(x, v)}$ yields $j(t) = -(Vh)(\varphi_t(x, v))$ for all $t \in \mathbb{R}$.
- **Proof route and signed local first-integral argument**:
  - Clause 1 directly projects `(GrassmannianYangyang.covectorTransport g z o c d hc hd ξ).2` from the frozen `GE-S2-covector` child.
  - Clause 2 proves `firstIntegral_germ` for arbitrary signed $t \in \mathbb{R}$ (positive, zero, or negative) using the compact interval $I = [\min(0, t), \max(0, t)]$. Applying `generalized_tube_lemma` to $I \times \{q\} \subseteq \varphi^{-1}(U)$ produces an open neighborhood $N \ni q$ whose trajectories stay in $U$ throughout $I$. Along each $w \in N$, `hderiv` chooses a local angular chart via `AngularFrame.exists_centered_of_order`, applies `hasDerivAt_orbit_of_le` and $Xh = 0$ on $U$ to get $\frac{d}{ds} h(\varphi_s w) = 0$ on $I$, and `constant_of_has_deriv_right_zero` gives $h(\varphi_t w) = h(w)$.
  - Applying `firstIntegral_germ` at $q = \varphi_t z$ with signed time $-t$ gives the germ $h(\varphi_{-t} w) = h(w)$ near $q$ without assuming a global first integral or flow-invariant neighborhood. Pulling back along $(d(t).\text{chart } e)^{-1}$ near $y = (d(t).\text{chart } e)(q)$ gives $h \circ (d(t).\text{chart } e)^{-1} = (h \circ (c.\text{chart } e)^{-1}) \circ G$ near $y$, where $G(v) = c(\varphi_{-t}((d(t).\text{chart } e)^{-1}(v)))$ is differentiable at $y$ by `AngularFrame.joint_flow`. Differentiating by the chain rule, negating, and evaluating at `(0, 1)` identifies `j ξ t = -fderiv ℝ (h ∘ ((d t).chart e).symm) ((d t).chart e (orbit t)) (0, 1)`.
- **API and conditionality**: Cleanly reuses frozen `GE-S2-covector`, zero external stubs, and `Provider/Paper/JacobiCotangentTransport.lean` matches blueprint Steps 1–3.
- **Verdict**: **PASS** (complete, unconditional).

## Summary of verdicts

| Node | Verdict | Conditionality |
| --- | --- | --- |
| GE-S2-covector | PASS | unconditional |
| GE-L2.5 | PASS | unconditional |

## Not checked

- I did not recompile Lean modules, rebuild dependencies, or run `remote_verify.py`; I relied on the integration manifest for single-module compilation, quality linters, joint-import, holes, and fingerprint equality, and ran `check_blueprint.py --no-build --lean` and `--check-names` directly.
- I did not re-verify the proofs of already-accepted input nodes (`GE-D1-*`, `GE-S2-frame`) beyond reading their frozen signatures and checking strict `JointAction.lean` and `FlowEquation.lean`.
- I did not inspect `paper/main.pdf` page images directly; source comparison used `overleaf/sections/02-preliminaries.tex`, `paper/sections/02-preliminaries.tex`, and `paper/sections/03-conjugate-points.tex`, while `source-provenance` in the integration manifest verified `paper/main.pdf` sha256 against the inventory.
- I did not read the raw Orca mail text of `msg_1f331733d177`; I relied on the Task brief for the disposition reference and independently verified the Lake manifest, `LEAN_PATH`, oleans, and clean tracked `formalization/` git status.
