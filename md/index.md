---
title: "Vaibhav Karve"
subtitle: "[CV](CV.pdf) [GitHub](https://github.com/vaibhavkarve) [LinkedIn](https://www.linkedin.com/in/vaibhav-karve/)"
description: "Vaibhav Karve is a data scientist with a PhD in mathematics. Research, teaching and notes on graph theory, logic, topology and Python."
home-link: false
number-sections: false
---

Name in Devanagari: [वैभव कर्वे]{lang=und-Deva}    Name in IPA: [ʋəibʱəʋə kərʋeː]{lang=und-fonipa}

I am a Senior Data Scientist at [SimSpace](https://simspace.com/). In 2021 I received my PhD from the
[Department of Mathematics](https://math.illinois.edu) at the University of Illinois at Urbana-Champaign
under the advisement of [Anil N. Hirani](https://hirani.web.illinois.edu/).

My research interests lie in data science, graph theory, logic, algorithms
and computational topology. My doctoral thesis,
[*Graphical structure of unsatisfiable boolean formulae*](satisfiability/thesis.pdf),
combines the tools of graph theory and topology to analyze boolean
satisfiability -- a classic problem in logic and computer science.

I am also interested in computer-assisted formalized mathematics and interactive
theorem proving, in particular with the Lean theorem prover.

# Research

- List of journal publications

|      |                                                           |                                                                                                                                  |
|------|-----------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| 2021 | **Karve**, Hirani                                         | [GraphSAT -- a decision problem connecting satisfiability and graph theory](https://arxiv.org/abs/2105.11390)                    |
| 2021 | **Karve**, Yager, Abolhelm, Work, Sowers                  | [Seasonal Disorder in Urban Traffic Patterns: A Low Rank Analysis](https://link.springer.com/article/10.1007/s42421-021-00033-4) |
| 2020 | **Karve**, Hirani                                         | [The complete set of minimal simple graphs that support unsatisfiable 2-CNFs](https://doi.org/10.1016/j.dam.2019.12.017)         |
| 2017 | Wu, Shindnes, **Karve**, Yager, Work, Chakraborty, Sowers | [Congestion Barcodes: Exploring the Topology of Urban Congestion Using Persistent Homology](https://arxiv.org/abs/1707.08557)    |

These publications are also listed at [UIUC math](https://math.illinois.edu/graduate-papers) and [Google scholar](https://scholar.google.com/citations?hl=en&user=_JqNTooAAAAJ).

- [Graph satisfiability](satisfiability/index.md)[^1]
- [Model theory in Lean](igl2020.md)
- [Axiomatic geometry in Lean](leanteach_2020.md)
- [Manhattan traffic](manhattan_traffic.md)
- Past projects
  - [Congestion barcodes](congestion_barcodes.md)

# Software

These are the packages I currently maintain.

[normal-form](https://vaibhavkarve.github.io/normal-form/) (Python)
:   Conjunctive normal forms and boolean satisfiability.
    [Documentation](https://vaibhavkarve.github.io/normal-form/),
    [GitHub](https://github.com/vaibhavkarve/normal-form),
    [PyPI](https://pypi.org/project/normal-form/)

[distribution-algebra](https://vaibhavkarve.github.io/distribution-algebra/) (Python)
:   A calculator for random variables, to add, multiply and combine probability distributions like numbers.
    [Documentation](https://vaibhavkarve.github.io/distribution-algebra/),
    [GitHub](https://github.com/vaibhavkarve/distribution-algebra),
    [PyPI](https://pypi.org/project/distribution-algebra/)

[graphsat](https://github.com/vaibhavkarve/graphsat) (Python)
:   Graph satisfiability, the subject of my [PhD research](satisfiability/index.md).
    [GitHub](https://github.com/vaibhavkarve/graphsat)

[multihypergraph](https://github.com/vaibhavkarve/multihypergraph) (Python)
:   Graphs with multi-edges, hyper-edges and looped edges.
    [GitHub](https://github.com/vaibhavkarve/multihypergraph),
    [PyPI](https://pypi.org/project/multihypergraph/)

[mutatest2](https://github.com/vaibhavkarve/mutatest2) (Python)
:   Mutation testing, a fork of mutatest that supports newer versions of Python.
    [Documentation of the original mutatest](https://mutatest.readthedocs.io/en/latest/),
    [GitHub](https://github.com/vaibhavkarve/mutatest2),
    [PyPI](https://pypi.org/project/mutatest2/)

[orrery](https://github.com/vaibhavkarve/orrery) (Rust)
:   A gravity simulator built on the Bevy game engine, in early development.
    [GitHub](https://github.com/vaibhavkarve/orrery)

# Teaching

My ever-evolving [teaching philosophy](Teaching_Philosophy_Statement.pdf).

- Math490: Computational mathematics

- Merit program @ Math UIUC

- [Model theory in Lean @ Illinois Geometry Lab](igl2020.md)

- [LeanTeach 2020 @ Illinois Geometry Lab + UniHigh Summer program](leanteach_2020.md)

- Classical constructions @ Summer Illinois Math Camp, UIUC

- Past courses

  |             |     |                                                                          |
  |-------------|-----|--------------------------------------------------------------------------|
  | 2021 Spring | TA  | **Math 241** (*Merit*) Calculus III                                      |
  | 2020 Fall   | RA  | supervisor: Anil N. Hirani                                               |
  | 2020 Spring | TA  | **Math 490** Computational Mathematics                                   |
  | 2019 Summer | RA  | David G. Bourgin Fellow                                                  |
  | 2019 Spring | TA  | **Math 490** Computational Mathematics                                   |
  | 2019 Fall   | RA  | supervisor: Anil N. Hirani                                               |
  | 2018 Spring | RA  | supervisor: Richard Sowers                                               |
  | 2018 Fall   | TA  | **Math 285** (*Merit*) Intro to differential equations + Merit TA mentor |
  | 2017 Summer | RA  | supervisor: Richard Sowers                                               |
  | 2017 Spring | TA  | **Math 231** (*Merit*) Calculus II                                       |
  | 2017 Fall   | TA  | **Math 241** (*Merit*) Calculus III + Merit TA mentoring                 |
  | 2016 Spring | TA  | **Math 241** Calculus III                                                |
  | 2016 Fall   | TA  | **Math 221** (*Merit*) Calculus I                                        |
  | 2015 Fall   | TA  | **Math 241** Calculus III                                                |

# Notes

These are mostly notes I have taken as part of self-studying various
things. They are not meant to be comprehensive notes -- just a collection of
things I found interesting at different times and wished to keep a record of.

The longest and most complete ones are the [git workflow](git_workflow.md),
[Python's type theory](pytype.md), the [Python data model](python_data_model.md),
[linear programming](linear_programming.md) and the
[theory of computation](theory_of_computation.md).

## Programming

- [Git workflow](git_workflow.md)
- [Haskell](haskell.pdf) (PDF)
- [Lua](lua.pdf) (PDF)
- [Python data model](python_data_model.md)
- [Python multiprocessing](python_multiprocessing.md)
- [Python sqlite3](python_sqlite.md)
- [Python's type theory](pytype.md)
- How I set up this website
  - pages are written in Markdown and converted to HTML with [Pandoc](https://pandoc.org/),
  - also set up the sitemap.

## Logic and computation

- [Boolean satisfiability](boolean_satisfiability.md)
- [Category theory and Haskell](category_theory_and_haskell.pdf) (PDF)
- [Coq](coq.pdf) (PDF)
- [Lambda calculus](lambda_calculus.md)
- [Model theory](model_theory.md)
- [Satisfiability ala Knuth](taocp_sat.md)
- [Theory of computation](theory_of_computation.md)
- [Type theory](type_theory.md)

## Geometry and topology

- [Algebraic geometry](algebraic_geometry.pdf) (PDF)
- [Algebraic topology](algebraic_topology.pdf) (PDF)
- [Cohomology](cohomology.md)
- [Combinatorial vector fields](combinatorial_vector_fields.pdf) (PDF)
- [Geometry](geometry.md)
- [Homology](homology.pdf) (PDF)
- [Persistent homology](persistent_homology.md)

## Other notes

- [Esperanto](esperanto.pdf) (PDF)
- [German verbs](de/verbs.md)
- [Linear programming](linear_programming.md)
- [Mathematical tidbits](tidbits.md)
- [Philosophy](philosophy.pdf) (PDF)

# Everything else

- [6174 : Kaprekar's constant visualized](6174.md)
- [My areas of interest according to the Mathematics Subject Classification](msc.md)
- [Recognizing patterns in New York traffic : 4 min video](https://mediaspace.illinois.edu/media/t/1_6n9da3ph/10797641)
  as part of UIUC Graduate College's Research Live! 2016 competition.
- [My Goodreads profile](https://goodreads.com/vaibhavkarve)

# Footnotes {#footnotes-heading}

[^1]: this work was funded in Fall 2020 by the [David G. Bourgin Mathematics Fellowship](https://math.illinois.edu/academics/graduate-program/funding/graduate-awards-and-fellowships/david-g-bourgin-mathematics).
