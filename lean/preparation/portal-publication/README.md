# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal universal Bell concentration from two copies in an unknown Schmidt basis

## Original statement

    Alice and Bob share two identical copies of a normalized pure two-qubit state $|\psi\rangle$. The input ranges over all such states, including product states, and its Schmidt basis is unknown. The parties choose one fixed protocol using local operations and classical communication (LOCC). Let $\mathcal E_{\mathrm{s}}$ and $\mathcal E_{\mathrm{f}}$ be its completely positive, trace-nonincreasing success and failure maps, whose sum is trace preserving. On success the output is the fixed Bell state $|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt{2}$.
    
    Write $\rho_\psi=|\psi\rangle\langle\psi|$ and $\Phi^+=|\Phi^+\rangle\langle\Phi^+|$. Universality requires the following equality for every normalized $|\psi\rangle$.
    
    $$\mathcal E_{\mathrm{s}}(\rho_\psi^{\otimes 2})=p_{\mathcal E}(\psi)\Phi^+,\qquad p_{\mathcal E}(\psi)=\operatorname{Tr}\bigl(\mathcal E_{\mathrm{s}}(\rho_\psi^{\otimes 2})\bigr).$$
    
    What is the maximal success probability at each input under this universality constraint? Show that every such protocol has $p_{\mathcal E}(\psi)=0$ for every input, so the always-fail protocol attains the pointwise optimum simultaneously.

## Source or original work

    Orthey, Philip, Kondra, and Streltsov, Optimality of universal conclusive entanglement concentration protocols. The core question in Section One, the definitions in Section Two, and the final paragraph of Section Three.

## Definitions and assumptions

    Group the two copies by party. For a normalized amplitude matrix $C$, the input vector has coefficients $C_{a_1 b_1}C_{a_2 b_2}$ in the local bases of the two copies.
    
    The Lean target expresses the zero-probability claim using product Kraus operators $A\otimes B$. In finite dimensions, an LOCC success map has a product Kraus decomposition after local discarded systems are resolved into Kraus indices. The rank-one Bell output forces each product Kraus vector to lie in the Bell line for every input. The total success probability is the sum of the squared norms of these vectors. Conversely, any pair of local operators in the Lean target can be scaled by positive constants to contractions. The parties can complete them to local instruments and announce success when both designated outcomes occur. Scaling preserves Bell-line membership and whether the success probability vanishes.
