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

## Source attribution

Authors: Alexandre C. Orthey, Jr., Aby Philip, Tulja Varun Kondra, Alexander Streltsov

Location: First page, Section One, the core challenge paragraph. Second page, Section Two, Definitions One and Two, and Section Three, the final paragraph.

Registration kind: `open-question`

Alexandre C. Orthey, Jr., Aby Philip, Tulja Varun Kondra, and Alexander Streltsov pose the two-copy optimality question in the introduction and assert the zero-success conclusion at the end of Section Three. The specified mixture of two pure two-copy inputs has rank at most two on the sixteen-dimensional joint input space. The full-rank argument therefore leaves this claim without a complete proof in the cited version.

Previous manuscript commit: `368016ca1189037798825628ffb095124e825865`

## 中文题面

爱丽丝与鲍勃共享同一归一化双量子比特纯态 $|\psi\rangle$ 的两份拷贝。输入遍历所有这类纯态，包括乘积态，双方事先不知道其施密特基。双方预先选定同一个局域操作与经典通信（LOCC）协议。记其成功和失败分支为完全正且迹不增的映射 $\mathcal E_{\mathrm{s}}$ 和 $\mathcal E_{\mathrm{f}}$，两者之和保持迹。成功时输出固定贝尔态 $|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt{2}$。

记 $\rho_\psi=|\psi\rangle\langle\psi|$ 和 $\Phi^+=|\Phi^+\rangle\langle\Phi^+|$。通用性要求下式对每个归一化的 $|\psi\rangle$ 成立。

$$\mathcal E_{\mathrm{s}}(\rho_\psi^{\otimes 2})=p_{\mathcal E}(\psi)\Phi^+,\qquad p_{\mathcal E}(\psi)=\operatorname{Tr}\bigl(\mathcal E_{\mathrm{s}}(\rho_\psi^{\otimes 2})\bigr).$$

在此通用性约束下，每个输入的最大成功概率是多少？证明每个这样的协议对每个输入都满足 $p_{\mathcal E}(\psi)=0$，因而始终报告失败的同一个协议同时达到所有输入上的逐点最优值。
