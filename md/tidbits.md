---
title: "Mathematical tidbits"
description: "A list of mathematical facts and definitions that did not fit elsewhere."
toc-depth: 1
notes: true
---

This is just a list of facts/definitions that didn't fit elsewhere.

# Homotopy

## Massey triple product

If \[α\]⬝\[β\] = 0 ⇒ α⬝β = dσ.
If \[β\]⬝\[γ\] = 0 ⇒ β⬝γ = dτ.
Then define the triple product with
⟨α, β, γ⟩ = \[σ⬝γ - α⬝τ\]

Keywords
:   Operads, A\_∞, E\_∞. "More associative than (associative)
    rings. More commutative than commutative rings."

# Graph theory

Plabic graphs := planar bicolorable graphs.

## Hadwiger's conjecture (1942)

The conjecture states that ∀ t≥1, every graph with no $K_t$ minor is
(t-1)-coloring.

The conjecture is known to be true for 1 ≤ t ≤ 6. It implies the
four-color theorem.

[Linear Hadwiger's conjecture]{.underline}: ∃ C ≥ 1, ∀ t ≥ 1, every graph with no
$K_t$ minor is Ct-colorable.

## Minors and Models

These are inverse ideas.

We say that a graph G has an H **minor** if a graph isomorphic to H can
be obtained from a subgraph of G by contracting edges.

Let H be a graph with $V(H) = {v_1, \ldots, v_t}$. A **model of H** in
graph G is a collection of vertex-disjoint connected subgraphs $H_1,
\ldots H_t$ such that ∀ i≠j∈\[t\] with $v_iv_j\in E(H)$, $H_i$ is
adjacent to $H_j$ i.e. ∃ an edge with one end in $H_i$ and another end
in $H_j$.

G has an H minor iff there exists a model of H in G.

## Graph isomorphism

The graph isomorphism problem is known to be in NP but is one of
the few problems for which we don't know if it is also in P or in
NP-complete.

## Prague dimension of graphs

Is NP-hard to determine

Let G^c^ denote the complement of a graph G. Then the [Prague
dimension]{.underline} is denoted $dim_p(G^c)$ and is the minimum $k$ such
that ∃ a clique edge-coloring $C$ of $G$ which can be $k$-colored,
i.e. all cliques in each color class are vertex-disjoint.

Note also that --
$$dim_p(G^c) = \min_{C\text{ of }G}\chi^1(G) = cc^1(G),$$
where $cc^1$ is the clique chromatic index of $G$.

Note how it is easier to define the Prague dimension for the
[complement graph](#complement-graph) than for the graph directly.

## Complement graph

Let $G_{n,p}$ denote the binomial random graph i.e. pick from
$\binom{n}{2}$ edges randomly with probability $p$.

The complement graph of $G_{n,p}$ is $G_{n,1-p}$.

# Quantum computing

## PAC learning model

- concept ≡ feature; c : X → {0, 1}
- concept class ≡ collection of features
- labeled examples (x, c(x))
- x \~ D, distribution on X
- given t samples (xᵢ, c(xᵢ)), i ∈ \[t\], compute with probability ≥
  1-δ, hypothesis c' such that Pr~x\~D~(c'(x) = c(x)) ≥ 1-ε.
- Interesting question to ask is what should be the size of t in terms
  of ε and δ?

[Note:]{.underline} a quantum version of sampling this distribution will look
like (assuming X is discrete):
$$|ψ\rangle = \sum_x \alpha_x |x, c(x)\rangle,$$
where $\alpha_x = \sqrt{D(x)}$.

# Stern sequence

Bruce Reznick has some [notes on these](https://reznick.web.illinois.edu/595-ch1.pdf).

``` lean
def s : ℕ → ℕ
| 0 := 0
| 1 := 1
| 2n := s(n)
| 2n+1 := s(n) + s(n+1)
```

# Hypertrees

wiki
:   <https://en.wikipedia.org/wiki/Hypertree>

A [hypertree]{.underline} is a hypergraph whose [host graph]{.underline} is a tree. Equivalently, h is a
hypertree if ∃ a tree t such that ∀ e ∈ h there is a corresponding subtree of t
having the same vertex set as e.

A connected graph g is a [host graph]{.underline} of a connected hypergraph h if every
hyperedge of h induces a connected subgraph in g.

As far as I can see, it is not very easy to check if a hypergraph is a
hypertree. However, there seem to be some equivalent
graph-property-testing definitions for answering this question that
are faster to check.

# Circle packings

## Circle packing -- a mathematical tale by Kenneth Stephenson

Type
:   article

Reference
:   <https://web.math.utk.edu/~kens/Notices_article.pdf>

Key idea
:   Triangulation → Circle packing → Conformal mapping →
    metric → geometry

Source
:   This was communicated to Hirani by Nathan.

### Triangulations → Circle packing

Original idea
:   from Thurston's "Note"

The packing is a configuration of circles that are tangent to one
another.

Moreover, this packing is unique up to Möbius transformations and
inversions of the sphere.

### Circle packing (combinatorial data) → Conformal mapping (geometric data)

Original idea
:   "A finite Riemann mapping theorem", a talk by
    Thurston

### Setup

Notation

:

    $\mathbb{P}$
    :   the sphere

    ℂ
    :   the euclidean plane

    $\mathbb{D}$
    :   the unit disc

[Complex:]{.underline} the tangency patterns for circle packings are encoded as
abstract simplicial 2-complexes K. Assume K triangulates an
oriented topological surface. (In Graphsat, these complexes are
Hypergraphs).

[(Circle) Packing:]{.underline} a packing P for K is a configuration of
circles such that,

- ∀ (v : Vertex) ∈ K, ∃ (c~v~ : Circle) such that
- ∀ (⟨v, u⟩ : Edge) ∈ K, c~v~ and c~u~ are externally tangent.
- ∀ (⟨v, u, w⟩: Positively-Oriented-Face) ∈ K, ⟨c~v~, c~u~, c~w~⟩ are
  positively-oriented-triple-of-tangent-circles.

[Label:]{.underline} A label R of K is a map of Vertex → ℝ given by v ↦
radius(c~v~).

The drawing can be constructed once we know K and R. The position of
the vertices is not important, only the adjacencies in K matter. R
needs to be computed.

### Computing the labels

1.  [Flower:]{.underline} a circle surrounding by its tangent circles. The "petals"
    form an oriented chain of tangent circles. The chain is closed iff
    the original circle is centered at an internal vertex of K.
2.  [Angle sum:]{.underline} θ~R~(v) is the sum of all angles incident at the vertex
    from the petals surrounding it. In other words, the sum is over all
    faces that are incident at v.
3.  [Packing condition:]{.underline} for an interior vertex, the sum must add up to
    some positive multiple of 2π.

If K is simply connected, then the packing condition suffices to
guarantee a packing. If not simply connected, then "global
obstructions" become important.

1.  [Univalent packing]{.underline}: ?? This part is unclear. Something to do local
    vs. global. ??

### Note

I did not understand the rest of the article. 🤷

## Circle Packing theorem

wiki
:   <https://en.wikipedia.org/wiki/Circle_packing_theorem>

related to
:   circle packing

also called
:   Koebe-Andreev-Thurston theorem

The interiors of a circle packing must be disjoint.
Example image:
<https://en.wikipedia.org/wiki/File:Circle_packing_theorem_K5_minus_edge_example.svg>

[Circle packing theorem:]{.underline} For every connected simple planar graph G there is a
circle packing in the plane whose intersection graph is (isomorphic to) G.

[Koebe-Andreev-Thurston theorem:]{.underline} If G is a finite maximal planar graph, then
the circle packing whose tangency graph is isomorphic to G is unique, up to
Möbius transformations and reflections in lines.

A [conformal map]{.underline} between two open sets in the plane or in a higher-dimensional
space is a continuous function from one set to the other that preserves the
angles between any two curves. The [Riemann mapping theorem]{.underline}, formulated by
Bernhard Riemann in 1851, states that, for any two open topological disks in the
plane, there is a conformal map from one disk to the other.

Thurston used circle packings to find a conformal mapping from an arbitrary open
disk A to the interior of a circle. The mapping from one topological disk A to
another disk B could then be found by composing the map from A to a circle with
the inverse of the map from B to a circle.

## Enumeration of triangulations of the disc by William G. Brown

ref
:   Enumeration of triangulations of the disk by William G. Brown (paper)

A triangulation of type \[n, m\] of a disc is a polyhedron Ω having (m+3) exterior
vertices and n interior vertices. Exterior edges are edges that have both
vertices exterior.

I checked \[n, 0\] triangulations.
They are always satisfiable for n ≤ 4.

# Presburger arithmetic

Peano's axioms are not decidable.

Presburger Arithmetic (PA) are less powerful than Peano's.
PA is consistent
PA is complete
PA is decidable
PA has quantifier elimination

PA := ⟨ℤ, +, ≤⟩ is a first order theory for natural numbers.

# Complexity

General classification of problems in complexity theory --

Representation
:   efficient, compact encoding

Decomposition
:   split objects into smallest number of simple objects

Dimension
:   embed objects into smallest number of one-dimensional objects

# Partition function and related functions

The partition function counts the number of partitions of an integer n

$$
\begin{aligned}
  5 &= 5 \\
    &= 4+1 \\
    &= 3+2 \\
    &= 3+1+1 \\
    &= 2+2+1 \\
    &= 2+1+1+1 \\
    &= 1+1+1+1+1
\end{aligned}
$$

∴ p(5) = 7.

## Asymptotic formula for p(n)

This is due to Hardy-Ramanujan asymptotic.
$$p(n) \sim \frac{1}{4n\sqrt{3}}e^{\pi\sqrt{2n/3}}$$

## Congruences due to Ramanujan

1.  p(5k+4) ≡ 0 mod 5
2.  p(7k+5) ≡ 0 mod 7
3.  p(11k+6) ≡ 0 mod 11

## Recurrence relation for p(n)

$$p(n) = \frac{1}{n}\sum_{k=0}^{n-1}\sigma(n-k)p(k),$$
where $\sigma$ is the sum of divisors.

## Rademacher's formula

$$p(n) =
  2\pi(24n-1)^{-3/4}\sum_{c=1}^\infty\frac{A_c(n)}{c}I_{3/2}\left(\frac{\lambda(n)}{c}\right),$$

where $\lambda(n) = \frac{\pi}{6}\sqrt{24n-1}$, $A_c(n)$ is the
generalized Kloosterman sum and $I_{3/2}$ is the $3/2$-I-Bessel function.

## k-colored partition function

$p_k(n) := k$-colored partition function.

### Example

$$
\begin{aligned}
      2 &= 2_r \\
    &= 2_b \\
    &= 1_r + 1_r \\
    &= 1_b + 1_b \\
    &= 1_r + 1_b
\end{aligned}
$$

∴ $p_2(2) = 5$

## Smallest parts function

$spt(n)$ counts the number of smallest parts among the partitions of n.

$$
\begin{aligned}
   5 &= \textbf{5} \\
     &= 4+\textbf{1} \\
     &= 3+\textbf{2} \\
     &= 3+\textbf{1}+\textbf{1} \\
     &= 2+2+\textbf{1} \\
     &= 2+\textbf{1}+\textbf{1}+\textbf{1} \\
     &= \textbf{1}+\textbf{1}+\textbf{1}+\textbf{1}+\textbf{1}
\end{aligned}
$$

∴ $spt(5) = 14$.

### Asymptotics

It is surprising that the small parts function has "nice"
asymptotics/recurrence etc.

$$spt(n) \sim \frac{\sqrt{6}}{\pi}\sqrt{n}p(n)$$
