# Expansion Review: `geodesics-self-expansion-v1`

## Provenance

- **Reviewer**: `antigravity` / Gemini 4 Neon (Medium), effort `default`
- **Role / Stage**: `reviewer` / `expansion` (independent; authored nothing in `geodesics`)
- **Task / Dispatch**: `task_18a18c358b40` / `ctx_d4c3e8042234`
- **Orca Session**: `orca_session_id:10e8d0ac-d5f4-4745-ad50-ef1747f90596`
- **Terminal Handle**: `structworker_d2486257-056d-4deb-b303-f0a0dabe5daa`
- **Date**: 2026-12-14
- **Candidate Commit**: `f8f2d3c18b3005ed154286b361821119b157131e` (`orchestrator: expansion GE-S5-self`)

## Reviewed Blob (Receipt Hash)

Computed by `campaign_ops.py receipt-hashes --commit f8f2d3c18b3005ed154286b361821119b157131e blueprint/nodes/GE-S5-self.md`:

- `27fa00a8da742144252b4a48e539b204834f022230bdcbacdc5ffedf1fafe14a  blueprint/nodes/GE-S5-self.md`

Working-tree check prior to appending the Review log line: `shasum -a 256 blueprint/nodes/GE-S5-self.md` returned `27fa00a8da742144252b4a48e539b204834f022230bdcbacdc5ffedf1fafe14a` (exact match to candidate commit).

## Summary Verdict

| Node | Declaration | Verdict |
| --- | --- | --- |
| `GE-S5-self` | `GrassmannianYangyang.selfPairs` | **PASS** |

## Mechanical Checks

1. **Proof layout**:
   `python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --proof-layout GE-S5-self`
   - Exit code 0: `ok GE-S5-self: Proof layout as the sketch gate requires`
2. **Name resolution**:
   `cd formalization_Yangyang && python3 /Users/yli68/.orca/bots/math-verification/skills/research-lean-formalization/modules/blueprint/check_blueprint.py --root ../blueprint --check-names ../blueprint/nodes/GE-S5-self.md`
   - Exit code 0: `OK ../blueprint/nodes/GE-S5-self.md: 1 name(s) resolved, 0 unresolved`
   - `OK check-names: 1 file(s), 1 distinct name(s), 1 found in sources, 0 by Lean probe, 0 unresolved`
3. **Frozen target and input statements (`--review`)**:
   Executed `check_blueprint.py --root ../blueprint --review <ID>` from `formalization_Yangyang/` for `GE-S5-self` and all 7 `statement_inputs` (`GE-D1-orbit`, `GE-D1-line`, `GE-D1-metric`, `GE-D1-flow`, `GE-D1-base`, `GE-D1-lines`, `GE-D1-sphere`).
   - Exit code 0 for all 8 nodes; all printed `[statement checked]` with zero elisions; all 7 inputs are `audited` with their `consumer-uses` blocks elaborating downstream.
   - Verified frozen definition bodies directly from `--review`:
     - `SmoothMetric B M := GrassmannianEquidistribution.SmoothMetric B M`
     - `UnitSphere g := g.Sphere`
     - `TangentLines g := g.Grassmannian`
     - `baseProjection g := g.base`
     - `lineProjection g := g.line`
     - `geodesicFlow g := g.flow`
     - `MarkedOrbit g := (geodesicFlow g).PeriodicTrajectory`

## Finding-by-Finding Evaluation (`GE-S5-self`)

### Source Correspondence (`paper/sections/05-selection.tex:50-56`)

The source proves that a primitive closed geodesic has only finitely many self-intersections, all transverse: equal tangent vectors at distinct parameters mod $T_0$ yield a shorter period, opposite tangent vectors force the reversed parametrization to agree with the forward one and give zero velocity at the midpoint, transversality isolates self-pairs, and local embeddedness plus compactness keeps them away from the diagonal. The expanded proof faithfully expands every step of this argument and explicitly resolves the period-seam issue by working on the parameter circle $\mathbb{R}/T\mathbb{Z}$ before pulling back to $[0,T) \times [0,T)$. No source gaps are missing from `Open issues`.

### Step-by-Step Mathematical and Lean-Definition Check

