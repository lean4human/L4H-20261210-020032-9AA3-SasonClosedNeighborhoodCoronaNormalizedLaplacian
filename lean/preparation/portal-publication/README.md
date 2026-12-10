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
    Question 5.21 asks about the irregular nonisomorphic cospectral pairs in both items of Theorem 5.20. The frozen Lean proposition is a strengthening that asserts both equalities for every triple satisfying the listed input hypotheses, including triples whose output graphs are regular or isomorphic.

## Source or original work

    Igal Sason, Noam Krupnik, Suleiman Hamud, and Abraham Berman. On Spectral Graph Determination. arXiv:2412.20775v6 (10 April 2025). Journal DOI 10.3390/math13040549. §5.4, Question 5.21 and both items of Theorem 5.20, p. 35 (PDF p. 35). The closed-neighborhood corona is Definition 5.17, p. 34. The normalized Laplacian and the isolated-vertex convention are in §2.3.1(4), Eqs. (2.13)–(2.15), p. 8. The question is listed as open in §6.2, p. 41.

## Definitions and assumptions

    The graphs are finite, simple and undirected. Both $G_1$ and $G_2$ are regular and their real adjacency characteristic polynomials agree. There is no regularity or connectedness assumption on $H$. Cospectrality counts eigenvalue multiplicities. The normalized Laplacian uses a zero inverse square-root degree at isolated vertices.

## Source attribution

Authors: Igal Sason, Noam Krupnik, Suleiman Hamud, Abraham Berman

Location: §5.4, Question 5.21 and both items of Theorem 5.20, p. 35 (PDF p. 35). The closed-neighborhood corona is Definition 5.17, p. 34. The normalized Laplacian and the isolated-vertex convention are in §2.3.1(4), Eqs. (2.13)–(2.15), p. 8. The question is listed as open in §6.2, p. 41.

Sason, Krupnik, Hamud and Berman pose Question 5.21. Their Theorem 5.20 cites Sonar and Srivastava for adjacency, Laplacian and signless-Laplacian cospectrality. TrureTuring proves both normalized-Laplacian characteristic-polynomial equalities under the regularity and adjacency-cospectrality assumptions at the cited fixed revision. This stronger result applies in particular to the irregular nonisomorphic pairs named in the paper.

Previous manuscript commit: `fde6aeff012469131aa54480c39f55d13a8aeb3a`

## 中文题面

设 $G_1,G_2$ 为邻接谱相同的有限无向简单正则图，$H$ 为任意有限无向简单图。对图 $G,H$，以 $C(G,H)$ 表示闭邻域冠积：保留 $G$，在 $G$ 的每个顶点 $v$ 处附加一个互不相交的 $H$ 的副本，并将该副本中的每个顶点与 $v$ 及其在 $G$ 中的所有邻点连接。

记图 $K$ 的邻接矩阵为 $A_K$，顶点度对角矩阵为 $D_K$，归一化拉普拉斯矩阵为
$$
\mathcal L(K)=D_K^{-1/2}(D_K-A_K)D_K^{-1/2},
$$
其中孤立顶点的度的逆平方根规定为零。记矩阵 $M$ 的特征多项式为 $\chi_M$。

定理 5.20 中的两种冠积顺序是否也保持归一化拉普拉斯同谱性？具体而言，是否总有
$$
\begin{aligned}
\chi_{\mathcal L(C(G_1,H))}&=\chi_{\mathcal L(C(G_2,H))},\\
\chi_{\mathcal L(C(H,G_1))}&=\chi_{\mathcal L(C(H,G_2))}?
\end{aligned}
$$
问题 5.21 针对定理 5.20 两项中的非正则、非同构同谱图对。冻结 Lean 命题为其加强版，断言对满足上述输入假设的所有三元组，两式均成立，构造结果为正则图或同构图的情况也包括在内。

## 中文来源说明

Igal Sason、Noam Krupnik、Suleiman Hamud、Abraham Berman，《On Spectral Graph Determination》，arXiv:2412.20775v6（2025 年 4 月 10 日）。第 5.4 节问题 5.21 及定理 5.20 的两项，第 35 页（PDF 第 35 页）。闭邻域冠积见第 34 页定义 5.17。归一化拉普拉斯矩阵和孤立顶点约定见第 8 页第 2.3.1 小节第 (4) 项、式 (2.13)–(2.15)。第 41 页第 6.2 节将本题列为开放问题。
