---
title: "Graph Satisfiability"
description: "PhD research on graph satisfiability, a graph decision problem related to boolean satisfiability."
toc-depth: 1
---

This is the subject of my PhD research --- a novel graph decision problem.

Dissertation summary (2020)
:   [pdf](../dissertation_summary.pdf)

2sat result publication
:   [The complete set of minimal simple graphs that support unsatisfiable 2-CNFs](https://doi.org/10.1016/j.dam.2019.12.017)

2sat result arXiv version (somewhat outdated)
:   [The complete set of minimal simple graphs that support unsatisfiable 2-CNFs](https://arxiv.org/abs/1812.10849)

Slides from talk given at Theory of Computation reading group (UIUC Math)
:   [GraphSAT and other decision problems](graphsat_and_other_decision_problems.pdf)

Slides for thesis defense
:   [pdf](slides.pdf)

PhD thesis
:   [pdf](thesis.pdf)

# In short

**The problem.** Can a list of yes-or-no conditions all hold at once? This question,
called *boolean satisfiability* or SAT, was the first problem proved to be NP-complete.
Computers solve versions of it to check software and to plan schedules.

**The idea.** Draw each yes-or-no variable as a point, and join the points that appear
in the same condition. The drawing forgets the details of the conditions and keeps only
how they are connected. We asked how much that shape alone can tell us. A graph is
called satisfiable if *every* set of conditions with that shape can be satisfied.

**The result.** When each condition involves two variables, the answer is complete. A
graph fails exactly when one of four small graphs is hidden inside it, and a computer
can check for them quickly. With three variables per condition, my thesis gives rules
that simplify a graph without changing the answer, and a list of failing graphs found
by computer search. The thesis leaves the full list open.

```{=html}
<figure>
<svg viewBox="0 0 640 170" role="img" aria-labelledby="graphs-title" class="diagram">
<title id="graphs-title">Drawings of the four graphs: the complete graph on four vertices, the butterfly, the bowtie, and the complete tripartite graph with parts of size 1, 1 and 3</title>
<line x1="80" y1="20" x2="34" y2="100" class="edge" />
<line x1="80" y1="20" x2="126" y2="100" class="edge" />
<line x1="80" y1="20" x2="80" y2="74" class="edge" />
<line x1="34" y1="100" x2="126" y2="100" class="edge" />
<line x1="34" y1="100" x2="80" y2="74" class="edge" />
<line x1="126" y1="100" x2="80" y2="74" class="edge" />
<circle cx="80" cy="20" r="6" class="cell" />
<circle cx="34" cy="100" r="6" class="cell" />
<circle cx="126" cy="100" r="6" class="cell" />
<circle cx="80" cy="74" r="6" class="cell" />
<text x="80" y="146" text-anchor="middle" class="label">K<tspan dy="4" font-size="75%">4</tspan></text>
<line x1="240" y1="66" x2="194" y2="32" class="edge" />
<line x1="240" y1="66" x2="194" y2="100" class="edge" />
<line x1="240" y1="66" x2="286" y2="32" class="edge" />
<line x1="240" y1="66" x2="286" y2="100" class="edge" />
<line x1="194" y1="32" x2="194" y2="100" class="edge" />
<line x1="286" y1="32" x2="286" y2="100" class="edge" />
<circle cx="240" cy="66" r="6" class="cell" />
<circle cx="194" cy="32" r="6" class="cell" />
<circle cx="194" cy="100" r="6" class="cell" />
<circle cx="286" cy="32" r="6" class="cell" />
<circle cx="286" cy="100" r="6" class="cell" />
<text x="240" y="146" text-anchor="middle" class="label">Butterfly</text>
<line x1="340" y1="34" x2="340" y2="98" class="edge" />
<line x1="340" y1="34" x2="378" y2="66" class="edge" />
<line x1="340" y1="98" x2="378" y2="66" class="edge" />
<line x1="378" y1="66" x2="422" y2="66" class="edge" />
<line x1="422" y1="66" x2="460" y2="34" class="edge" />
<line x1="422" y1="66" x2="460" y2="98" class="edge" />
<line x1="460" y1="34" x2="460" y2="98" class="edge" />
<circle cx="340" cy="34" r="6" class="cell" />
<circle cx="340" cy="98" r="6" class="cell" />
<circle cx="378" cy="66" r="6" class="cell" />
<circle cx="422" cy="66" r="6" class="cell" />
<circle cx="460" cy="34" r="6" class="cell" />
<circle cx="460" cy="98" r="6" class="cell" />
<text x="400" y="146" text-anchor="middle" class="label">Bowtie</text>
<line x1="508" y1="102" x2="612" y2="102" class="edge" />
<line x1="508" y1="102" x2="560" y2="20" class="edge" />
<line x1="508" y1="102" x2="560" y2="48" class="edge" />
<line x1="508" y1="102" x2="560" y2="76" class="edge" />
<line x1="612" y1="102" x2="560" y2="20" class="edge" />
<line x1="612" y1="102" x2="560" y2="48" class="edge" />
<line x1="612" y1="102" x2="560" y2="76" class="edge" />
<circle cx="508" cy="102" r="6" class="cell" />
<circle cx="612" cy="102" r="6" class="cell" />
<circle cx="560" cy="20" r="6" class="cell" />
<circle cx="560" cy="48" r="6" class="cell" />
<circle cx="560" cy="76" r="6" class="cell" />
<text x="560" y="146" text-anchor="middle" class="label">K<tspan dy="4" font-size="75%">1,1,3</tspan></text>
</svg>
<figcaption>The four graphs. A simple graph is unsatisfiable exactly when it contains one of them as a topological minor.</figcaption>
</figure>
```

**The software.** I wrote [`graphsat`](https://vaibhavkarve.github.io/graphsat/), an
open-source Python package, to run the search and to check the steps. I have since moved
its code for boolean formulas into a separate package,
[`normal-form`](https://vaibhavkarve.github.io/normal-form/), which has grown well beyond
what the research needed. `graphsat` now builds on it.

# Definitions

## SAT

Pick a countable set and call it our set of *variables*. A boolean *literal* is
a variable or its negation such that we can assign boolean values to it each
variable.

A boolean formula is said to be in *Conjunctive Normal Form* (CNF) if it is the
conjunction of disjunctions of boolean literals. A CNF is *satisfiable* if
there exists a truth assignment that satisfies it. Otherwise it is
*unsatisfiable*.

## $\pi: CNFs \rightarrow Graphs$

For every CNF we define a multi-hypergraph by erasing all negations and then
treating clauses as hyperedges and conjunctions as the graph-join operation. We
denote this projection map by $\pi$.

Example: $$(a\vee \neg b) \wedge (b \vee \neg c) \wedge (\neg a \vee \neg
c)\wedge d \longmapsto (ab),(bc),(ac),(d)$$

Here, $(d)$ should be interpreted as a loop at the vertex $d$.

Table summarizing the effect of $\pi$:

| Concepts in the CNF world | Concepts in the Graph world |
|---------------------------|-----------------------------|
| Variables                 | Vertices                    |
| Literals                  | Vertices                    |
| Clauses                   | (hyper)Edges                |
| 1-SAT clause              | Loop                        |
| 2-SAT clause              | Simple edge                 |
| 3-SAT clause              | Hyperedge                   |
| CNF                       | Multi-hypergraph            |

## GraphSAT

A multi-hypergraph $G$ is *satisfiable* if the set $\pi^{-1}(G)$
is nonempty and every element of $\pi^{-1}(G)$ is
satisfiable. Otherwise it is *unsatisfiable*.

We let *GraphSAT* itself denote both the decision problem as well as the set of
all satisfiable multi-hypergraphs.

# Forbidden Graph Characterization

Our big result (published in the 2sat paper linked above) is the forbidden graph
characterization of GraphSAT. We showed that 2GraphSAT (which is the set of all
satisfiable simple graphs) can be equivalently defined as the set of all simple
graphs that avoid the following 4 graphs as a **topological minor**.

- $K_4$ i.e. the complete graph on four vertices
- Butterfly i.e. the graph $ab,ac,ad,ae,bc,de$
- Bowtie i.e. the graph $ab,ac,bc,cd,de,df,ef$
- $K_{1,1,3}$ i.e. the graph $ab,ac,ad,ae,bc,bd,be$

We are attempting similar forbidden graph characterizations for
multi-hypergraphs as well as infinite graphs.

# In Python

The code for this research lives in two open-source Python packages that I maintain. It
began as one package, `graphsat`. I later moved the parts about CNFs and boolean
satisfiability into their own library, `normal-form`, and `graphsat` now depends on it.

|                            | [`normal-form`](https://github.com/vaibhavkarve/normal-form) | [`graphsat`](https://vaibhavkarve.github.io/graphsat/) |
|----------------------------|-------------------------------------------|---------------------------------------------------|
| Works with                 | Variables, literals, clauses and CNFs     | Graphs, hypergraphs and multi-hypergraphs         |
| Simplifies                 | CNFs                                      | Graphs, by local rewriting and reduction rules    |
| Checks satisfiability of   | A CNF                                     | A graph, through all the CNFs on it               |

Both packages need Python 3.11 or newer (3.11.5 for `graphsat`) and are available under the
GNU GPL, version 3 or later. We wrote them with the goal of reproducible computational
research, so that all the computations are repeatable and the code is reusable. We
wrote `graphsat` in the literate programming style for the same reason, despite the
verbosity of this style.

## normal-form

[![normal-form: Conjunctive normal form and SAT in Python](../img/banners/normal-form-light.svg){.banner .light-only}![normal-form: Conjunctive normal form and SAT in Python](../img/banners/normal-form-dark.svg){.banner .dark-only}](https://vaibhavkarve.github.io/normal-form/)

`normal-form` does more than the CNF code that it replaced in `graphsat`. If you only need
boolean formulas, you only need this package.

- It builds, combines and simplifies CNFs, and finds a smallest CNF equivalent to a
  given one.

- It checks satisfiability by brute force or with [PySAT](https://pysathq.github.io/),
  [MiniSAT](http://minisat.se/) or [z3](https://github.com/Z3Prover/z3). When a CNF is
  unsatisfiable, it can say which clauses conflict.

- It helps test other SAT code, with random formulas whose answer is known in advance and
  exact checks of the results.

- It can print the steps of a calculation and draw a CNF as a plot.

Install it with `pip install normal-form`, and see the
[documentation](https://vaibhavkarve.github.io/normal-form/) for a user guide and solved
examples. The [background page](https://vaibhavkarve.github.io/normal-form/background/)
tells how it grew out of this research.

## graphsat

`graphsat` holds the parts that are about graphs --

- It includes graphs with self-loops, edge-multiplicities, hyperedges, and
  multi-hyperedges, with an API for reading, parsing and defining new instances.

- It translates between CNFs and multi-hypergraphs, and checks the satisfiability of a
  graph by brute force, with PySAT or with MiniSAT.

- It implements vertex maps, vertex degree, homomorphisms, subgraphs, and
  isomorphisms. This allows us to encode local rewriting rules as well as
  parallelized grid-based searching for forbidden structures.

- It has a tree-based recursive reduction algorithm that
  uses known local-rewrite rules as well as algorithms for checking
  satisfiability invariance of proposed reduction rules.

Install it with `pip install graphsat`, and see the
[documentation](https://vaibhavkarve.github.io/graphsat/) for a user guide and the theory
behind it.

These are its modules:

|                     |                                                                                      |
|---------------------|--------------------------------------------------------------------------------------|
| `graph.py`          | Constructors and functions for simple graphs.                                        |
| `mhgraph.py`        | Constructors and functions for Loopless-Multi-Hyper-Graphs.                          |
| `morphism.py`       | Constructors and functions for Graph and MHGraph morphisms.                          |
| `translation.py`    | Functions for translating between Cnfs and MHGraphs, and for sat-checking MHGraphs.  |
| `sxpr.py`           | Functions for working with s-expressions.                                            |
| `operations.py`     | Functions for working with graph-satisfiability and various graph parts.             |
| `graph_collapse.py` | Functions for collapsing a set of Cnfs into compact graphs representation.           |
| `graph_rewrite.py`  | An implementation of the Local graph rewriting algorithm.                            |

### Principles

`graphsat` has been written in the functional-programming style with the
following principles in mind --

- Avoid classes as much as possible. Prefer defining functions instead.

- Write small functions and then compose/map/filter them to create more
  complex functions (using the [functools](https://docs.python.org/3/library/functools.html) library).

- Use lazy evaluation strategy whenever possible (using the [itertools](https://docs.python.org/3/library/itertools.html)
  library).

- Add type hints wherever possible (checked using the [ty](https://docs.astral.sh/ty/) static
  type-checker).

- Add unit-tests for each function (checked using the [pytest](https://docs.pytest.org/en/latest/) framework).

# In Lean

I have formalized the definition of graph satisfiability in Lean. I
am working on project called `leansat` formalizing some of my 2-sat
results in Lean. This work was written for Lean 3, which has since been replaced
by Lean 4.

![The definition of a satisfiable graph in Lean.](../img/graphsat_in_lean.png)
