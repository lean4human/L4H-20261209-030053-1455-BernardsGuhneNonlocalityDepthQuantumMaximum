# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact quantum maximum of the Bernards–Gühne nonlocality-depth Bell family

## Original statement

    For an integer $n\ge 3$, let $(1^{n-\ell}2^\ell)$ denote the sum of the full $n$-party correlators over the distinct setting strings with exactly $\ell$ occurrences of setting 2. Set
    $$
    F_n=\sum_{\ell=1}^{n}(-1)^{1+\lceil \ell/2\rceil}\ell\,(\underbrace{1\cdots1}_{n-\ell}\underbrace{2\cdots2}_{\ell}).
    $$
    Show that the greatest value of $F_n$ over finite-dimensional tensor-product quantum strategies is $\sqrt{2}\,n\,2^{n-2}$ for every $n\ge3$. This requires both an upper bound for every strategy and a strategy attaining equality for each $n$.

## Source or original work

    Bernards and Gühne define the family in Eq. (28) and report the value in Eq. (29) to numerical precision for 3 through 8 parties. The all-party exact statement is the later TrureTuring theorem.

## Definitions and assumptions

    The local spaces are $\mathbb C^{d_j}$, with $d_j$ any finite positive dimension. Party $j$ has two settings $s=1,2$ with outcomes $\pm1$. Its measurement observable $A_{j,s}$ is Hermitian and satisfies $-I\preceq A_{j,s}\preceq I$ in the positive semidefinite order. This describes arbitrary binary POVMs via the effects $(I\pm A_{j,s})/2$. The state $\rho$ on the tensor product is positive semidefinite with trace one, and the correlator of settings $(s_1,\ldots,s_n)$ is $\operatorname{Re}\operatorname{Tr}[\rho(A_{1,s_1}\otimes\cdots\otimes A_{n,s_n})]$.
