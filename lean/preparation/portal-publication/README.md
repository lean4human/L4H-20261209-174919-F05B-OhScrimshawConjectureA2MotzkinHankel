# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Oh–Scrimshaw Conjecture A.2 on shift-two q-Motzkin Hankel determinants (printed version)

## Original statement

    Define Cigler's $q$-Motzkin polynomials by the recursion
    
    $$
    \widetilde{M}^{\dagger}_{0}(q)=1,\qquad
    \widetilde{M}^{\dagger}_{n+1}(q)
    =\widetilde{M}^{\dagger}_{n}(q)+
    \sum_{k=0}^{n-1}q^{k+1}\widetilde{M}^{\dagger}_{k}(q)
    \widetilde{M}^{\dagger}_{n-k-1}(q)
    \quad(n\ge 0).
    $$
    
    with the sum empty when $n=0$. For each $n\ge 1$, let $f_n(q)$ be the factor printed in Conjecture A.2.
    
    $$
    f_n(q)=
    \begin{cases}
    \displaystyle\sum_{\substack{1\le k\le n\\k\not\equiv 1\pmod 3}}q^k,
       & n\equiv 0\pmod 3,\\[5pt]
    (q+1)\displaystyle\sum_{k=0}^{\lfloor n/3\rfloor}q^{3k},
       & n\not\equiv 0\pmod 3.
    \end{cases}
    $$
    
    Does every integer $n\ge 1$ admit a nonnegative integer $c_n$ such that the following polynomial identity holds?
    
    $$
    \det\!\bigl[\widetilde{M}^{\dagger}_{i+j+2}(q)\bigr]_{0\le i,j<n}
    =q^{c_n}f_n(q).
    $$

## Source or original work

    Se-Jin Oh and Travis Scrimshaw, Identities from representation theory, arXiv:1805.00113v1 (30 April 2018), DOI 10.48550/arXiv.1805.00113. Appendix A, “Other q-determinants”, p. 62, Conjecture A.2 and the Cigler recursion in the preceding discussion.

## Definitions and assumptions

    Work in $\mathbb{Z}[q]$, with $q$ an indeterminate.
