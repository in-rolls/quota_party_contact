"""Check the two Table 2–3 comparisons from four aggregate cells."""

import csv
from math import isclose
from pathlib import Path

RESULTS = Path(__file__).parent / "results"


def rows(filename):
    with (RESULTS / filename).open(encoding="utf-8") as source:
        return list(csv.DictReader(source))


def main():
    counts = rows("respondents.csv")
    cells = {(int(r["res2017"]), int(r["d_gender"])): r for r in counts}
    if len(counts) != 4 or set(cells) != {(0, 0), (0, 1), (1, 0), (1, 1)}:
        raise ValueError("Expected four distinct reservation-by-sex cells")
    if sum(int(r["n"]) for r in counts) != 1601:
        raise ValueError("Unexpected Table 3 sample size")
    estimates = {
        (r["outcome"], r["contrast"]): float(r["estimate"])
        for r in rows("contrasts.csv")
    }
    for outcome in ("any", "men_only"):
        rates = {}
        for key, r in cells.items():
            if not 0 <= int(r["men_only"]) <= int(r["any"]) <= int(r["n"]):
                raise ValueError(f"Invalid counts in cell {key}")
            rates[key] = int(r[outcome]) / int(r["n"])
        women = rates[1, 1] - rates[0, 1]
        men = rates[1, 0] - rates[0, 0]
        contrasts = {
            "women": women,
            "men": men,
            "gap_change": women - men,
            "reserved_women_vs_open_men": rates[1, 1] - rates[0, 0],
        }
        print(outcome)
        for label, value in contrasts.items():
            if not isclose(value, estimates[outcome, label], abs_tol=1e-12):
                raise ValueError(f"Mismatch for {outcome} / {label}")
            print(f"  {label:28s} {100 * value:+6.2f} percentage points")


if __name__ == "__main__":
    main()
