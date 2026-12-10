# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s eight-term recurrence conjecture for OEIS A379464

## Original statement

    For each nonnegative integer $n$, let $a_n$ be the number of lattice paths from $(0,0)$ to $(n,0)$ with steps $(1,1)$, $(1,0)$, and $(1,-3)$ that stay on or above $y=-2$. Mathar conjectured that for every integer $n\ge 7$, the counts satisfy
    
    $$
    \begin{aligned}
    &3(n+4)(3n+4)(3n+8)a_n\\
    &\quad +3(-63n^3-297n^2-349n-60)a_{n-1}\\
    &\quad +3(189n^3+270n^2-229n-140)a_{n-2}\\
    &\quad +15(-63n^3+117n^2+44n-64)a_{n-3}\\
    &\quad +(689n^3-5372n^2+6946n-1288)a_{n-4}\\
    &\quad +(n-4)(201n^2+2767n-3011)a_{n-5}\\
    &\quad -(n-5)(579n+257)(n-4)a_{n-6}\\
    &\quad +229(n-5)(n-6)(n-4)a_{n-7}=0.
    \end{aligned}
    $$

## Source or original work

    R. J. Mathar, OEIS A379464, revision 20 (29 January 2025). The second FORMULA entry states the conjecture. The NAME field defines the path count and the OFFSET field starts the sequence at zero.

## Definitions and assumptions

    The height bound applies at every vertex. Count the empty path once, so $a_0=1$. The coefficients and the equality are evaluated over the integers.
