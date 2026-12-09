# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can Measured Average Pairwise Fidelity Exceed Average Pairwise Uhlmann Fidelity?

## Original statement

    For a finite tuple of quantum states, define the two average pairwise fidelities by
    
    $$
    \begin{aligned}
    F_U(\rho_1,\ldots,\rho_r)
      &= \frac{2}{r(r-1)} \sum_{1\le i<j\le r} F(\rho_i,\rho_j),\\
    F_M(\rho_1,\ldots,\rho_r)
      &= \frac{2}{r(r-1)} \inf_{(\Lambda_x)_x} \sum_{1\le i<j\le r}
         F\bigl(\Lambda(\rho_i),\Lambda(\rho_j)\bigr).
    \end{aligned}
    $$
    
    The infimum ranges over all finite POVMs, with any finite number of outcomes. Each candidate POVM is applied to every state in the tuple. Does there exist a tuple $(\rho_1,\ldots,\rho_r)$ for which $F_M(\rho_1,\ldots,\rho_r)>F_U(\rho_1,\ldots,\rho_r)$?

## Source or original work

    Theshani Nuradha, Hemant K. Mishra, Felix Leditzky, and Mark M. Wilde, Multivariate Fidelities, arXiv:2404.16101v3 (16 June 2025), DOI 10.1088/1751-8121/adc645. §5.5.1, Remark 5.45, final paragraph, p. 34 (PDF p. 34), beginning “Furthermore, it is interesting to determine whether there exists a tuple of states”.

## Definitions and assumptions

    A state is a positive semidefinite operator of trace one on a common finite-dimensional complex Hilbert space. The tuple has length $r\ge 2$. The bivariate fidelity is $F(\rho,\sigma)=\lVert\sqrt{\rho}\sqrt{\sigma}\rVert_1$, where $\lVert\cdot\rVert_1$ is the trace norm. A finite POVM has effects $\Lambda_x\succeq 0$ with $\sum_x\Lambda_x=I$. Its measurement channel sends $\rho$ to the diagonal state $\Lambda(\rho)$ with entries $\operatorname{Tr}(\Lambda_x\rho)$.
