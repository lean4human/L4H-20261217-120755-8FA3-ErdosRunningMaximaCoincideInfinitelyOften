# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the running maxima of Erdős’s two prime-factor functions coincide infinitely often?

## Original statement

    For a positive integer $n$, let $P(n)$ be the set of distinct prime divisors of $n$. For each $p\in P(n)$, take the largest power of $p$ at most $n$ and sum these powers to obtain
    
    $$f(n)=\sum_{p\in P(n)}p^{\lfloor\log_p n\rfloor}.$$
    
    Let $\mathcal{A}(n)$ be the family of finite sets $A$ of pairwise coprime integers $a$ satisfying $2\le a\le n$ such that every prime divisor of each $a$ divides $n$. Define
    
    $$F(n)=\max_{A\in\mathcal{A}(n)}\sum_{a\in A}a.$$
    
    The empty set is admissible and empty sums are zero. In particular, $f(1)=F(1)=0$.
    
    For each natural cutoff $x\ge 2$, define the running maxima over the same segment of positive integers.
    
    $$m(x)=\max_{1\le n<x}f(n),\qquad M(x)=\max_{1\le n<x}F(n).$$
    
    Do these maxima agree for infinitely many cutoffs $x$? Equivalently, does the following hold?
    
    $$\forall B\in\mathbb{N}\;\exists x\in\mathbb{N},\quad \max\{2,B\}\le x\ \land\ m(x)=M(x).$$

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 114 (PDF p. 2), equation (6), immediately after “I can not decide whether for infinitely many x”. The functions are defined on p. 113 and the maxima at the top of p. 114.

## Definitions and assumptions

    The cutoff is excluded from the segment. If the segment is written as $1\le n\le y$ with $y\ge 1$, use $x=y+1$.
