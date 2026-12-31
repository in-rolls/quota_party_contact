from hashlib import sha256
from pathlib import Path

import pandas as pd

path = Path("data/2017.parquet")
assert sha256(path.read_bytes()).hexdigest() == (
    "702993f3f2bffdd6c1e4f58f5caeb81992a17a52677c11ebb69465a5c6ebd1a3"
)
d = pd.read_parquet(path)
assert len(d) == 2538 and d.ward.nunique() == 272
assert d.quota.eq(d.reservation.isin(["W", "SCW"])).all()
assert d.groupby("ward").quota.nunique().eq(1).all()
assert d[~d.quota].ward.nunique() == 134
major = d[d.party.isin(["BJP", "INC", "AAP"])]
assert not major.duplicated(["party", "ward"]).any()
assert major.sex.isin(["F", "M"]).all()
women = major[(~major.quota) & (major.sex == "F")]
assert women.is_winner.eq(women["rank"] == 1).all()
cols = [
    "ward",
    "reservation",
    "candidate_name",
    "party",
    "rank",
    "votes",
    "is_winner",
    "source_row",
]
women[cols].sort_values(["ward", "rank"]).to_csv(
    "findings/f003_candidates_and_winners/results/ward_candidates.csv",
    index=False,
)
print(women.groupby("party").is_winner.agg(["size", "sum"]))
print(women.ward.nunique(), women.reservation.value_counts())
for party, group in major.groupby("party"):
    print(party, len(group), sorted(set(d.ward) - set(group.ward)))
