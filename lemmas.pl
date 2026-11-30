% Machine-checked lemmas for chatintent: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(evidence).
lemma_name(priority).
lemma_name(order_insensitive).

lemma(evidence, Ws, I) :- ( I == unknown -> \+ (keywords(_, Ks), member(W, Ws), memberchk(W, Ks)) ; keywords(I, Ks), member(W, Ws), memberchk(W, Ks), ! ).
lemma(priority, Ws, I) :- ( I == unknown -> true ; forall((intent(J), J \== I, before(J, I)), \+ (keywords(J, Ks), member(W, Ws), memberchk(W, Ks))) ).
lemma(order_insensitive, Ws, I) :- reverse(Ws, R), run(R, I2), I2 == I.
before(J, I) :- findall(X, intent(X), Xs), nth1(A, Xs, J), nth1(B, Xs, I), A < B.
