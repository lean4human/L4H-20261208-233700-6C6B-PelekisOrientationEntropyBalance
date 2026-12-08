# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Christos Pelekis’s Conjecture 1.3 on degree balance in entropy-maximizing hypergraphs

## Original statement

    For all positive integers $m,n,r$ with $m\ge n>r\ge2$, let $\mathcal D_{n,m,r}$ be the class of $r$-uniform multihypergraphs on $n$ vertices with $m$ edges. Each edge is independently oriented toward a uniformly random vertex of that edge. For $H\in\mathcal D_{n,m,r}$, let $X_H$ count the vertices of positive in-degree after this random orientation, and let $\operatorname{Ent}(X_H)$ denote its Shannon entropy in bits.
    
    Pelekis conjectures that every $H=(V,\mathcal E)\in\mathcal D_{n,m,r}$ satisfying
    
    $$\operatorname{Ent}(X_H)\ge\operatorname{Ent}(X_G),\quad\forall G\in\mathcal D_{n,m,r}$$
    
    also satisfies
    
    $$|\deg_H(v_1)-\deg_H(v_2)|\le1,\quad\forall v_1,v_2\in V.$$
    
    Is this conjecture true?

## Source or original work

    Christos Pelekis, On the Shannon entropy of the number of vertices with zero in-degree in randomly oriented hypergraphs, arXiv:1808.04166v1 (2018), §1, Conjecture 1.3, p. 4. Journal version: Le Matematiche 74(1) (2019), pp. 119–130, Conjecture 1.3, p. 122, DOI 10.4418/2019.74.1.8.

## Definitions and assumptions

    Edges are subsets of the vertex set of cardinality $r$, and repeated edges and isolated vertices are permitted. The degree $\deg_H(v)$ counts all edges containing $v$, with multiplicity. A legal orientation picks one vertex from each indexed edge, so all $r^m$ orientations have equal probability. With $p_k=\Pr(X_H=k)$, the entropy is $-\sum_{k=0}^{n}p_k\log_2 p_k$, with $0\log_2 0=0$. The count of vertices with zero in-degree is $n-X_H$ and has the same entropy.
