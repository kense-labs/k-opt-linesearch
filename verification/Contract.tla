---- MODULE Contract ----
\* sync: 7b66a35f7598ffb3468e76d01079691584fdd910
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7b66a35
\* anchor accepted: verification/model.k:5@7b66a35
\* anchor post: verification/model.k:5@7b66a35
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7b66a35
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
