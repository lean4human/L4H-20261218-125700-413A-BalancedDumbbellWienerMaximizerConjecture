# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Balanced dumbbell conjecture for the maximum Wiener index of apex trees

## Original statement

    For every pair of integers $\ell\ge 3$ and $n\ge \ell+1$, let $G$ be a connected simple graph on $n$ vertices of exact apex index $\ell$. Suppose $W(H)\le W(G)$ for every connected simple graph $H$ on $n$ vertices of exact apex index $\ell$. The conjecture asserts that
    $$
    G\cong D_c(a,b),\qquad a=\lceil\ell/2\rceil,\quad b=\lfloor\ell/2\rfloor,\quad c=n-\ell.
    $$
    
    The second bullet of Section 4 in the 2020 paper reads “Maximum of Wiener index for bigger $\ell$. Let $G$ be an $\ell$-apex tree on $n$ vertices, where $\ell \ge 3$ and $n \ge \ell+1$, such that $G$ has maximum Wiener index. It seems that $G$ is the balanced dumbbell graph. i.e. $G \cong D_c(a,b)$, where $a=\lceil\ell/2\rceil$, $b=\lfloor\ell/2\rfloor$, and $c=n-\ell$.”

## Source or original work

    Martin Knor, Muhammad Imran, Muhammad Kamran Jamil, and Riste Škrekovski, Symmetry 12(5), article 802 (2020), DOI 10.3390/sym12050802. Section 4, Further Work, second bullet on printed page 8.

## Definitions and assumptions

    All graphs are finite, simple and undirected. The apex index of a connected graph is the minimum number of vertices whose deletion leaves an induced tree. Thus a graph of exact apex index $\ell$ admits such a deletion of size $\ell$ and no smaller one.
    
    The Wiener index $W(G)$ sums the shortest-path distance $d_G(u,v)$ over all unordered pairs $\{u,v\}$ of distinct vertices.
    
    To construct $D_c(a,b)$, take a path $v_1,\ldots,v_c$ on $c$ vertices and two cliques $K_a$ and $K_b$, with all three vertex sets pairwise disjoint. Add one edge from $v_1$ to a vertex of $K_a$ and one from $v_c$ to a vertex of $K_b$. When $c=1$ the two attachment edges meet at the sole path vertex.
