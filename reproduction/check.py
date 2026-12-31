"""Read coefficients from publisher PDFs and reconstruct the four cells."""

import csv
import hashlib
import re
import subprocess
from pathlib import Path

ARTICLE = (
    "https://www.cambridge.org/core/services/aop-cambridge-core/content/"
    "view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/"
    "representation_from_below_how_womens_grassroots_party_activism_"
    "promotes_equal_political_participation.pdf"
)
APPENDIX = (
    "https://static.cambridge.org/content/id/urn:cambridge.org:id:article:"
    "S0003055423000953/resource/name/S0003055423000953sup001.pdf"
)
Path("data").mkdir(exist_ok=True)
Path("reproduction/results").mkdir(exist_ok=True)


def read(name, url, digest):
    pdf = Path(f"data/{name}.pdf")
    if not pdf.exists():
        subprocess.run(["curl", "-fsSL", url, "-o", str(pdf)], check=True)
    assert hashlib.sha256(pdf.read_bytes()).hexdigest() == digest
    text = subprocess.check_output(
        ["pdftotext", "-layout", str(pdf), "-"], text=True
    )
    return text.replace("−", "-").split("\f")


def row(text, label):
    line = next(
        s
        for s in text.splitlines()
        if s.strip().startswith(label) and re.search(r"\d+\.\d+", s)
    )
    return [float(x) for x in re.findall(r"-?\d+\.\d+", line)]


def save(file, header, rows):
    with open(f"reproduction/results/{file}.csv", "w", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(header.split())
        writer.writerows(rows)


paper = read(
    "article",
    ARTICLE,
    "c392b5770cd838e3e661c42132de9fa703cbad263d89d3870ab013a7c04bfa30",
)
supp = read(
    "supplement",
    APPENDIX,
    "7d2a0a62f12250c1e3439d3b572392c4927111c9ba0dfc6b6f690d90ff8ad7e6",
)
t2 = paper[8].split("TABLE 2.")[-1]
t3 = paper[9].split("TABLE 3.")[-1]
assert "1,540 additional women" in t3
assert "7.7 percentage points more likely" in paper[8]
out = []
for table, label, j, k in [(t2, "men_activists", 3, 1), (t3, "any", 1, 0)]:
    base = row(table, "Constant")[j]
    reserve = row(table, "Reserved")[j]
    woman = row(table, "Women")[k]
    term = row(table, "Interaction" if j == 3 else "Reserved 2017×")[k]
    cells = [base, base + reserve, base + woman, base + reserve + woman + term]
    changes = [reserve, reserve + term, cells[3] - base, term]
    out.append([label] + [round(100 * x, 3) for x in cells + changes])
assert out[0][1:] == [27.2, 10.9, 14.7, 6.1, -16.3, -8.6, -21.1, 7.7]
assert out[1][1:] == [67.3, 63.4, 51.6, 55.4, -3.9, 3.8, -11.9, 7.7]
save(
    "cells",
    "outcome m_open m_reserved w_open w_reserved "
    "m_change w_change w_reserved_minus_m_open interaction",
    out,
)
print(out)
app = "\n".join(supp)
a4 = app.split("TABLE A4.")[-1]
assert row(a4, "Wild bootstrap")[2] == row(t3, "Wild bootstrap")[1] == 0.064
assert row(a4, "RI p-values")[2] == row(t3, "RI p-values")[1] == 0.061
participation = []
for sex, number in [("women", 15), ("men", 16)]:
    table = app.split(f"TABLE A{number}.")[-1]
    for i, name in enumerate(["knowledge", "vote", "non_electoral"]):
        participation.append(
            [sex, name]
            + [
                row(table, r)[i]
                for r in ["Reserved", "2017", "Wild bootstrap", "RI p-values"]
            ]
        )
save("participation", "sex outcome b se wild_p ri_p", participation)
