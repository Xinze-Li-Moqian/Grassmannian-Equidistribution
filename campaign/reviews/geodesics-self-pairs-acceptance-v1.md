# GE-S5-self v1 acceptance review

## Reviewer provenance

- Agent claude, model claude-opus-5-5, effort medium, role reviewer, stage acceptance.
- Dispatch `ctx_88acbf491bf5`, Orca Task `task_6ee9d11767ac`, terminal handle `structworker_8ea4550c-ab06-4cf8-a077-6c00db39b4bf`.
- Assigned for Lead 1 (Run `run_9f77944b8d22`, source Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`).
- Independence: I authored nothing in the geodesics package and made no proof contribution. I ran no Lean builds or compiler experiments.

## Reviewed commit and file hashes

Candidate `dc8f64b63bf91a32847ca2264808da147ef50908`. It is contained in main checkout HEAD `84bd0c929b919c41a9c1851e2d61a6b16bde8a43`. No reviewed node or Lean file changes between the candidate and HEAD (`git diff dc8f64b63 HEAD --stat` is empty for these paths).

Hashes below were produced by `campaign_ops.py receipt-hashes --commit dc8f64b63bf91a32847ca2264808da147ef50908 ...`:

| Path | SHA-256 |
| --- | --- |
| `blueprint/nodes/GE-S5-self.md` | `e645733dbc3824a9895cba18a71f6032cd45bb0985538a80b915b9ffc71944ae` |
| `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/SelfPairs.lean` | `269858974931ee1578069284919e5a436cab090958538e64ba21b07e31b2117d` |
| `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/SelfPairs.lean` | `5c22c7be60f98e4d874df1ff2cb5989cbdc22196d9f0e9c8aaf72f03962b8c70` |
| `campaign/reviews/geodesics-self-pairs-integration.json` | `fb8542616da62762db3a90a7274c24f8443b7ccdb7bd74653572221d82bd26f6` |
| `campaign/reviews/geodesics-self-pairs-link-v1.md` | `56a21340fe6bb4327861add534dbad02f5a6440964408f70957c7578d54c5a9e` |
| `paper/sections/05-selection.tex` | `e05bed89f64b45185e59ed3467c90d040e2741ebc62e4066357115da4a935123` |

These module, node, evidence and source hashes equal the ones in the integration manifest's `file-hashes` check.

## Mechanical evidence reused (not repeated)

- Integration manifest `campaign-integration-manifest/v2`: verdict PASS, `failed: []`. The `lean` check reports GE-S5-self `proved` and `conditional_on` is `{}`, so the acceptance is unconditional. The fingerprint is recorded and live as `n1:00000000ae600ad8`. The `holes` check finds no sorry, admit or axiom. Manifest commit `f5ac3363f` and file-hashes commit `76501e200` both contain the link commit `c2e0b33e7` (`git merge-base --is-ancestor`).
- Linked axiom log `formalization_Yangyang/.lake/logs/geodesics-self-pairs-linked-axioms.log` (written 01:58, after the 01:57 link commit), verbatim: `'GrassmannianYangyang.selfPairs' depends on axioms: [propext, Classical.choice, Quot.sound]`. It names the frozen theorem, not the provider. These are exactly the standard axioms.
- I reran check-names on the cited evidence: `check_blueprint.py --root ../blueprint --check-names ../campaign/reviews/geodesics-self-pairs-integration.json ../campaign/reviews/geodesics-self-pairs-link-v1.md` printed `OK check-names: 2 file(s), 3 distinct name(s), 3 found in sources, 0 by Lean probe, 0 unresolved`. This matches the line quoted in the Task.

## Chronology

From `git log` of the node, frozen and provider files:

1. `10a28572c`: statement review published (ctx_4ffc05e95680, PASS).
2. `5fabf6c1d`: freeze.
3. `f8f2d3c18`: expansion.
4. `a251c9b44`: expansion review published (ctx_d4c3e8042234, PASS).
5. `9b0e66121`: provider first committed.
6. `c2e0b33e7`: link.
7. `dc8f64b63`: integration PASS recorded.

So the provider postdates both the freeze and the expansion review. `git diff 5fabf6c1d dc8f64b63` on the frozen module shows only the added provider import and `by sorry` replaced by `Provider.selfPairs g γ hp`. The node's Statement and Conventions are byte-identical since the freeze. The only node changes are front matter (status, provider fields, layer), the expanded Proof and the Lean correspondence. **Finding C1: pass.**

## Source fidelity of the frozen statement

The source is paper/sections/05-selection.tex:50–56: "A primitive closed geodesic has only finitely many self-intersections, all transverse", with the equal-velocity, opposite-velocity, isolation and diagonal arguments.

The Lean statement:
- **Hypotheses.** It takes `γ : MarkedOrbit g`, which is TauCeti `PeriodicTrajectory` with `period_pos` and `apply_period`. Primitivity is `hp : γ.period = minimalPeriod γ.point`.
- **Self-pairs.** These are the ordered pairs in `Ico 0 T × Ico 0 T` with distinct parameters and equal `baseProjection`, i.e. distinct parameters mod T₀ with the same base point.
- **Conclusion.** The set is finite, and every pair has different `lineProjection`. On a surface, distinct tangent lines is exactly transversality.

The frozen inputs are abbrevs of upstream `g.flow`, `g.base`, `g.line`, `g.Sphere`. Since T = T₀, "modulo T₀" is faithfully represented by the half-open representatives. The statement uses neither χ(M)<0 nor g∈O, consistent with the node convention that only primeness is needed. **Finding S1: pass.** Ordered pairs and the unused `Fact (finrank = 2)` hypothesis are harmless.

## Proof and route checks

- **P1, three local meeting alternatives (`local_meeting_alternatives`): pass.**
  - Set-up: u and w are unit vectors at one base point x. With the local inverse of `riemannianExp` at 0 (`isLocalDiffeomorphAt_riemannianExp_zero`), U and V are the preimages of its target under a ↦ a•v and b ↦ b•z.
  - Meeting gives scaled vectors: by `geodesic_unit` and `riemannianExp_smul`, a meeting of the two short arcs gives exp_x(a•v) = exp_x(b•z). Left-inverse on the target then gives a•v = b•z.
  - Cases: norms give |a| = |b|. Then either a = b = 0, or a = b ≠ 0 with v = z, or a = −b ≠ 0 with z = −v, i.e. w = reverse u.
  - This is the radial-line picture in normal coordinates and is mathematically correct. It also yields local embeddedness, so the diagonal needs no separate argument.
- **P2, flow-reversal midpoint (`orbit_ne_reverse`, `reversal_ne_self`): pass.**
  - If φ_t z = R(φ_s z), apply φ_{m−t} with m = (s+t)/2. With `flow_reverse` (φ_r ∘ R = R ∘ φ_{−r}) this gives φ_m z = R(φ_m z).
  - A unit vector v = −v forces v = 0, a contradiction. This holds for all s,t, which is a slightly stronger, uniform version of the source's midpoint argument.
- **P3, primitive-period injectivity (`prime_flow_injective`): pass.** If 0 ≤ s < t < T and φ_s z = φ_t z, then flowing by −s gives a return at 0 < t−s < T = minimalPeriod. That contradicts `minimalPeriod_le`. This is the source's "shorter period" step.
- **P4, isolation (`geodesic_pair_isolated`): pass.** Take p with c(p₁) = c(p₂), and pass to offsets q − p. Alternative (a=b=0) gives q = p. Alternative (u=w, a=b) gives φ_{q₁}z = φ_{q₂}z, which P3 excludes for q₁ ≠ q₂ in Ico. Alternative (w = Ru) is excluded by P2. So the neighborhood meets the self-pair set at most at p. This covers diagonal points p (local embeddedness) and off-diagonal points (isolation) by one argument.
- **P5, compact cover controlling both endpoints: pass.**
  - K = (Icc 0 T × Icc 0 T) ∩ {c(p₁) = c(p₂)}. It is compact because it is a closed coincidence set inside a compact rectangle.
  - It contains the half-open pair set. Every point of K, including points with a coordinate equal to T (the seam) and diagonal points, has a neighborhood containing at most one pair.
  - `finite_of_compact_local_singletons` then gives finiteness. The closed rectangle is what controls accumulation at the T end of the half-open interval, and the 0 end is covered by points of K themselves. This is correct.
- **P6, transversality: pass.** By `line_eq_iff`, equal lines means equal or reversed unit vectors. Equal is excluded by P3 (with p₁ ≠ p₂) and reversed by P2.
- **R1, route compared with the node: pass (non-blocking note).**
  - The expansion's Proof section isolates meetings with a chart difference map and the inverse function theorem (Step 3), then excludes the diagonal with a separate local-injectivity cover (Step 4).
  - The provider instead uses the normal-neighborhood (exponential) calculation for both, with the compact set taken in the closed rectangle rather than the torus.
  - The node's Lean correspondence section describes the implemented route accurately: scaled vectors in one normal neighborhood, equal or opposite orientations, midpoint reversal, prime-period injectivity, closed coincidence set in the closed rectangle, seam and diagonal handled uniformly. The two routes are mathematically equivalent decompositions of the same source argument.
- **A1, API: pass.** The helpers are `private`, short and well named. The public provider has exactly the frozen type and the frozen body is a one-line link. There are no package-only public helpers.

## Verdict

**GE-S5-self: PASS** (unconditional; no external stubs).

## Not checked

- I did not rerun Lake, the compile, quality, joint import or axiom probes. I relied on the saved logs and the manifest.
- I did not audit the upstream definitions beyond reading `line_eq_iff`, `reverse`, `base`, the frozen abbrevs and TauCeti `PeriodicTrajectory`.
- I did not inspect the internals of `riemannianExp_smul`, `geodesic_unit` or `isLocalDiffeomorphAt_riemannianExp_zero`; the compile log covers them.
- I did not do a full-build or global axiom audit (remote_verify.py).
