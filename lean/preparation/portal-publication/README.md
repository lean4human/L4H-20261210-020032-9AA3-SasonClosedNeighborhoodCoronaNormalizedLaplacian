# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sason et al., Question 5.21 on normalized-Laplacian cospectrality of closed-neighborhood coronas

## Original statement

    Let $G_1,G_2$ be finite simple undirected regular graphs with the same adjacency spectrum, and let $H$ be an arbitrary finite simple undirected graph. For graphs $G,H$, write $C(G,H)$ for the closed-neighborhood corona: retain $G$, attach a disjoint copy of $H$ at each vertex $v$ of $G$, and join every vertex in that copy to $v$ and all neighbors of $v$ in $G$.
    
    For a graph $K$, write $A_K$ for its adjacency matrix, $D_K$ for its diagonal degree matrix, and
    $$
    \mathcal L(K)=D_K^{-1/2}(D_K-A_K)D_K^{-1/2},
    $$
    where the inverse square-root degree is set to zero at isolated vertices. Write $\chi_M$ for the characteristic polynomial of a matrix $M$.
    
    Does the normalized-Laplacian cospectrality also hold in both orders of the coronas in Theorem 5.20? Specifically, is it true that
    $$
    \begin{aligned}
    \chi_{\mathcal L(C(G_1,H))}&=\chi_{\mathcal L(C(G_2,H))},\\
    \chi_{\mathcal L(C(H,G_1))}&=\chi_{\mathcal L(C(H,G_2))}?
    \end{aligned}
    $$
    The equalities are stated for all choices satisfying the explicit hypotheses of Theorem 5.20, including its irregular cospectral pairs.

## Source or original work

    Igal Sason, Noam Krupnik, Suleiman Hamud, and Abraham Berman. On Spectral Graph Determination. arXiv:2412.20775v6 (10 April 2025). Journal DOI 10.3390/math13040549. §5.4, Question 5.21 and both items of Theorem 5.20, p. 35 (PDF p. 35). The closed-neighborhood corona is Definition 5.17, p. 34. The normalized Laplacian and the isolated-vertex convention are in Definition 2.20, Eqs. (2.13)–(2.15), p. 8. The question is listed as open in §6.2, p. 41.

## Definitions and assumptions

    The graphs are finite, simple and undirected. Both $G_1$ and $G_2$ are regular and their real adjacency characteristic polynomials agree. There is no regularity or connectedness assumption on $H$. Cospectrality counts eigenvalue multiplicities. The normalized Laplacian uses a zero inverse square-root degree at isolated vertices.
