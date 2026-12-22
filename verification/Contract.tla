---- MODULE Contract ----
\* sync: eed991f86db08fd42837b416dce578eb0283ebfc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@eed991f
\* anchor accepted: verification/model.k:5@eed991f
\* anchor post: verification/model.k:5@eed991f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,23,24,25,26,29}
Observed == {3,4,5,6,7,8,9,10,11,12,23,24,25,26,29}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@eed991f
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
