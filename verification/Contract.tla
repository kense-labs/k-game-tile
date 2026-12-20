---- MODULE Contract ----
\* sync: 0a90c087e6902a80b1427c7c30c80b8c375ce7d5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0a90c08
\* anchor accepted: verification/model.k:5@0a90c08
\* anchor post: verification/model.k:5@0a90c08
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2}
Observed == {2}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0a90c08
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
