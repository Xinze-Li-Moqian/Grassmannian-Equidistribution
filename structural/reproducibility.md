# Running the checks

Use the pinned project Lean toolchain with the packages already checked out at the Lake manifest revisions. The scripts use the Python standard library. Run at the repository root.

    bash structural/reproduce.sh /absolute/path/to/pinned/.lake/packages

This exports efad5550 to a fresh temporary directory, inventories all sources, checks dependency revisions, builds the library, elaborates the four target equivalences, prints axioms, emits a new graph and measures expression depth. It also runs Lean kernel replay, independent closure counters and cross-version comparison. The output path is printed. The scripts do not fetch or push. The standard graph extractor is formalization/tools/Graph.lean. The graph format and group semantics are in [the earlier description](../research/DEPENDENCY_HYPERGRAPH.md). In each row the three final columns are separate prerequisite families. The gzip container timestamp is irrelevant. The digest covers the uncompressed table.

The archived sources and build measurements for the two older versions are in [baseline](../research/baseline) and [previous](../research/optimized). The latter was built at 8ceee42a. Its 571 library file hashes exactly match 0980bccf, which added research records. The new library was built from a detached checkout with the same pins. Check the historical profiles without building again with

    python3 structural/inventory.py 3499e9c5 0980bccf efad5550
    python3 structural/full_inventory.py
    python3 structural/compare.py structural/result --second structural/second/audit.json
    python3 structural/certify.py structural/result

The optional --other-build argument to compare.py takes a second graph directory with independent.json and summary.json. It requires the uncompressed graph and both reports to agree. The membership masks use bits 1, 2, 4, 8 for results 1.1 through 1.4 respectively. To compare the original smooth lemma across three built projects run

    bash structural/check-types.sh CANONICAL/formalization PREVIOUS/formalization NEW/formalization

The prototype checks use an already built local formalization. The alternative proofs do not enter the active dependency graph. Their measurement drivers can import both alternatives for comparison.

    python3 structural/phase/substitution.py
    python3 structural/sharp/check.py
    bash structural/arc-candidates/reproduce.sh

To typeset the separate proposal run pdflatex on PAPER_SIMPLIFICATIONS.tex from structural. The two additional phase notes are standalone LaTeX documents. Keep all proposed edits separate from Overleaf.
