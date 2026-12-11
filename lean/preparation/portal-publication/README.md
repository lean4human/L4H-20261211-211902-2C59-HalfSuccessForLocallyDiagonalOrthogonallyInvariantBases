# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every orthonormal LDOI basis admit a uniform half lower bound for LOCC discrimination?

## Original statement

    For every integer $n\ge 2$, let $\{\lvert\phi_{ij}\rangle:1\le i,j\le n\}$ be an arbitrary orthonormal locally diagonal orthogonally invariant (LDOI) basis of $\mathbb C^n\otimes\mathbb C^n$. Form the ensemble
    $$
    \mathcal E=\left\{\left(\frac{1}{n^2},\lvert\phi_{ij}\rangle\langle\phi_{ij}\rvert\right):1\le i,j\le n\right\}.
    $$
    Does the supremum of the average probability of correctly identifying the state by local operations and classical communication (LOCC) always satisfy
    $$
    \operatorname{opt}_{\mathrm{LOCC}}(\mathcal E)\ge\frac12\,?
    $$

## Source or original work

    Nathaniel Johnston and Vincent Russo. Distinguishability of locally diagonal orthogonally invariant quantum states. arXiv preprint, first version, April 2026. Discussion immediately following Corollary Fifteen, pages sixteen and seventeen. See Section Two, subsection Four, and Equation Fourteen for the basis, and Section One, page four, for the success probability.

## Definitions and assumptions

    Write $\lvert ij\rangle=\lvert i\rangle\otimes\lvert j\rangle$ for the computational basis. Each basis state projector is invariant under conjugation by $O\otimes O$ for every diagonal sign matrix $O$. Equivalently, after labeling, the $n$ vectors $\lvert\phi_{ii}\rangle$ form an orthonormal basis of the span of the $\lvert kk\rangle$, and for each $i<j$ the two vectors $\lvert\phi_{ij}\rangle$ and $\lvert\phi_{ji}\rangle$ form an orthonormal basis of the span of $\lvert ij\rangle$ and $\lvert ji\rangle$.
    
    A measurement reports one ordered pair. For a POVM with effects $M_{ij}$, the average probability of a correct report is $n^{-2}\sum_{i,j}\langle\phi_{ij}\rvert M_{ij}\lvert\phi_{ij}\rangle$. The Lean target takes the supremum of this score over finite-round protocols with arbitrary finite depth and complete local Kraus instruments. Finite-round LOCC measurements are dense in LOCC for this optimization, and the score is continuous in the measurement.
