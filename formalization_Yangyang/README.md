# Theorem 1.1 campaign formalization

Separate from [`../formalization`](../formalization), which mirrors the GitHub
library and allows no `sorry`. This project follows the owner's
`research-lean-formalization` skill: blueprint nodes in `../blueprint/`, campaign
records in `../campaign/`, configuration in `../formalization.json` (all at the repository root, with `verification.integration.lake_dir` = `formalization_Yangyang`), frozen statements
and their proofs under `GrassmannianYangyang/`. It depends on `../formalization`
by path, and on Mathlib and Tau Ceti through the shared folders
`~/Documents/AI4Math/Mathlib/<rev>` and `~/Documents/AI4Math/Tau_Ceti/<rev>`.
