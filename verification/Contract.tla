---- MODULE Contract ----
\* sync: 42c91faf368591686f86d5315f3c5d2da3d0c24c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@42c91fa
\* anchor accepted: verification/model.k:5@42c91fa
\* anchor post: verification/model.k:5@42c91fa
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,23,24,25,26}
Observed == {3,4,5,6,7,8,9,10,11,12,23,24,25,26}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@42c91fa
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
