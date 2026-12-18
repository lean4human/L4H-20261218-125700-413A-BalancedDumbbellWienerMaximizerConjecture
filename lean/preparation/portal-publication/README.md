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

## Source attribution

Authors: Martin Knor, Muhammad Imran, Muhammad Kamran Jamil, Riste Škrekovski

Location: Symmetry, 2020, Section 4, Further Work, printed page 8, second bullet on the maximum Wiener index. Graph conventions and exact vertex deletion definition in Section 1, pages 1–2. Dumbbell construction in Section 3.1, pages 6–7.

The four paper authors posed the conjecture in 2020. Knor, Škrekovski, and Tepeh restated it as Conjecture 67 in 2023. Trureturing contributors gave a complete formal disproof at the pinned revision f756fd7a6fd9869b09ad875b9114a42b6a8d663d. Two cliques of order five sharing one vertex give a connected graph on nine vertices of exact apex index six and Wiener index 52. The proof bounds every competitor by 52. The witness has twenty edges and the proposed dumbbell has ten, which rules out isomorphism.

Previous manuscript commit: `a7ddb35f3bd0e8c90f41f40ab8f821f291c7a2fd`

## 中文题名

顶树的最大维纳指数与平衡哑铃图猜想

## 中文题面

对任意整数 $\ell\ge 3$ 和 $n\ge \ell+1$，设 $G$ 是有 $n$ 个顶点、顶点删除数恰为 $\ell$ 的连通简单图。假设对每个有 $n$ 个顶点、顶点删除数恰为 $\ell$ 的连通简单图 $H$，都有 $W(H)\le W(G)$。猜想断言
$$
G\cong D_c(a,b),\qquad a=\lceil\ell/2\rceil,\quad b=\lfloor\ell/2\rfloor,\quad c=n-\ell.
$$

2020 年论文第 4 节第二条的原文译为“较大 $\ell$ 的最大维纳指数。设 $G$ 是有 $n$ 个顶点的 $\ell$-顶树，其中 $\ell\ge 3$ 且 $n\ge \ell+1$，并且 $G$ 的维纳指数最大。看来 $G$ 是平衡哑铃图，即 $G\cong D_c(a,b)$，其中 $a=\lceil\ell/2\rceil$、$b=\lfloor\ell/2\rfloor$，且 $c=n-\ell$。”

## 中文假设

所有图都是有限、简单、无向图。连通图的顶点删除数是使剩余顶点诱导出一棵树所需删除的最少顶点数。顶点删除数恰为 $\ell$ 的图称为 $\ell$-顶树，即删去某个大小为 $\ell$ 的顶点集可以得到诱导树，且删去更少的顶点无法得到诱导树。

维纳指数 $W(G)$ 是所有由不同顶点组成的无序对 $\{u,v\}$ 的最短路距离 $d_G(u,v)$ 之和。

构造 $D_c(a,b)$ 时，取一条由 $c$ 个顶点组成的路径 $v_1,\ldots,v_c$，以及两个完全图 $K_a$ 和 $K_b$，三者的顶点集两两不交。从 $v_1$ 向 $K_a$ 的一个顶点连一条边，再从 $v_c$ 向 $K_b$ 的一个顶点连一条边。当 $c=1$ 时，两条连接边共用路径中唯一的顶点。

## 中文来源说明

Martin Knor、Muhammad Imran、Muhammad Kamran Jamil 和 Riste Škrekovski，Symmetry，2020 年第 12 卷第 5 期，第 802 号文章，DOI 10.3390/sym12050802。原题见第 4 节“进一步工作”第 8 页第二条。
