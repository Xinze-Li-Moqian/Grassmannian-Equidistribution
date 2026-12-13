# Phase 1 verification

2026-12-13 UTC · Lean 4.37.0-rc2 on arm64, Lake 5.0.0-src+97c12b4.
The [mathematical index](INFRASTRUCTURE.md) records the hypotheses of the
results checked here. This migration adds no mathematical declarations.

## Recover the previous edition

[lean-before-phase1-2026-12-13.zip](checkpoints/lean-before-phase1-2026-12-13.zip)
contains all 73 original package files, including the lock files, and a
`verification/` directory with the build and test logs, source and compiled
inventories, printed public types, axiom reports and kernel log. Its SHA-256 is
`e08720e545342311f47eb2faf371460496d5b7dcc3fd957050971998d81edffd`.
Extract it into a separate empty directory. In that directory use
`shasum -a 256 -c verification/files.sha256` to verify the source.
The pre-migration kernel replay completed over all 62 modules of the old
`Microlocal` subtree before the move.

## Scope and differences

| Check | Before | After |
| --- | ---: | ---: |
| Library modules excluding the root | 65 | 77 |
| Outside the root's public import closure, excluding drivers | 0 | 0 |
| Standalone Lean files | 2 | 4 |
| Direct local imports including the root | 91 | 115 |
| Direct external imports in the library | 218 | 99 |
| Public / private handwritten declarations | 284 / 47 | 284 / 47 |
| Public / private theorems | 208 / 44 | 208 / 44 |
| Public / private definitions | 60 / 3 | 60 / 3 |
| Structures / abbreviations | 14 / 2 | 14 / 2 |
| Distinct compiled constants including helpers | 807 | 804 |
| Examples in `Checks.lean` | 8 | 8 |
| Type checks in `Checks.lean` / `Infrastructure.lean` | 29 / 67 | 40 / 107 |
| Distinct `#print axioms` reports | 224 | 292 |

- **Imports.** The previous `Microlocal` directory mixed several subjects.
  Splitting these files made their local dependencies explicit. The root now
  exports seven modules and reaches all 77. No in-repository caller outside
  the updated drivers required a legacy import. Use the [migration map](INVENTORY.md#previous-import-paths)
  for direct imports from other projects. All declaration namespaces remain
  unchanged. The library has 61 direct Tau Ceti imports and 38 Mathlib imports.
- **Types and proofs.** [The API comparison](scripts/CompareAPI.lean) read
  pre-migration objects as data in the new environment. It compared 331 named
  declarations and 107 constructors and projections with zero mismatches.
  It checks binder visibility, universe arity and definitional equality of
  types, and also compares definition bodies. It handles the changed private
  module prefixes. The [source check](scripts/inventory.py) matched the
  original declaration blocks including proof text, as well as names, kinds
  and visibility. The eight example bodies are unchanged. All 284 `#check @`
  outputs agree. In the separate field printout for `CutoffSequence`, Lean
  renamed one universe parameter from `u_2` to `u_1`.
- **Generated constants.** Moving `TimeMap.ofGerm` into the same module as
  `TimeMap.trans` lets Lean share generated proof terms. The old
  `ofGerm._proof_10` through `_proof_12` no longer have separate entries.
  Some private notation helpers carry new file names and the generated
  `angularFourier_eq_integral` simplification lemmas have shifted indices.
  The automatic equation lemma `TimeMap.back.eq_1` requested in two branches
  counts once. [The audit](scripts/Audit.lean) rejects duplicate owners except
  for reserved generated names without a source range.
- **Axioms.** Every one of the 331 handwritten constants has the same axiom
  set before and after. `lake test` now reports all 284 public declarations
  and the same eight upstream results. All 224 previous reports agree by name.
  The audit also checks private and compiler-generated constants. Of the 804
  distinct constants, 735 use the three allowed axioms, 56 use only `propext`
  and 13 use none. The allowed set is `propext`, `Classical.choice` and
  `Quot.sound`. No local axiom or admitted proof was introduced.

## Reproduce the checks

From this directory after the pinned dependency checkouts are available, run

```sh
lake build
lake test
lake lean Infrastructure.lean
python3 scripts/inventory.py --migration
python3 scripts/verify_migration.py
LEAN_NUM_THREADS=2 lake env leanchecker -v GrassmannianEquidistribution
```

The default build covers the root and every library module. The four separate
Lean files are [Checks](Checks.lean), [Infrastructure](Infrastructure.lean),
[Audit](scripts/Audit.lean) and [CompareAPI](scripts/CompareAPI.lean).
The first two run via Lake. The last two run via the Python scripts. The
inventory checks the public closure, the full dependency graph including
proof-only imports, the separation of `Paper`, and independence of the smooth
wave front and smooth orbit modules from analytic wave front theory.
Its source scanner follows the package convention of starting named declarations
in column one. `--migration` fixes the exact source inventory of this checkpoint.
For later mathematical development use the normal check without this flag.

[verify_migration.py](scripts/verify_migration.py) creates two empty temporary
package directories. It extracts the old package, copies only current Lean
files and the three Lake and toolchain files to the new one, and checks the
manifest revisions and tracked files of all ten dependencies. It passes
their paths to Lake with `--packages` and disables the artifact cache with
`--no-cache`. The script checks each `LEAN_PATH` against the corresponding
local build directory, pinned dependency builds and the Lean installation.
It compares emitted library modules with the source list before running
tests, the standalone index, the axiom audit and the API comparison.
A separate kernel replay uses Lean's own kernel for local modules over their
imports. Upstream libraries are reused at the pinned versions.

## Recorded results

Both the independent source-only build and the workspace build after
`lake clean GrassmannianEquidistribution` passed `lake build`, `lake test`
and `lake lean Infrastructure.lean`. The replay in the independent tree
exited with status zero. Its 78 distinct module names exactly match the root
and all library files. The two builds produced byte-identical public, server
and private Lean objects for all 78 modules. The type and infrastructure
outputs and compiled inventories match byte for byte. Only the first line
with elapsed time differed in the test logs. The two-tree verification
script also passed from the archived source and the new Lean files.

In temporary copies, removing any single one of the 99 remaining external
imports or 108 non-root local imports made the affected library module fail
to elaborate. Each of the seven root exports is needed for public coverage.
The external imports of `Checks.lean` and `Infrastructure.lean` were also
tested individually. These checks concern the current module boundaries.

The [verification archive](checkpoints/phase1-verification-2026-12-13.zip)
contains the logs, the two compiled declaration inventories, a list of hashes
for the matching objects, and the package checksums. It contains no compiled
objects. To check the current sources, extract that archive elsewhere and run
`shasum -a 256 -c /path/to/package.sha256` from this directory.
