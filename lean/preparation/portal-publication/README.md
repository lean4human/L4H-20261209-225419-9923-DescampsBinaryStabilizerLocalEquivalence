# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Descamps–Dakić Conjecture 1 on binary and Pauli stabilizer states

## Original statement

    Prove or disprove the following statement for every qubit count $N\in\mathbb N$. Every state $\psi$ stabilized by the identity and binary observables on the Bloch sphere is locally unitarily equivalent to a standard Pauli stabilizer state $\phi$ on the same $N$ qubits.

## Source or original work

    Éloi Descamps and Borivoje Dakić, On the Stabilizer Formalism and Its Generalization, arXiv:2309.09815v1 (2023). § IV.B.4, Conjecture 1, printed p. 5 (PDF p. 5).

## Definitions and assumptions

    Write $X,Y,Z$ for the Pauli matrices and $I_2$ for the identity. The two single-qubit stabilizing sets are
    
    $$\begin{aligned}A_{\theta,\varphi}&=\cos\theta\,Z+\sin\theta(\cos\varphi\,X+\sin\varphi\,Y),\\\mathcal B&=\{I_2\}\cup\{A_{\theta,\varphi}:\theta,\varphi\in\mathbb R\},\\\mathcal P&=\{1,-1,i,-i\}\cdot\{I_2,X,Y,Z\}.\end{aligned}$$
    
    For a set $\mathcal S$ of single-qubit operators, $\mathcal S$ stabilizes a nonzero vector $\psi\in(\mathbb C^2)^{\otimes N}$ if some finite list of operators $O_a=\bigotimes_{j=1}^N M_{a,j}$ with $M_{a,j}\in\mathcal S$ has common $+1$ eigenspace exactly $\mathbb C\psi$. Each tensor factor can be chosen independently. The list may contain noncommuting operators. A standard Pauli stabilizer state is a state stabilized by $\mathcal P$. Local unitary equivalence means $\psi=(U_1\otimes\cdots\otimes U_N)\phi$ with $U_j\in U(2)$ for all $j$.
