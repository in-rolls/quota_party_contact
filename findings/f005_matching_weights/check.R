.libPaths(c("data/lib",.libPaths()))
library(MatchIt)
d <- readRDS("data/deposit/analysissurveydata.RDS")
# Lines 731–738 select extra survey questions before the blanket na.omit.
keep <- c("d_gender","boothname","mcdvisitredcode","mcdvisit","femalevisit",
          "malevisit","mixvisit","res2007","res2012","res2017","educatehighschool",
          "evermarried","d_age_val","borndelhi","employed","child","casterel2",
          "ownhouse","d_hsize","z2householditems","enumerator_gender","wardteamid",
          "know_mcdcouncillor2.b","know_mcdparty2.b","know_mcdreswomen.b",
          "p_yn_votemcd","q_yn_regcomplaint","p_yn_mcdmet","p_partici_polisoccause",
          "p_partici_actionpolisoc","p_partici_womencause","p_partici_actionenvi",
          "knowledgeindex","ppindex","nonppindex")
sample <- na.omit(d[keep])
x <- "educatehighschool+evermarried+d_age_val+borndelhi+employed+child+ownhouse+factor(casterel2)"
audit <- function(z) {
  design <- matchit(reformulate(x,"mcdvisit"),z,method="full",distance="glm",link="probit")
  m <- match.data(design,data=z)
  stopifnot(identical(rownames(z),rownames(m)),sd(m$weights)>0)
  do.call(rbind,lapply(keep[33:35],function(y) {
    f <- reformulate(c("mcdvisit","factor(wardteamid)",x),y)
    plain <- lm(f,z)
    after <- lm(f,m)
    weighted <- lm(f,m,weights=weights)
    stopifnot(identical(coef(plain),coef(after)))
    data.frame(woman=z$d_gender[1],reserved=z$res2017[1],outcome=y,n=nrow(m),
               min_w=min(m$weights),max_w=max(m$weights),
               before=coef(plain)[2],after=coef(after)[2],weighted=coef(weighted)[2])
  }))
}
results <- do.call(rbind,lapply(split(sample,sample[c("d_gender","res2017")]),audit))
print(results,digits=4)
write.csv(results,"findings/f005_matching_weights/results/matching.csv",row.names=FALSE)
# Supplement A5–A10, any contact, columns 10 and 5 in the printed row order.
stopifnot(all(round(results$after,3)==c(.124,.176,.128,.024,.077,.063,
                                        .161,.141,.062,.125,.119,.067)))
