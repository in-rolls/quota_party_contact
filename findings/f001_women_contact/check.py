import csv

with open("reproduction/results/cells.csv") as f:
    r = next(row for row in csv.DictReader(f) if row["outcome"] == "any")
women = float(r["w_reserved"]) - float(r["w_open"])
men = float(r["m_reserved"]) - float(r["m_open"])
assert round(women - men, 1) == float(r["interaction"])
print(round(20000 * women / 100), round(20000 * (women - men) / 100))