- **Step 1 (Equal tangent lines identify the two unit velocities up to sign)**: **Sound.**
  - From `GE-D1-orbit` (`MarkedOrbit g = (geodesicFlow g).PeriodicTrajectory`), `γ.apply_period` and `Flow.map_add` give $T$-periodicity of $v(t) = \mathrm{geodesicFlow}\,g\,t\,\gamma.\mathrm{point}$ and $c(t) = \mathrm{baseProjection}\,g\,(v(t))$, so both descend to $\mathbb{R}/T\mathbb{Z}$.
  - For $(p_1,p_2) \in \mathrm{pairs}$, $p_1, p_2 \in [0,T)$ with $p_1 \neq p_2$, so reordering gives $0 \le s < t < T$ with $c(s) = c(t)$.
  - By `GE-D1-line` (`lineProjection g = g.line` and `SmoothMetric.line_eq_iff` in `SmoothMetric.lean:82`, also shown in `GE-D1-line`'s `consumer-uses`), $\mathrm{lineProjection}\,g\,(v(s)) = \mathrm{lineProjection}\,g\,(v(t))$ iff $v(t) = v(s)$ or $v(t) = g.\mathrm{reverse}\,(v(s))$ (unit velocity equal or opposite).
- **Step 2 (Neither sign can occur)**: **Sound.**
  - If $v(s) = v(t)$, applying $\mathrm{geodesicFlow}\,g\,(-s)$ gives $\mathrm{geodesicFlow}\,g\,(t-s)\,\gamma.\mathrm{point} = \gamma.\mathrm{point}$ with $0 < t - s < T = (\mathrm{geodesicFlow}\,g).\mathrm{minimalPeriod}\,\gamma.\mathrm{point}$, contradicting minimality of $T$.
  - If $v(t) = g.\mathrm{reverse}\,(v(s))$, then $r \mapsto c(s+r)$ and $r \mapsto c(t-r)$ are geodesics with identical initial data and hence agree everywhere (equivalently, `SmoothMetric.flow_reverse` directly yields $v(s+r) = g.\mathrm{reverse}\,(v(t-r))$). Evaluating at $r = (t-s)/2$ gives $v((s+t)/2) = g.\mathrm{reverse}\,(v((s+t)/2))$, forcing zero velocity and contradicting unit speed $\|v\| = 1$ from `GE-D1-sphere`.
  - Hence $\mathrm{lineProjection}\,g\,(v(s)) \neq \mathrm{lineProjection}\,g\,(v(t))$, so the two unit tangent vectors at $c(s) = c(t)$ are linearly independent (and form a basis in dimension two via `Fact (finrank ℝ B = 2)`).
- **Step 3 (Isolate every off-diagonal meeting)**: **Sound.**
  - Taking disjoint parameter neighborhoods around $s$ and $t$ (projecting injectively into $\mathbb{R}/T\mathbb{Z}$) mapping into a single chart $q$ around $x = c(s) = c(t)$, the smooth difference map $F(a,b) = q(c(a)) - q(c(b))$ has derivative $(u,w) \mapsto u\,(q\circ c)'(s) - w\,(q\circ c)'(t)$.
  - Linear independence of the two velocities together with $\dim B = 2$ makes $DF_{(s,t)} : \mathbb{R}^2 \to B$ a linear isomorphism, so the inverse function theorem isolates the zero $(s,t)$ of $F$, hence isolates the ordered meeting in $(\mathbb{R}/T\mathbb{Z})^2$.
- **Step 4 (Compactness before passing to half-open representatives)**: **Sound.**
  - At every parameter $s$, $(q \circ c)'(s) \neq 0$, so some coordinate/linear functional has nonzero derivative at $s$ and hence constant sign on a short interval, making $c$ injective on a short circle arc $A_s \subseteq \mathbb{R}/T\mathbb{Z}$.
  - $U = \bigcup_s (A_s \times A_s)$ is open in $(\mathbb{R}/T\mathbb{Z})^2$, contains the diagonal, and contains no off-diagonal meeting.
  - Because $M$ is Hausdorff (`T2Space M`) and $c$ is continuous, the coincidence set $C = (c \times c)^{-1}(\Delta_M)$ is closed in the compact torus $(\mathbb{R}/T\mathbb{Z})^2$; thus $K = C \cap U^c$ is compact and equals the exact set of off-diagonal meetings.
  - Covering $K$ by the isolating neighborhoods of Step 3 yields a finite subcover with one meeting per neighborhood, so $K$ is finite. Pulling back along the bijection $[0,T) \times [0,T) \simeq (\mathbb{R}/T\mathbb{Z})^2$ gives `pairs.Finite`, and Step 2 supplies the line inequality.

### Reuse-Map Citation Check (Non-Blocking Advisory Finding)

- **Finding (non-blocking)**: The Outline cites `SmoothMetric.line_eq_of_meet` (`formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Orbit.lean:28`) as:
  > *Adapt the velocity comparison in `SmoothMetric.line_eq_of_meet` by rewriting it for the project line projection.*

  This characterization is inaccurate in two respects:
  1. `SmoothMetric.line_eq_of_meet` does not perform the Step 1 velocity comparison (identifying equal tangent lines with $\pm v$); that is `SmoothMetric.line_eq_iff` (`SmoothMetric.lean:82`), which is already exposed via `GE-D1-line`. Rather, `SmoothMetric.line_eq_of_meet` proves that if two unit geodesics through a common basepoint meet again along sequences $a_n \to 0$ ($a_n \neq 0$) and $b_n \to 0$, then `g.line p = g.line q` (via `isLocalDiffeomorphAt_riemannianExp_zero`).
  2. `GrassmannianYangyang.lineProjection g` is already a transparent `abbrev` for `g.line`, so no rewriting for the project line projection is needed.

  **Why non-blocking**: `SmoothMetric.line_eq_of_meet` is not a frozen `proof_input` and is not relied upon by any of Steps 1–4; all four steps are mathematically complete, follow directly from the 7 audited frozen inputs and Mathlib/TauCeti, and are detailed enough for a Lean sketch. (As a helpful shortcut during formalization, `SmoothMetric.line_eq_of_meet` can actually be applied directly to isolate off-diagonal meetings in Step 3 without 2D charts or the inverse function theorem.)

## What Was Not Checked

- No Lean sketch, proof implementation, or Lake/remote verification build was run, and no axiom closure was checked, as this review is strictly `scope: expansion`.
