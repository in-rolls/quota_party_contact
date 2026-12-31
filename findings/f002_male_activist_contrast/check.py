import csv

with open("reproduction/results/cells.csv") as f:
    r = next(
        row for row in csv.DictReader(f) if row["outcome"] == "men_activists"
    )
cross = float(r["w_reserved"]) - float(r["m_open"])
gap = float(r["w_change"]) - float(r["m_change"])
assert round(cross, 1) == round(-16.3 - 12.5 + 7.7, 1)
assert round(gap, 1) == float(r["interaction"])
print(round(cross, 1), round(gap, 1))
