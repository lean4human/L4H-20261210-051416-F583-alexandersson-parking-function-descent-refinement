# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Descent refinement of the parking-function peak–tie recurrence (Alexandersson, Problem 10.3)

## Original statement

    Let $\mathrm{PF}_{n,m}$ be the words $w=w_1\cdots w_n$ on $\{1,\ldots,m\}$ whose nondecreasing rearrangement $b_1\le\cdots\le b_n$ satisfies $b_i\le i$ for $1\le i\le n$. Write $\operatorname{pk}(w)$ for the number of interior indices with $w_{i-1}<w_i>w_{i+1}$, $\operatorname{tie}(w)$ for the number of adjacent equalities, and $\operatorname{des}(w)$ for the number of strict adjacent descents. Set
    $$
    G_{n,m}(t,u,v)=\sum_{w\in\mathrm{PF}_{n,m}}t^{\operatorname{pk}(w)}u^{\operatorname{tie}(w)}v^{\operatorname{des}(w)}.
    $$
    
    Prove the following descent refinement of Theorem 1.2. In the formal series for inserting copies of a new maximum, set $T=\sum_{j\ge0}u^jz^{j+1}=z/(1-uz)$ and $S=tz+uzT$. Use the six local factors
    $$
    \begin{aligned}
    L&=1+vT,& R&=1+T,\\
    A&=1+vS,& D&=v+vS,& C&=u+vS,\\
    B&=tv+v(1+v)S+v^2S^2.
    \end{aligned}
    $$
    Here $L,R$ are for the left and right boundary gaps, $A,D,C$ are for unpaired ascents, descents and ties, and $B$ is for the two gaps at an old peak. Each old strict peak consumes one ascent and one descent. For retained length $\ell\ge1$, define $J_{\ell,r}$ on a monomial by
    $$
    J_{\ell,r}(t^pu^kv^d)
    =[z^r]\,LR\,A^{\ell-1-d-k-p}D^{d-p}C^kB^p,
    $$
    and extend it additively with natural coefficients. Use truncated subtraction on arbitrary monomials. On a retained word the exponents count local types. Show that $G_{n,1}=u^{n-1}$ and, for $2\le m\le n$,
    $$
    G_{n,m}=G_{n,m-1}+\sum_{r=1}^{n-m+1}J_{n-r,r}(G_{n-r,m-1}).
    $$
    
    Show that $G_{n,m}(t,u,1)$ equals the peak–tie enumerator $H_{n,m}(t,u)=\sum_{w\in\mathrm{PF}_{n,m}}t^{\operatorname{pk}(w)}u^{\operatorname{tie}(w)}$ and that $H$ satisfies Theorem 1.2. Its initial value is $H_{n,1}=u^{n-1}$, and its recurrence has the same bounds with $H$ in place of $G$ and the operator of equation (11) in place of $J$. With the factors $E=1+T$, $A_0=1+S$, $C_0=u+S$, and $B_0=A_0^2+t-1$ from equation (10), that operator sends $F=H_{\ell,m-1}$ to
    $$
    [z^r]\,E^2 A_0^{\ell-1}F\!\left(B_0/A_0^2,C_0/A_0\right).
    $$
    The divisions use formal power series units. The specialized identities hold under evaluation in any commutative ring.

## Source or original work

    Per Alexandersson, Real-Rootedness and Interlacing for Parking Functions and Chow Polynomials, arXiv:2609.05131v2 (23 September 2026), DOI 10.48550/arXiv.2609.05131. §10, Problem 10.3, p. 17. Theorem 1.2 and equations (2)–(3) are on p. 2. The statistics are defined in §2, p. 3, and the insertion operator and its factors are in §5, equations (10)–(11), p. 7.

## Definitions and assumptions

    The integers $n,m$ satisfy $1\le m\le n$. The recurrence step has $2\le m\le n$ and $1\le r\le n-m+1$, so the retained length $\ell=n-r$ is positive. The variables $t,u,v$ mark peaks, ties and descents, and $z$ marks inserted copies of $m$.

## Source attribution

Authors: Per Alexandersson

Location: §10, Problem 10.3, p. 17. Theorem 1.2 and equations (2)–(3) are on p. 2. The statistics are defined in §2, p. 3, and the insertion operator and its factors are in §5, equations (10)–(11), p. 7.

Per Alexandersson posed Problem 10.3 and proved the bivariate recurrence in Theorem 1.2.

Previous manuscript commit: `902de524dadf44f1384e1faa22b4aa48ea827598`

## 中文题面

设 $\mathrm{PF}_{n,m}$ 由字母取自 $\{1,\ldots,m\}$ 的长度为 $n$ 的词 $w=w_1\cdots w_n$ 组成，其非降重排 $b_1\le\cdots\le b_n$ 满足对每个 $1\le i\le n$ 都有 $b_i\le i$。记 $\operatorname{pk}(w)$ 为满足 $w_{i-1}<w_i>w_{i+1}$ 的内部位置数，$\operatorname{tie}(w)$ 为相邻字母相等的次数，$\operatorname{des}(w)$ 为相邻严格下降的次数。定义
$$
G_{n,m}(t,u,v)=\sum_{w\in\mathrm{PF}_{n,m}}t^{\operatorname{pk}(w)}u^{\operatorname{tie}(w)}v^{\operatorname{des}(w)}.
$$

证明定理 1.2 有以下下降数细化。在记录插入新最大字母次数的形式幂级数中，令 $T=\sum_{j\ge0}u^jz^{j+1}=z/(1-uz)$ 且 $S=tz+uzT$。使用六种局部因子
$$
\begin{aligned}
L&=1+vT,& R&=1+T,\\
A&=1+vS,& D&=v+vS,& C&=u+vS,\\
B&=tv+v(1+v)S+v^2S^2.
\end{aligned}
$$
$L,R$ 对应左右端的间隙，$A,D,C$ 对应未配对的上升、下降及相邻相等处，$B$ 对应原词严格峰两侧的一对间隙。每个原有严格峰占用一个上升和一个下降。保留词长度为 $\ell\ge1$ 时，在单项式上定义
$$
J_{\ell,r}(t^pu^kv^d)
=[z^r]\,LR\,A^{\ell-1-d-k-p}D^{d-p}C^kB^p,
$$
并按自然数系数作加法延拓。对任意单项式采用自然数截断减法。在保留词对应的单项式上，这些指数就是各局部类型的计数。证明 $G_{n,1}=u^{n-1}$，并且当 $2\le m\le n$ 时，
$$
G_{n,m}=G_{n,m-1}+\sum_{r=1}^{n-m+1}J_{n-r,r}(G_{n-r,m-1}).
$$

证明 $G_{n,m}(t,u,1)$ 等于原文的峰与相邻相等计数多项式 $H_{n,m}(t,u)=\sum_{w\in\mathrm{PF}_{n,m}}t^{\operatorname{pk}(w)}u^{\operatorname{tie}(w)}$，且 $H$ 满足定理 1.2。初值为 $H_{n,1}=u^{n-1}$。递推的求和范围相同，其中 $G$ 换成 $H$，$J$ 换成式 (11) 的算子。用式 (10) 的因子 $E=1+T$、$A_0=1+S$、$C_0=u+S$、$B_0=A_0^2+t-1$，该算子将 $F=H_{\ell,m-1}$ 映为
$$
[z^r]\,E^2 A_0^{\ell-1}F\!\left(B_0/A_0^2,C_0/A_0\right).
$$
各除式均使用形式幂级数中的单位求逆。二变量等式可在任意交换环中代入求值。
