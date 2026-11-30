%% chatintent - Keyword intent classifier for a chatbot
%% Based on: newos (chatbot), retromr
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Words, Intent) :- ( intent(Intent), keywords(Intent, Ks), member(W, Words), memberchk(W, Ks) -> true ; Intent = unknown ).

intent(greet). intent(bye). intent(thanks). intent(help). intent(weather).

keywords(greet, [hello, hi, hey]).
keywords(bye, [bye, goodbye]).
keywords(thanks, [thanks, thank]).
keywords(help, [help, how]).
keywords(weather, [rain, sun, weather]).
