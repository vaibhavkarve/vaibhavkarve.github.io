---
title: "Type theory"
description: "Notes on type theory, starting with the Curry-Howard isomorphism."
toc-depth: 2
notes: true
---

# The Curry-Howard Isomorphism

| Type theory     | Set theory         | Logic             |
|-----------------|--------------------|-------------------|
| A : Type        | set                | proposition       |
| a : A           | element            | proof             |
| A → B           | set of functions   | implication       |
| A × B           | cartesian product  | conjunction       |
| A + B           | disjoint union     | disjunction       |
| unit            | singleton          | ⊤                 |
| empty           | ∅                  | ⊥                 |
|                 |                    |                   |
| x:A ⊢ B(x):Type | {B~x~}~x\ ∈\ A~     | predicate         |
| x:A ⊢ b(x):B(x) | family of elements | conditional proof |
| Σ (x:A), B(x)   | ⊔~x\ ∈\ A~ B~x~    | ∃ (x : A), B(x)   |
| Π (x:A), B(x)   | Π~x\ ∈\ A~ B~x~    | ∀ (x : A), B(x)   |
