# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is every maximally entangled basis locally unitarily equivalent to the generalized Bell basis?

## Original statement

    For a positive integer $d$, write $\omega_d=\exp(2\pi i/d)$. The generalized Bell basis from the paper consists of the vectors
    $$
    \lvert B_{jk}\rangle=\frac{1}{\sqrt d}\sum_{m=0}^{d-1}\omega_d^{mk}
    \lvert m\rangle\otimes\lvert (m+j)\bmod d\rangle,\qquad 0\le j,k<d.
    $$
    Does every orthonormal basis $(\lvert\psi_s\rangle)_{s\in I_d}$ of maximally entangled states admit local unitaries $U,V$ on the two factors, a permutation $\sigma$ of $I_d$, and phases $(\lambda_s)_{s\in I_d}$ with $|\lambda_s|=1$ such that
    $$
    (U\otimes V)\lvert\psi_s\rangle=\lambda_s\lvert B_{\sigma(s)}\rangle
    \qquad\text{for every }s\in I_d?
    $$
    The same pair of unitaries must act on the entire basis. The appendix proves the case of two qubits. The question is whether the assertion holds in every equal local dimension.

## Source or original work

    Margherita Zuppardo, Ray Ganardi, Marek Miller, Somshubhro Bandyopadhyay, Tomasz Paterek. Entanglement gain in measurements with unknown results. First arXiv version, 2018. Physical Review A, volume 99, article 042319, 2019. Page two of the first arXiv version, Section One, subsection B, final sentence after Equation Six.

## Definitions and assumptions

    The two factors are both $\mathbb C^d$. The basis index set is $I_d=\{0,\ldots,d-1\}^2$. A unit vector $\lvert\psi_s\rangle$ is maximally entangled when its reduced density matrix on the first factor is the normalized identity, $\operatorname{Tr}_2(\lvert\psi_s\rangle\langle\psi_s\rvert)=I/d$. Independent phases preserve the rank-one measurement projectors.
