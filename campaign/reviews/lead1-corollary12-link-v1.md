# GE-C1.2 v1 linkage request

Lead 1, Codex gpt-6.2-sol high, Task `task_746f5efa196d`, Dispatch `ctx_ba9c3ab674ba`. The provider is `GrassmannianYangyang.Provider.corollary12`.

## Candidate

```text
commit 9db26d890f7dc076e1a4737962d45db4d7f35f23
sha256 778b4f7d4e5ece3decb95514df01faa35a05640db3caf6953b55c6d3a58c1be6  blueprint/nodes/GE-C1.2.md
sha256 40d4fdcd0baf35d7cfa6da3f5489d421cf03b7b66834248c75fb97a3c2a34305  formalization_Yangyang/GrassmannianYangyang/Provider/Paper/Corollary12.lean
sha256 2ada294c7700da6c33f1182cfdcd1d1cc9a8ec227d1e62fcf87d4b9241cd089c  formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/Corollary12.lean
```

The statement was frozen at `4d31009c15c0` with fingerprint `n1:00000000495c6e5f`. The expansion at `255fd50ab` is preserved. The provider landed at `56755df020`. Intake recorded the projections and orbit definitions used directly in Step 1 at `9db26d890`. The source is overleaf/sections/01-introduction.tex:48–58 and the proposed proof is in audit/CLOSING_LEMMA.md:39–87.

The proof takes the density clause of Theorem 1.1 and moves the return equation along each marked orbit. Its projection is dense and the line-to-vector density theorem gives dense periodic vectors. Baire's theorem for the constant sequence of residual metric sets gives density of metrics having this property. The provider then chooses convergent marks, takes the tail on which exact jet matching holds, and uses the same shift for all the metrics, marks, diffeomorphisms and periods. Pullback retains unit speed and the positive period at the original tangent vector.

## Verification

- The provider compiled with no warnings in `formalization_Yangyang/.lake/logs/lead1-corollary12-provider.log`. Quality with linters passed, with evidence in `formalization_Yangyang/.lake/logs/lead1-corollary12-quality.json`.
- The proof layout and frozen diff checks passed. The prelink Lean check reported `OK GE-C1.2: sketched` in `formalization_Yangyang/.lake/logs/lead1-corollary12-prelink.log`.
- The verbatim frozen declaration with the provider substituted for its body elaborates in `formalization_Yangyang/.lake/logs/Lead1Corollary12Contract.lean`. Its axiom print has `propext`, `Classical.choice`, `Quot.sound` and inherited `sorryAx`. The inherited stubs must be listed in the scoped integration and acceptance evidence. No new stub is introduced by the provider.

## Canonical link

Import `GrassmannianYangyang.Provider.Paper.Corollary12` in `GrassmannianYangyang.Frozen.Paper.Corollary12` and use `:= Provider.corollary12 g z`. Preserve the frozen statement and fingerprint. Lead 1 will run scoped integration following linkage.
