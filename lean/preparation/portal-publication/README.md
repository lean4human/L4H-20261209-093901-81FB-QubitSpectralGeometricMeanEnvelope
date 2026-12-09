# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp qubit envelope for the spectral geometric mean trace inequality

## Original statement

    Let $M_2(\mathbb C)$ be the space of complex $2\times2$ matrices and write $\phi_\rho(X)=\operatorname{Tr}(\rho X)$. For positive definite matrices $X,Y$, define the geometric mean $X\#Y$ and the spectral geometric mean $A\natural B$ by
    $$
    X\#Y=X^{1/2}(X^{-1/2}YX^{-1/2})^{1/2}X^{1/2},
    \qquad
    A\natural B=(A^{-1}\#B)^{1/2}A(A^{-1}\#B)^{1/2}.
    $$
    For each positive definite density $\rho$, let
    $$
    V(\rho)=\sup_{A,B>0}
    \frac{\phi_\rho(A\natural B)-\sqrt{\phi_\rho(A)\phi_\rho(B)}}
         {\sqrt{\phi_\rho(A)\phi_\rho(B)}}.
    $$
    Write $M=\lambda_{\max}(\rho)$ and $m=\lambda_{\min}(\rho)$. The Michelson contrast of $\rho$ is $\operatorname{OMC}(\rho)=(M-m)/(M+m)$. For $0\le\delta<1$ define
    $$
    V_2(\delta)=\sup_{\rho>0,\ \operatorname{OMC}(\rho)=\delta}V(\rho).
    $$
    Is it true that for every real $0\le\delta<1$,
    $$
    V_2(\delta)=\frac{1}{\sqrt{1-\delta^2}}-1?
    $$

## Source or original work

    Abed, Nikolaeva and Novikov, arXiv:2610.34388v1 (25 October 2026). §11.1, Conjecture 11.1, p. 57, “V₂ = G − 1 for item 6”. Restated in §5.11, p. 32, after Proposition 5.43.

## Definitions and assumptions

    All matrices are complex $2\times2$ matrices. The density $\rho$ and the two independently varying inputs $A,B$ are positive definite. The density may have any positive scale. The trace is the ordinary unnormalized matrix trace. All weighted traces in the quotient are real, and the denominator is strictly positive. The suprema are taken over real values.
