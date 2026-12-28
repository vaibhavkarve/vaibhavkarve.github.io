---
title: "Vaibhav Karve"
subtitle: "[CV](CV.pdf) [GitHub](https://github.com/vaibhavkarve) [LinkedIn](https://www.linkedin.com/in/vaibhav-karve/) [Contact](#contact)"
description: "Vaibhav Karve is a data scientist with a PhD in mathematics. Research, teaching and notes on graph theory, logic, topology and Python."
home-link: false
profile: true
number-sections: false
---

I am a Senior Data Scientist at [SimSpace](https://simspace.com/), where I lead
projects that apply data science, mathematics and algorithms to cybersecurity. I have
worked on AI for offensive and defensive cyber operations, including safety and
capability evaluations, as well as cyber risk and cyber insurance, automated detection
and triage of security alerts, and the scoring of live-fire exercises on cyber ranges. I have a PhD in
mathematics, and I write open-source Python packages for logic and probability.

Some of my work:

::: cards

- [[]{.drawing name="calculator"} distribution-algebra](https://vaibhavkarve.github.io/distribution-algebra/)
  A Python package that adds, multiplies and combines probability distributions like numbers.
- [[]{.drawing name="and-of-ors"} normal-form](https://vaibhavkarve.github.io/normal-form/)
  A Python package for boolean satisfiability, the problem of whether a list of yes-or-no
  conditions can all hold.
- [[]{.drawing name="bowtie"} Graph satisfiability](satisfiability/index.md)
  My PhD research, which shows how much the shape of such a problem says about its answer.
- [[]{.drawing name="streets"} Manhattan traffic](manhattan_traffic.md)
  A study that breaks a year of taxi traffic down into 50 patterns.

:::

[![Rings of curved lines, which lead every four-digit number to a red dot in a blue center.](img/kaprekar_process_small.jpg){width=640 height=640}
6174 : Kaprekar's constant visualized](6174.md){.disc}

My research interests lie in data science, graph theory, logic, algorithms
and computational topology. In 2021 I received my PhD from the
[Department of Mathematics](https://math.illinois.edu) at the University of Illinois at Urbana-Champaign
under the advisement of [Anil N. Hirani](https://hirani.web.illinois.edu/). My doctoral thesis,
[*Graphical structure of unsatisfiable boolean formulae*](satisfiability/thesis.pdf),
combines the tools of graph theory and topology to analyze boolean
satisfiability -- a classic problem in logic and computer science.[^1]

I am also interested in computer-assisted formalized mathematics and interactive
theorem proving, in particular with the Lean theorem prover.

I am learning Rust, the language behind [orrery](https://github.com/vaibhavkarve/orrery),
my gravity simulator.

# Research

|      |                                                           |                                                                                                                                  |
|------|-----------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| 2021 | **Karve**, Hirani                                         | [GraphSAT -- a decision problem connecting satisfiability and graph theory](https://arxiv.org/abs/2105.11390)                    |
| 2021 | **Karve**, Yager, Abolhelm, Work, Sowers                  | [Seasonal Disorder in Urban Traffic Patterns: A Low Rank Analysis](https://link.springer.com/article/10.1007/s42421-021-00033-4) |
| 2020 | **Karve**, Hirani                                         | [The complete set of minimal simple graphs that support unsatisfiable 2-CNFs](https://doi.org/10.1016/j.dam.2019.12.017)         |
| 2017 | Wu, Shindnes, **Karve**, Yager, Work, Chakraborty, Sowers | [Congestion Barcodes: Exploring the Topology of Urban Congestion Using Persistent Homology](https://arxiv.org/abs/1707.08557)    |

# Projects {#projects}

[]{#software}

These are the packages I currently maintain.

[normal-form](https://vaibhavkarve.github.io/normal-form/) (Python)
:   Boolean formulas in conjunctive normal form: build, simplify, solve and plot them, and test other SAT code.
    [Documentation](https://vaibhavkarve.github.io/normal-form/),
    [GitHub](https://github.com/vaibhavkarve/normal-form),
    [PyPI](https://pypi.org/project/normal-form/)

[distribution-algebra](https://vaibhavkarve.github.io/distribution-algebra/) (Python)
:   A calculator for random variables, to add, multiply and combine probability distributions like numbers.
    [Documentation](https://vaibhavkarve.github.io/distribution-algebra/),
    [GitHub](https://github.com/vaibhavkarve/distribution-algebra),
    [PyPI](https://pypi.org/project/distribution-algebra/)

[graphsat](https://vaibhavkarve.github.io/graphsat/) (Python)
:   Graph satisfiability, the subject of my [PhD research](satisfiability/index.md). Built on normal-form.
    [Documentation](https://vaibhavkarve.github.io/graphsat/),
    [GitHub](https://github.com/vaibhavkarve/graphsat),
    [PyPI](https://pypi.org/project/graphsat/)

[multihypergraph](https://vaibhavkarve.github.io/multihypergraph/) (Python)
:   Graphs with multi-edges, hyper-edges and looped edges.
    [Documentation](https://vaibhavkarve.github.io/multihypergraph/),
    [GitHub](https://github.com/vaibhavkarve/multihypergraph),
    [PyPI](https://pypi.org/project/multihypergraph/)

[mutatest2](https://vaibhavkarve.github.io/mutatest2/) (Python)
:   Mutation testing, a fork of [Evan Kepner's original library](https://github.com/EvanKepner/mutatest) that supports newer versions of Python.
    [Documentation](https://vaibhavkarve.github.io/mutatest2/),
    [GitHub](https://github.com/vaibhavkarve/mutatest2),
    [PyPI](https://pypi.org/project/mutatest2/)

[orrery](https://github.com/vaibhavkarve/orrery) (Rust)
:   A gravity simulator built on the Bevy game engine, in early development.
    [GitHub](https://github.com/vaibhavkarve/orrery)

[]{#other-projects}[[Model theory in Lean](igl2020.md) (Lean)]{.no-logo}
:   First-order logic, languages, structures and models, formalized in Lean at the Illinois Geometry Lab.
    [GitHub](https://github.com/vaibhavkarve/igl2020)

[[Axiomatic geometry in Lean](leanteach_2020.md) (Lean)]{.no-logo}
:   Teaching axiomatic geometry to a computer, with four high-school students at the Illinois Geometry Lab.
    [GitHub](https://github.com/vaibhavkarve/leanteach2020)

[[Congestion barcodes](congestion_barcodes.md)]{.no-logo}
:   Topological data analysis to measure how well a road network stays connected in congestion.
    [Paper](https://arxiv.org/abs/1707.08557)

# Teaching

My ever-evolving [teaching philosophy](teaching_philosophy.md).

- Math490: Computational mathematics

- Merit program @ Math UIUC

- [Model theory in Lean @ Illinois Geometry Lab](igl2020.md)

- [LeanTeach 2020 @ Illinois Geometry Lab + UniHigh Summer program](leanteach_2020.md)

- Classical constructions @ Summer Illinois Math Camp, UIUC

- [Teaching and research positions at UIUC, 2015 to 2021](teaching.md)

# Notes

These are mostly notes I have taken as part of self-studying various
things. They are not meant to be comprehensive notes -- just a collection of
things I found interesting at different times and wished to keep a record of.

The longest and most complete ones are the [git workflow](git_workflow.md),
[Python's type theory](pytype.md), the [Python data model](python_data_model.md),
[linear programming](linear_programming.md) and the
[theory of computation](theory_of_computation.md).

## []{.drawing name="terminal"} Programming

- [Git workflow](git_workflow.md)
- [Haskell](haskell.md)
- [Lua](lua.md)
- [Python data model](python_data_model.md)
- [Python multiprocessing](python_multiprocessing.md)
- [Python sqlite3](python_sqlite.md)
- [Python's type theory](pytype.md)
- How I set up this website
  - pages are written in Markdown and converted to HTML with [Pandoc](https://pandoc.org/),
  - also set up the sitemap.

## []{.drawing name="and-gate"} Logic and computation

- [Boolean satisfiability](boolean_satisfiability.md)
- [Category theory and Haskell](category_theory_and_haskell.md)
- [Coq](coq.md)
- [Lambda calculus](lambda_calculus.md)
- [Model theory](model_theory.md)
- [Satisfiability ala Knuth](taocp_sat.md)
- [Theory of computation](theory_of_computation.md)
- [Type theory](type_theory.md)

## []{.drawing name="torus"} Geometry and topology

- [Algebraic geometry](algebraic_geometry.md)
- [Algebraic topology](algebraic_topology.md)
- [Cohomology](cohomology.md)
- [Combinatorial vector fields](combinatorial_vector_fields.md)
- [Geometry](geometry.md)
- [Homology](homology.md)
- [Persistent homology](persistent_homology.md)

## []{.drawing name="book"} Other notes

- [Esperanto](esperanto.md)
- [German verbs](de/verbs.md)
- [Linear programming](linear_programming.md)
- [Mathematical tidbits](tidbits.md)
- [Philosophy](philosophy.md)

# Everything else

- My name in Devanagari: [वैभव कर्वे]{lang=und-Deva}, and in IPA: [ʋəibʱəʋə kərʋeː]{lang=und-fonipa}
- [6174 : Kaprekar's constant visualized](6174.md)
- [My areas of interest according to the Mathematics Subject Classification](msc.md)
- [Recognizing patterns in New York traffic : 4 min video](https://mediaspace.illinois.edu/media/t/1_6n9da3ph/10797641)
  as part of UIUC Graduate College's Research Live! 2016 competition.
- [My Goodreads profile](https://goodreads.com/vaibhavkarve)

# Contact

I'm happy to hear about work, research and my packages. To reach me, send me a message on
[LinkedIn](https://www.linkedin.com/in/vaibhav-karve/).

# Footnotes {#footnotes-heading}

[^1]: this work was funded in Fall 2020 by the [David G. Bourgin Mathematics Fellowship](https://math.illinois.edu/academics/graduate-program/funding/graduate-awards-and-fellowships/david-g-bourgin-mathematics).
