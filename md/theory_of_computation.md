---
title: "Theory of Computation"
description: "Reading group notes on Michael Sipser's Introduction to the Theory of Computation."
toc-depth: 2
notes: true
---

Notes taken from Reading Group

Reference
:   Book by Michael Sipser -- Introduction to theory of
    computation

# Finite automata

Part 1 will be Computability. Part 2 will be Complexity.

Finite state machine (Q, Σ, δ, q₀, F) a.k.a deterministic automaton

- Q = finite set of states
- Σ = finite alphabet
- δ : Q × Σ → Q
- q₀ = start state
- F = final state

A subset X ⊆ Σ\* which has an automata M that accepts X is called a
[regular language]{.underline}.

HW
:   construct automata that accepts Σ = {a, b} and X = all strings
    that start and end with different letters.

Solution
:   ![](img/theory_of_computation_hw_1_sol.png){alt="Diagram of a DFA. From the start state q0, reading a leads to q1 and reading b leads to q2. From q1, a stays and b leads to an accept state, where b stays and a returns to q1. From q2, b stays and a leads to a second accept state, where a stays and b returns to q2."}

Regular languages are closed under:

- Complementation (under Σ\*)
- Union and Intersection
- Concatenation
- Kleene Star (i.e. unbounded concatenation)

Philosophically, DFAs are "memoryless".

[Nondeterministic automaton]{.underline} (Q, Σ, δ, q₀, F)

- δ : Q × Σ~ε~ → P(Q)

where,

- ε = empty string
- Σ~ε~ = Σ ∪ ε
- P(Q) = power set of Q

In a "run" pick some possible paths that can be taken. Accept if any
run with a given input ends in an accept state.

Theorem
:   For every NFA, there is an equivalent DFA. Equivalent
    means they accept the same

Proof idea
:   Given δ : Q × Σ~ε~ → P(Q), construct δ' : P(Q) × Σ~ε~ →
    P(Q). Then δ' is a transition function for a
    DFA. Need to show that δ' being partial function on
    P(Q) is not going to be an issue.

# Regular expressions

They are another way to represent a regular language. ∅ is the
language that contains no symbols. ε is the language that only
contains the empty string. These are two different languages and are
accepted by two different DFAs.

Regular expression can contain:

1.  ∅, ε
2.  Any character in Σ
3.  Parentheses, for grouping.
4.  Concatenation
5.  Union, ∪ or \|
6.  Kleene star \* (binds tighter than all other symbols)

Any finite language is regular -- we can just list out all the
elements.

Regular language ↔ ∃ a DFA that accepts it ↔ there is a

[Pumping lemma]{.underline} is a necessary but not sufficient condition for a
language to be regular.

Examples of non-regular language:

1.  L = {1ⁿ where n is prime}
2.  L = {1ⁿ where n is composite}

Pushdown automata (PDA) are automata with stacks (read from top of
stack and then shove any number of symbols on top). Change of state
can depend on the input (top element of stack).

A language recognized by a PDA is called **context-free**. PDAs have
arbitrarily large memory (unlike DFAs) but they don't have arbitrary
access!

Context-free grammars (CFG) are another way to write context-free
languages. What makes a CFG context free is that its rules are for
replacing a single variable at a time in a way that is independent of
other surrounding characters.

CFGs are **not** closed under intersection and complementation!
Non-example of CFG is: {aⁿbⁿcⁿ : n ∈ ℕ}.

# Turing Machines

Similar to DFA but has unlimited and unrestricted memory. The stack is
no longer losing information when we pop values. The memory is modeled
as an infinite tape. The tape is more central to these machines than
the state descriptors.

In most formal definitions we state that the pointer can move one cell
to the left or right. But in fact, this is equivalent to a pointer
that can move to any arbitrary position.

A Turing Machine might accept, reject or go on forever. Halting or not
halting is what determines the decidability of a problem.

TM := (Q, Σ, Γ, δ, q₀, q~accept~, q~reject~)

- Q = Set of states
- Σ = Alphabet for input strings
- Γ = Alphabet for writing to the tape. Σ ⊂ Γ. Blank symbol ∈ Γ-Σ.
- δ : Q × Γ → Q × Γ × {L, R} is the transition function
- q₀ ∈ Q is initial state
- q~accept~ ∈ Q is accept state
- q~reject~ ∈ Q is reject state. q~accept~ ≠ q~reject~.

1.  If a string ends run in q~accept~, then TM accepts string.
2.  If no run halts then, the TM neither accepts nor rejects.
3.  If all runs that halt end in a q~reject~, then string is rejected.

Note that Q, Σ, Γ all should be **finite** sets.

For non-deterministic TM,
δ : Q × Γ → P(Q×Γ×{L, R})

# Decidability

If a TM accepts a language then the language is *recognizable*. (**Recursively enumerable**)

A TM that always halts is called a *decider*. A language that is
recognized by a decider is said to be *Decidable*. (**Recursive**)

Decidable ⇒ Recognizable (converse not true).

A language that is recognizable but not decidable is the Halting
problem.

Call a language L ⊆ Σ\* *decidable* if there is a TM M such that for
all w ∈ Σ\*,

1.  M accepts w iff w ∈ L, and
2.  M rejects w iff w ∉ L, and
3.  M never loops on any run infinitely.

Examples:

- Multiplication is turing recognizable and decidable.
- The language {⟨A, w⟩ \| A is a DFA that accepts input w} is decidable

Decidability is equivalent for deterministic and non-deterministic
TMs. But the complexity questions are not equivalent.

Not all languages that [Turing-recognizable]{.underline} are decidable.

# Halting problem

Halting problem
:   The language HALT = {⟨M, w⟩ \| M is a TM that accepts input w} is undecidable.

Proof
:   By contradiction.

HALT is turing-recognizable.

# Time complexity

Let g : ℝ⁺ → ℝ⁺. Then O(g(n)) is the set of functions f : ℝ⁺ → ℝ⁺ for
which ∃ M ∈ ℝ⁺ such that f(x) ≤ Mg(x) for all sufficiently large x.

f ∈ Θ(g) ↔ f ∈ O(g) ∧ g ∈ O(f). So Θ is more precise than O.
Because for example, O(n²) ⊂ O(n³).

P ⊂ NP ⊂ PSPACE ⊂ EXPTIME P ≠ EXPTIME. Therefore, at least one other
the inclusions above must be strict.

# Space complexity

Let M be a halting Turing machine. The space complexity of M is the
function f : ℕ → ℕ where f(n) is the max number of tape cells M scans
on any input of length n (if non-deterministic, then max over all
branches).

Problems that require lots of space are usually harder than problems
that require lots of time.

## Space classes

Let f : ℕ → ℝ⁺.

- SPACE(f(n)) := {Languages decided by O(f(n)) space TM}
- NSPACE(f(n)) := {Languages decided by O(f(n)) space non-det TM.}
- TIME(f(n)) := {Languages decided by O(f(n)) time}
- PSPACE = ⋃ₖ SPACE(nᵏ)
- NPSPACE = ⋃ₖ NSPACE(nᵏ)
- L = {uses log space for det TM}
- NL = {uses log space for non-det TM}

Results:

- SAT ∈ SPACE(n) ⊂ PSPACE
- NL ⊆ P
- Savitch's theorem: NSPACE(f(n)) ⊆ SPACE(f(n)²)
- Corollary: PSPACE = NPSPACE
- Inclusion chain: P ⊆ NP ⊆ PSPACE ⊆ EXPSPACE. But we know that P ⊂ EXPSPACE.
- Also: co-PSPACE = PSPACE
