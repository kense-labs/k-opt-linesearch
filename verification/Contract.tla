---- MODULE Contract ----
\* sync: 69e0de4849f649639a12cc5a643e15c1dc0bbcb8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@69e0de4
\* anchor accepted: verification/model.k:5@69e0de4
\* anchor post: verification/model.k:5@69e0de4
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2}
Observed == {1,2}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@69e0de4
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
