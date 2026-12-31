"""Apply the Pakistan interviewer diagnostics to anonymous Delhi responses."""

import sys
from itertools import combinations
from pathlib import Path

import numpy as np
import pandas as pd
from interviewer_checks import (
    battery_nonresponse,
    interviewer_similarity,
    pattern_repetition,
    percent_match,
    straightlining,
)

out = Path(__file__).parent / "results"
d = pd.read_csv(sys.argv[1])
items = list(d.columns[6:])
assert len(items) == 33 and items[17] == "eng_agency_eventstime"
assert d.groupby("team").ward.nunique().max() == 1
d["cell"] = d.team * 2 + d.sex
assert d.cell.nunique() == d[["team", "sex"]].drop_duplicates().shape[0]
scales = ["d_polinterest", "p_votemcd.b", "p_contestmcd.b", "p_mcdinfluence.b"]
complete = d.dropna(subset=scales)
assert complete[scales].isin(range(11)).all().all()
a = percent_match(d, items, area="cell", interviewer="id", within_area=True)
b = interviewer_similarity(d, items, "id", "cell", seed=0)
c = pattern_repetition(complete, scales, "id", "cell", seed=0)
e = straightlining(complete, scales, "id", "cell")


politics = interviewer_similarity(d, items[17:], "id", "cell", seed=0)
background = interviewer_similarity(d, items[:17], "id", "cell", seed=0)
missing = battery_nonresponse(d, ["contact"], "id", "cell")
summary = []
for label, x in [
    ("all", b),
    ("political", politics),
    ("background", background),
    ("repeated", c),
    ("constant", e),
    ("missing_contact", missing),
]:
    summary.append(
        dict(
            check=label,
            n=x.interviews.sum(),
            flagged=x.flagged.sum(),
            minimum_adjusted=x.p_adjusted.min(),
            pooled_excess=x.attrs.get("excess"),
            pooled_p=x.attrs.get("p_value"),
        )
    )


def write(x, file):
    x.to_csv(out / file, index=False, float_format="%.8f")


write(pd.DataFrame(summary), "screens.csv")
write(pd.DataFrame([a.attrs]), "pairs.csv")
write(
    b.drop(columns="id").sort_values("excess", ascending=False),
    "similarity.csv",
)
data = d.dropna(subset=["contact"])


def fit(excluded):
    z = data[~data.id.isin(excluded)]
    x = np.column_stack([np.ones(len(z)), z.quota, z.sex, z.quota * z.sex])
    y = z.contact.to_numpy()
    beta = np.linalg.lstsq(x, y, rcond=None)[0]
    score = (x @ np.linalg.inv(x.T @ x)[:, 3]) * (y - x @ beta)
    se = np.linalg.norm(pd.Series(score).groupby(z.ward.to_numpy()).sum())
    return dict(
        omitted=len(excluded),
        n=len(z),
        men=beta[1],
        women=beta[1] + beta[3],
        interaction=beta[3],
        ward_se=se,
    )


results = []
for label, x in [
    ("baseline", None),
    ("similarity", b),
    ("political", politics),
    ("background", background),
    ("missing_contact", missing),
]:
    excluded = [] if x is None else list(x.loc[x.flagged, "id"])
    results.append(dict(screen=label, **fit(excluded)))
base = results[0]
assert np.allclose(
    [base["interaction"], base["ward_se"]], [0.07711088068, 0.03738653079]
)
# Independently compare each regression with the four observed cell means.
for result, x in zip(
    results, [None, b, politics, background, missing], strict=True
):
    z = data if x is None else data[~data.id.isin(x.loc[x.flagged, "id"])]
    means = z.groupby(["quota", "sex"]).contact.mean().unstack()
    change = means.loc[1] - means.loc[0]
    assert np.isclose(change[1] - change[0], result["interaction"])
write(pd.DataFrame(results), "sensitivity.csv")
k = results[1]["omitted"]
assert 0 < k < 8
values = np.array(
    [fit(s)["interaction"] for s in combinations(data.id.unique(), k)]
)
write(
    pd.DataFrame(
        [
            dict(
                omitted=k,
                sets=len(values),
                minimum=min(values),
                median=np.median(values),
                maximum=max(values),
                positive=sum(values > 0),
            )
        ]
    ),
    "subsets.csv",
)
