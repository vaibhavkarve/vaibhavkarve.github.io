---
title: "Combinatorial vector fields"
description: "Notes on the basic definitions of combinatorial vector fields on simplicial complexes, from a paper by Robin Forman."
notes: true
---

These notes were last updated July 3, 2018. They are notes taken from my reading of the
paper *Combinatorial vector fields and dynamical systems* by Robin Forman. For now, these
notes only cover basic definitions. They are also available as a
[PDF](combinatorial_vector_fields.pdf).

# Introduction

1.  Let $M$ be a finite simplicial complex, with $K$ the set of simplices. If $\sigma$ and
    $\tau$ are simplices of $M$, then write $\sigma^{(p)}$ if $\dim \sigma = p$ and write
    $\sigma < \tau$ if $\sigma$ lies in the boundary of $\tau$.

2.  A *combinatorial vector field* on $M$ is a map

    $$V : K \to K \cup \{0\}$$

    such that

    a.  if $V(\sigma) \neq 0$, then $\dim V(\sigma) = \dim \sigma + 1$ and $\sigma < V(\sigma)$.
    b.  if $V(\sigma) = \tau \neq 0$, then $V(\tau) = 0$.
    c.  for all $\sigma \in K$, $\#V^{-1}(\sigma) \leq 1$.

    in other words:

    a.  $V$ maps simplices to higher simplices (by one dimension). Also, the smaller
        simplex is contained in the bigger simplex that $V$ maps it to, that is, $\sigma$
        is always a face of $V(\sigma)$.
    b.  A sink (according to $V$) cannot be a source. This also means $V \circ V = 0$.
    c.  Each sink can have only one source coming into it (via $V$).
    d.  Each source can have only one arrow (via $V$) coming out of it (or else $V$ will
        fail to be a function).
    e.  Simplices that don't map to higher simplices, must map to 0.

3.  Thus, for every simplex $\sigma^{(p)} \in K$, there are precisely 3 disjoint
    possibilities:

    a.  $\sigma$ is a sink/head, that is $\sigma \in \operatorname{Image}(V)$.
    b.  $\sigma$ is a source/tail, that is $V(\sigma) \neq 0$.
    c.  $\sigma$ is neither source nor sink, that is
        $\sigma \notin \operatorname{Image}(V)$ and $V(\sigma) = 0$. In this case,
        $\sigma$ is a *rest point of $V$ of index $p$*.

4.  Combinatorial Poincaré-Hopf formula:

    $$\chi(M) := \sum_{p=0}^{n} (-1)^p \{\#\text{ of } p\text{-cells}\}
    = \sum_{p=0}^{n} (-1)^p \{\#\text{ of rest points of index } p\}$$
