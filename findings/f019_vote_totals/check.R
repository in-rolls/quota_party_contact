w <- read.csv("data/deposit/Municipal_TurnoutMappingResData.csv")
stopifnot(nrow(w) == 816, !anyDuplicated(w[c("election", "wardno")]))
w$excess <- w$votes1 + w$votes2 - w$tot_voter
w$disagreement <- w$totalvotes - w$tot_voter
w$over_roll <- w$totalvotes - w$tot_electorate
print(with(w, table(election, abs(disagreement) > 100)))
print(with(w, table(election, excess > 0)))
# Independent reading of the two commission winner and runner-up reports.
for (ward in c("099-N", "020-S")) {
  x <- subset(w, wardno == ward & election == 2017)
  sec <- if (ward == "099-N") c(11101, 8525) else c(12855, 12538)
  stopifnot(nrow(x) == 1, all(c(x$votes1, x$votes2) == sec), sum(sec) > x$tot_voter)
}
out <- subset(w, excess > 0 | over_roll > 0,
  select = c(
    election, wardno, wardname, tot_electorate, tot_voter,
    totalvotes, votes1, votes2, excess, over_roll
  )
)
print(out)
write.csv(out, "findings/f019_vote_totals/results/election_totals.csv", row.names = FALSE)
