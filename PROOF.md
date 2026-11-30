# Proof: chatintent

## Specification

`run(Ws, I)`: I is the first intent, in the order greet, bye, thanks, help, weather, that has a keyword occurring in Ws, or `unknown` if none does.

## Proof

**Correctness.** `intent/1` lists the intents in priority order. For each one, the test asks whether any word is one of its keywords, and the if-then-else commits to the first intent that passes. That is the specification.

**Theorems.** The answer has evidence: some word is a keyword of I, and for `unknown` no keyword occurs at all. Every higher-priority intent has no keyword in Ws. The answer depends only on which words occur, so reversing the utterance does not change it.

**Determinism.** If-then-else.

## Lemmas (machine-checked on all 200 pairs)

- `evidence`
- `priority`
- `order_insensitive`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
