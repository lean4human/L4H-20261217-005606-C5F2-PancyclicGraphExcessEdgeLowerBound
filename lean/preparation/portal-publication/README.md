# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Iterated-logarithm lower bound for excess edges in pancyclic graphs (Erdős Problem 1016)

## Original statement

    For each integer $n\ge 3$, let $n+h(n)$ be the minimum number of edges of a pancyclic simple graph on $n$ vertices. Is there an absolute constant $C\ge 0$ such that the following holds for all $n\ge 3$? $$h(n)\ge \log_2 n+\log_* n-C$$

## Source or original work

    Erdős Problems, Problem 1016, the explicit lower-bound question. Paul Erdős, Some unsolved problems in graph theory and combinatorial analysis (1971), p. 101, Problem 10, the paragraphs on Bondy's problem.

## Definitions and assumptions

    An undirected simple graph on $n$ vertices is pancyclic if it contains a simple cycle of length $k$ for each integer $k$ with $3\le k\le n$. Its cycle of length $n$ is Hamiltonian and uses $n$ edges, so $h(n)$ counts the minimum number of edges in excess of such a cycle. Use Erdős's convention $L(n)=\log_* n$. It is the least nonnegative integer $j$ for which $1<\ln^{\circ j}(n)\le e$, where $\ln^{\circ j}$ is the $j$-fold iterate of the natural logarithm and $\ln^{\circ 0}$ is the identity.
