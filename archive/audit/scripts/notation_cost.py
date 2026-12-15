"""Compare manually annotated mathematical passages using visible tokens.

Run without arguments for the worked examples or pass a JSON file containing
a list of objects with label, definition, uses, and optional standalone.
Each use is a pair [direct expression, short expression]. Separate visible
tokens with spaces. See audit/NOTATION_BENCHMARK.md for the counting rule.
"""
import json
import sys


def examples():
    # Hypothetical aliases inside theorem statements, then actual names in proofs.
    area = "∑ j = 1 q vol g ( Σ j )"
    length = "ℓ g ( γ j )"
    yield dict(label="MNS (1)–(2), hypothetical", definition="S q = " + area,
               uses=[[area, "S q"]] * 2)
    yield dict(label="Draft (1.2), hypothetical", definition="L j = " + length,
               uses=[[length, "L j"]] * 2)

    def integral(index):
        surface = "Σ " + index
        return f"∫ {surface} Tr {surface} ( h ) d {surface}"

    ij = "N , i"
    yield dict(label="MNS (13) to first bound on p. 15",
               definition="X N , i = " + integral(ij),
               uses=[[integral(idx), "X " + idx]
                     for idx in (ij, ij, "N ( j ) , i ( j )", ij)])

    total = "∑ j = 1 N " + length
    average = total + " η γ j / " + total
    yield dict(label="Draft (3.4)", standalone=average,
               definition="μ N = " + average, uses=[])

    yield dict(label="Draft (5.5)–(5.7)", definition="F n ( h ) = w n ℓ h ( c n )",
               uses=[[f"w n ℓ {x} ( c n )", f"F n ( {x} )"]
                     for x in ("h", "g t", "g a", "g", "g t")])


def cost(tokens):
    return len(tokens.split())


def score(row):
    direct = cost(row.get("standalone", ""))
    definition = named = cost(row["definition"])
    for long_form, short_form in row["uses"]:
        direct += cost(long_form)
        named += cost(short_form)
    if not direct or not definition:
        raise ValueError("Supply both a direct passage and a definition.")
    return len(row["uses"]), definition, direct, named, direct / named


def main():
    if len(sys.argv) == 1:
        data = examples()
    elif len(sys.argv) == 2:
        with open(sys.argv[1], encoding="utf-8") as file:
            data = json.load(file)
    else:
        raise SystemExit("Usage: python3 notation_cost.py [passages.json]")
    print("| Passage | Uses | Definition | Direct | Named | Direct / named |")
    print("|---|---:|---:|---:|---:|---:|")
    for row in data:
        count, definition, direct, named, ratio = score(row)
        print(f"| {row['label']} | {count} | {definition} | {direct} | {named} | {ratio:.2f} |")


if __name__ == "__main__":
    main()
