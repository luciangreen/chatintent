# chatintent

Keyword intent classifier for a chatbot

Classifies an utterance into a chatbot intent (greet, bye, thanks, help or weather) by keyword lookup. Intents are tried in priority order, and the answer is `unknown` if no keyword appears.

Based on: newos (chatbot), retromr

## Usage

```prolog
?- consult('chatintent.pl').

?- run([hello], Out).
Out = greet.

?- run([the], Out).
Out = unknown.

?- run([hi,bye], Out).
Out = greet.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `chatintent.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
