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
