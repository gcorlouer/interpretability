---
title: "Formalizing ambitious interpretability: from activations to programs"
subtitle: "A literature review (December 2026)"
fontsize: 11pt
geometry: margin=1in
---

# Summary

Ambitious mechanistic interpretability aims to recover from a trained network an explicit program (variables, states, transitions) that faithfully reproduces its computation and can be checked like software. As of December 2026 the field has a consensus *definition* of success but no method achieving it beyond small models. The definition is causal abstraction: a network implements a program when intervening on the network and then reading off program variables gives the same result as intervening on the program (Geiger et al., 2025). It is vacuous unless the maps from activations to variables are restricted (Sutter et al., 2025), and explanations stay non-identifiable even when they are (Méloux et al., 2025). Complete, verified decompilations exist only for one- and two-layer networks on algorithmic tasks; circuits in pretrained models explain roughly 75–90% of narrow behaviours under lenient metrics and fail stricter tests; formal guarantees cover toy models or local properties. For safety, detecting *concepts* in activations works in model organisms, but detecting that a specified misaligned *program* is running has not been demonstrated.

# 1. The goal stated formally: a commuting square plus a compression budget

Treat a trained network $\mathcal{N}$ as a low-level causal system: its variables are activations at each layer and position, its mechanisms are the weight-defined maps between them, and a forward pass is a trajectory through its state space. A program $P$ is a high-level causal model in a language $\mathcal{L}$ (RASP, Python, an automaton, a Boolean circuit) whose variables are intermediate values and whose mechanisms are operations. The target is an alignment map $\tau$, drawn from a class $\mathcal{T}$, from groups of activations to program variables, meeting four criteria. **Interventional faithfulness**: intervening on $\mathcal{N}$ and then mapping through $\tau$ equals mapping first and intervening on $P$, for every intervention in a stated class. **Completeness**: the correspondence covers the whole behaviour, not a template. **Simplicity**: $P$ plus $\tau$ is far shorter than the weights. **Verifiability**: properties proved of $P$ transfer to $\mathcal{N}$ with checkable error (Appendix A).

This is the states-and-transitions picture made precise: program states are values of high-level variables, transitions are mechanisms, and $\tau$ says which physical states realize which program states. The literature adds two corrections. First, transformers rarely carry state from step to step. Fixed-precision transformers are shallow parallel circuits in $\mathsf{TC}^0$ (Merrill & Sabharwal, 2023) and learn parallel "shortcuts" to automata (Liu et al., 2023), so a decompiled transformer usually recomputes state at each position by counting or prefix composition; literal state machines appear in RNNs, RL agents and chain-of-thought. Second, a car-versus-animal classifier is the hard case. No compact program for such tasks is known, and the closest evidence shows comparable tasks solved by ensembles of heuristics plus continuous geometry (Nikankin et al., 2025; Gurnee et al., 2026). If the shortest faithful description is not much shorter than the network, "readable" must mean decomposed into checkable parts rather than short. Fittingly, the most principled measures of understanding, proof length at fixed bound tightness (Gross et al., 2024) and bits of surprise (Hilton, 2024a), score compression of a verification certificate, not human legibility.

# 2. "Implements" is only meaningful relative to constrained maps and interventions

Causal abstraction runs from exact transformations between structural causal models (Rubenstein et al., 2017) and constructive abstraction (Beckers & Halpern, 2019), through interchange interventions on networks (Geiger et al., 2021) and rotated-subspace alignments learned by distributed alignment search, DAS (Geiger et al., 2024), to a general theory that also covers patching, causal scrubbing, sparse autoencoders and steering (Geiger et al., 2025). The test runs the network on a base input, overwrites the activations aligned with variable $X$ by their values on a source input, and checks that the output matches what $P$ yields when $X$ takes its source value; interchange-intervention accuracy (IIA) is the agreement rate. Causal scrubbing (Chan et al., 2022) is the special case that tests only invariances, by resampling, and scores average loss.

Three lines of results locate the definition's content in its side conditions. **Triviality**: if alignment maps may be arbitrary invertible nonlinear functions, then under mild assumptions any network can be abstracted to any algorithm (Sutter et al., 2025), since hidden states generically encode the input injectively and any program variable can be decoded and re-encoded. This is the machine-learning form of Putnam's (1988) argument that every open physical system implements every inputless finite automaton. Chalmers's (1996) reply, which requires reliable, counterfactual-supporting transitions, is already built into interventions and does not suffice. **Non-identifiability**: on small Boolean tasks where every explanation can be enumerated, several circuits, algorithms and localizations all pass (Méloux et al., 2025); bounded-Dyck transformers realize many solutions unlike the intended algorithm (Wen et al., 2023); and Méloux et al. (2026) report plausible-looking explanations of randomly initialized networks. **Search artefacts**: learned subspace interventions can act through dormant pathways (Makelov et al., 2024), and a 2026 study reports that DAS's training objective inflates measured effects (Tanyel & Ayvaz, 2026).

Responses mirror the philosophers' menu: restrict the map class (linear, basis-aligned, sparse), require representational use (Geiger, Harding & Icard, 2026), require genuine mechanistic parts, or charge for map complexity. Our reading is that "$\mathcal{N}$ implements $P$" must be stated as a tuple (map class, intervention distribution, search objective, random-network null) and judged by total description length, $L(P)+L(\tau)+L(\text{residual})$. That criterion supplies the complexity–accuracy trade-off whose absence Sutter et al. diagnose and breaks ties among non-identified explanations, but nobody has yet applied it to alignment maps. Identification up to equivalence (Sun & Toneva, 2026) and mandatory disclosure of identification assumptions (Lin & Liu, 2026) are the current constructive proposals. For safety the critical gap is that IIA averages over a chosen distribution: a benign and a misaligned program can align equally well there and differ elsewhere.

# 3. Target languages are mature; decompiling trained models works only at toy scale

The RASP family is the assembly language of transformers: `select` and `aggregate` map to attention, elementwise operations to MLPs (Weiss et al., 2021). Tracr compiles RASP into weights, giving ground truth (Lindner et al., 2023), but compiled weights are mostly zero with no superposition; InterpBench retrains 86 such circuits to look trained while keeping the program known (Gupta et al., 2024). Dialects trade realism for exactness: B-RASP corresponds *exactly* to masked hard-attention transformers, i.e. the star-free languages (Yang, Chiang & Angluin, 2024); C-RASP characterizes a class of softmax transformers, with a strict depth hierarchy (Yang & Chiang, 2024; Yang, Cadilhac & Chiang, 2025); ALTA adds loops (Shaw et al., 2025). Learnability theory predicts which programs training finds: tasks with short RASP-L programs length-generalize (Zhou et al., 2024a), and highly sensitive functions sit in sharp, isolated minima (Hahn & Rofin, 2024). Decompiled programs should therefore look like short, parallel, low-sensitivity counting programs.

Decompilation of trained models is real but small. A learned decompiler for Tracr weights recovers over 30% of programs exactly and over 70% functionally (Thurnherr & Riesen, 2024). The key 2026 result reports an analytic pipeline that rewrites small trained GPT-2-style transformers into an exact but exponentially large "D-RASP" program, assuming linearized LayerNorm, then prunes it causally to a short readable one; length-generalizing models turned out to implement simple discrete algorithms (Huang et al., 2026). Older lineages target states and transitions directly: query-based automaton extraction with the network as oracle (Weiss et al., 2018), now extended to transformers (Adriaensen & Maene, 2024); MIPS, which turns small RNNs into finite-state machines and then code, solving 32 of 62 tasks (Michaud et al., 2024); fixed-point analysis of RNN dynamics (Sussillo & Barak, 2013); and belief-state geometry, in which transformers trained on hidden-Markov data linearly embed Bayesian belief states (Shai et al., 2024). Training networks to *be* programs (Friedman, Wettig & Chen, 2023) trades capability for readability.

# 4. Superposition hides the program's primitives, and no method yet identifies them

Networks represent more sparse features than they have dimensions, paying with interference (Elhage et al., 2022). For computation, constructions emulate sparse Boolean circuits with many more gates than neurons (Hänni et al., 2024), while lower bounds show that computing $m$ features in superposition needs $\Omega(\sqrt{m\log m})$ neurons, exponentially more than representing them (Adler & Shavit, 2024). Whether trained models compute in superposition is open: the canonical toy model turned out to exploit a label-noise artefact (Bhagat et al., 2025), and a 2026 paper reports genuine computation in superposition only under an $L^4$ loss (Ferreira da Silva & Heimersheim, 2026). The variables may not even be directions: day-of-week features are circles (Engels et al., 2025a), and character counts in Claude 3.5 Haiku are reported to live on curved one-dimensional manifolds that attention heads rotate (Gurnee et al., 2026).

Activation-space dictionaries evolved from sparse autoencoders (SAEs) to transcoders and cross-layer transcoders (CLTs), whose replacement model yields per-prompt attribution graphs (Ameisen et al., 2025). These are the nearest thing to straight-line code over features, minus untraced attention patterns and residual "error nodes". Their pathologies are conceptual, not cosmetic: about half of the SAE error vector is linearly predictable (Engels et al., 2025b), only about 30% of features recur across seeds (Paulo & Belrose, 2026), SAEs find interpretable latents in random networks (Heap et al., 2025), and a contested 2026 preprint reports near-parity with random-decoder baselines (Korznikov et al., 2026). Parameter decomposition instead splits the weights into components that sum to the original parameters, of which few are needed per input and each is simple, explicitly minimizing mechanistic description length (Braun et al., 2025; Bushnaq, Braun & Sharkey, 2025). Its adversarial variant reportedly decomposes a 67M-parameter, four-layer language model into interpretable rank-one subcomponents and supports hand edits (Bushnaq et al., 2026). Weight-sparse training avoids the problem: circuits are about 16 times smaller at matched loss, but scaling past tens of millions of nonzero parameters is unsolved (Gao et al., 2026). Parameter decomposition has the objective closest to "find the program's primitives" and weight sparsity the most legible output; neither has shown its primitives to be identifiable.

# 5. What can be reverse-engineered today: symmetric algorithms and narrow circuits

| Program class | Representative results | Typical fidelity | Status |
|:--------------|:------------------------------------|:--------------------------|:----------------|
| Algebraic algorithms with symmetry | Fourier "clock" modular addition (Nanda et al., 2023a); group composition (Chughtai et al., 2023; Stander et al., 2024); max-of-$K$ | Near-complete mechanisms; proved accuracy bounds for some | Tractable; repeatedly revised; seed-dependent |
| Token routing in small LMs | Induction; indirect-object identification (Wang et al., 2023); copy suppression (McDougall et al., 2024) | 77–93% of a metric under strict ablation; fails adversarial completeness | Tractable per behaviour; template-bound |
| Small finite-state and formal-language programs | Automaton extraction; MIPS; D-RASP | Exact or behaviourally equivalent on small tasks | Tractable in small models |
| Low-dimensional geometric computation | Counting manifolds; helical number codes | Causally validated, qualitative | Per behaviour; not code-like |
| Planning in small agents | Sokoban path channels (Taufeeque et al., 2026); chess look-ahead (Jenner et al., 2024) | Mechanistic description; 92% probe accuracy (chess) | One network at a time |
| Pretrained-LLM behaviours | Attribution graphs for multi-hop recall and rhyme planning (Lindsey et al., 2025) | Per-prompt hypotheses about a lossy replacement model | Satisfying for a minority of prompts |
| Not yet tractable | Factual lookup; bags of heuristics; attention-pattern formation at scale; long-horizon reasoning; whole models | No compact program found | Open |

Table: Tractability of learned-program classes, December 2026 (details in Appendix C).

The tractable cases share a compact ground-truth algorithm, an enumerable input space, a symmetry that makes weights sparse in a natural (Fourier or representation-theoretic) basis, and one or two layers. Remove the symmetry and even small models default to heuristics. Arithmetic in pretrained models is both: helical number codes feed many heuristic neurons (Kantamneni & Tegmark, 2025; Nikankin et al., 2025). Five years of case studies have produced about a dozen high-confidence algorithm-level decompilations, all in toy or special-purpose models, and no complete program for any general-purpose network. Percentages are not comparable across ablation protocols (Miller et al., 2024).

# 6. Guarantees exist for toy models and local properties, not for programs in real models

Compact proofs turn an explanation into a computer-checked lower bound on accuracy. Across 151 max-of-$K$ transformers and 102 proof strategies, shorter proofs required more mechanistic understanding and more faithful understanding gave tighter bounds; the obstacle is "structureless noise" whose errors must be bounded worst-case (Gross et al., 2024). Proofs are a sharp completeness test: for composition in $S_5$, published explanations yielded vacuous bounds until unified, after which the bound exceeded 95% for 45% of trained models (Wu et al., 2025a). A 2026 preprint builds such proofs from crosscoder features (Manning-Coe et al., 2026). No compact proof exists for any pretrained language model.

ARC replaces proofs with defeasible *heuristic estimators* that presume independence where no structure is known. They are scored by surprise accounting, the bits needed to state the explanation plus the bits of residual surprise, explicitly analogous to proof length and tightness (Christiano, Neyman & Xu, 2022; Hilton, 2024a). ARC reports estimators that beat Monte Carlo sampling across seven orders of magnitude of compute on wide random MLPs (Robinson, Hilton & Christiano, 2026), but those networks have no learned structure, and ARC concedes it lacks a definition of "mechanistic". A complexity ceiling bounds both lines: assuming indistinguishability obfuscation, polynomial-size circuits are not efficiently backdoor-defendable (Christiano et al., 2025), so any guarantee must exploit structure specific to trained networks.

A 2026 cluster certifies interpretability *artefacts* (circuits guaranteed over continuous input regions, Hadad, Katz & Bassan, 2026; circuits stable under dataset edits, Anani et al., 2026; bounds on the faithfulness gap of LLM replacement models, Ladner & Althoff, 2026): local statements, not theorems that $\mathcal{N}$ implements $P$. The Guaranteed Safe AI agenda proposed distilling learned algorithms into verifiable code (Tegmark & Omohundro, 2023; Dalrymple et al., 2024); its main funder has reportedly turned toward verified software and cybersecurity instead (ARIA, 2026).

# 7. Safety: concept detection works, program detection has not been demonstrated

The safety case for ambitious interpretability is that deceptive or mesa-optimizing behaviour may be invisible to behavioural tests (Hubinger et al., 2019); backdoors do survive safety training (Hubinger et al., 2024). Checking whether a program known to produce misaligned behaviour is running needs *worst-case* transparency that quantifies over the whole model, plus robustness to optimization if the check feeds back into training (Hubinger, 2022). Formally, "is $P_{\text{bad}}$ running on input $x$?" is a local, input-conditioned abstraction query (Appendix A.18). Its practical relative is mechanistic anomaly detection (MAD), which flags inputs where a behaviour arises from a different mechanism than the trusted explanation and needs neither $P_{\text{bad}}$ nor a human-readable program (Christiano, 2022).

Representation-level detectors work on model organisms: generic linear probes predict sleeper-agent defection with AUROC above 0.99 (Anthropic, 2024a); deception probes on Llama-3.3-70B reach 0.96–0.999, yet their authors judge them insufficient as a robust defence (Goldowsky-Dill et al., 2025); and SAE features helped three of four blinded teams find a hidden objective that the black-box-only team missed (Marks et al., 2025b). But optimized "obfuscated activations" cut probe recall from 100% to 0% (Bailey et al., 2026); a 2026 benchmark reports scaffolded black-box tools beating white-box ones (Sheshadri et al., 2026); MAD yields weak detectors (Johnston et al., 2025); and interpretability success reportedly depends on how the model organism was trained (Szablewski et al., 2026). Learned optimization has been identified mechanistically only in narrow settings: in-context gradient descent in linear-regression transformers (von Oswald et al., 2023a), plan propagation in a Sokoban RNN (Taufeeque et al., 2026) and look-ahead in a chess network (Jenner et al., 2024). We found no demonstration of detecting a specified misaligned *algorithm* in any frontier model.

Strategy has followed the evidence. Google DeepMind's team pivoted to "pragmatic" interpretability judged on proxy tasks (Nanda et al., 2025a); Nanda (2025) argued that interpretability will not reliably find deceptive AI; and Anthropic's December 2026 priorities update lists white-box monitoring first (Lindsey, 2026). Gao (2025) defends the ambitious programme as the only future-proof bet. Our view is that its distinctive safety value is the one pragmatic tools cannot supply, certifying the *absence* of a mechanism over a stated input domain, and that this is exactly what non-identifiability and average-case metrics currently block.

# 8. The most important open questions

1. **A non-trivial notion of implementation.** Which alignment-map class blocks Putnam/Sutter triviality yet admits nonlinear and superposed implementations? No analogue of Chalmers's structural constraint, and no worked MDL-penalized causal abstraction, exists.
2. **Identifiability up to the right equivalence**, fine enough to separate a benign program from a misaligned one that agrees with it on the evaluation distribution.
3. **Worst-case guarantees from average-case evidence.** How do we get from IIA on sampled interventions to bounds over input domains? Can heuristic arguments find explanations that proofs then certify?
4. **The program's primitives.** Directions, manifolds, neurons or parameter components? Does parameter decomposition scale past 67M parameters, and do its components match CLT features?
5. **A target language for what networks learn**, with first-class lookup tables, heuristic ensembles and continuous geometry, yet decidable enough to verify.
6. **Computation in superposition.** Does it occur in trained language models, and can programs relying on it be decompiled at all?
7. **Attention as control flow.** Attention-pattern formation, where a program's routing lives, is largely untraced at scale.
8. **Partial implementation.** Networks mix algorithms across inputs (Zhong et al., 2023); a runtime "is $P_{\text{bad}}$ running?" query needs a theory of local implementation with explicit coverage.
9. **Program-level detection under adversarial pressure.** Can any method detect a specified misaligned *algorithm*, not just a concept, in realistically trained model organisms, and stay reliable when optimized against?
10. **Weight-level criteria for learned optimization.** Definitions of agency (Kenton et al., 2023) are behavioural or interventional, with no counterpart checkable in weights.
11. **By construction versus post hoc.** Can weight-sparse or decomposed models be bridged to dense frontier models so that guarantees transfer, and at what capability cost?
12. **Validated automation.** Agents propose hypotheses and code; can they emit programs machine-checked against the network?


# Appendices

## A. Formal definitions

This appendix states the main formal objects in one notation. Where the research notes recalled a definition from memory rather than from a retrieved text, it is marked "(recalled)"; where the form is our own rendering of a verbal description, it is marked "(schematic)". Appendix F explains the verification status.

### A.1 Structural causal models, interventions and networks

A deterministic structural causal model (SCM) is $\mathcal{M} = (\mathbf{V}, \{\mathrm{Val}(X)\}_{X\in\mathbf{V}}, \{f_X\}_{X\in\mathbf{V}})$ with an acyclic parent relation $\mathrm{Pa}(X)$ and mechanisms

$$f_X : \prod_{Y\in\mathrm{Pa}(X)} \mathrm{Val}(Y) \to \mathrm{Val}(X).$$

Input variables have no parents; for an input $x$ the unique solution is $\mathrm{Solve}(\mathcal{M}, x)$. A *hard intervention* $\mathbf{X}\leftarrow\mathbf{x}$ replaces each $f_X$ with $X\in\mathbf{X}$ by a constant, giving $\mathcal{M}_{\mathbf{X}\leftarrow\mathbf{x}}$. A *soft intervention* replaces $f_X$ by another function of the same parents (Massidda et al., 2023). Geiger et al. (2025) generalize further to arbitrary *mechanism transformations*, functionals from old mechanisms to new ones, which are needed to express path patching and other non-value-fixing interventions.

A feed-forward network is an SCM whose variables are activation sites (single neurons, or residual-stream vectors at a (layer, position) pair) and whose mechanisms are the layer maps. A transformer yields one causal graph per input length, so programs with loops or unbounded memory fit only as families of graphs indexed by length (an open issue; see Section 8).

### A.2 Exact transformations and the Beckers–Halpern hierarchy

Let $\mathcal{L}$ (low level) and $\mathcal{H}$ (high level) have allowed intervention sets $\mathcal{I}_L$ and $\mathcal{I}_H$. An *exact $(\tau,\omega)$-transformation* (Rubenstein et al., 2017) is a map $\tau:\mathrm{Val}(\mathbf{V}_L)\to\mathrm{Val}(\mathbf{V}_H)$ together with an order-preserving surjection $\omega:\mathcal{I}_L\to\mathcal{I}_H$ such that

$$\tau_{\#}\big(P_{\mathcal{L}}^{\,i}\big) = P_{\mathcal{H}}^{\,\omega(i)} \qquad\text{for all } i\in\mathcal{I}_L,$$

where $P^{\,i}$ is the interventional distribution and $\tau_{\#}$ the pushforward. In the deterministic case this is the commuting square of Section 1:

$$\tau\big(\mathrm{Solve}(\mathcal{L}_i, x)\big) = \mathrm{Solve}\big(\mathcal{H}_{\omega(i)}, \tau(x)\big).$$

Beckers & Halpern (2019) argue that exact transformations are too permissive and define a chain of stronger notions:

$$\text{exact} \supseteq \text{uniform} \supseteq \tau\text{-abstraction} \supseteq \text{strong } \tau\text{-abstraction} \supseteq \text{constructive } \tau\text{-abstraction}.$$

In a $\tau$-abstraction, $\omega$ is no longer free but induced by $\tau$; in a strong one every high-level intervention is allowed; in a constructive one $\tau$ factorizes over a partition of the low-level variables,

$$\mathbf{V}_L = \Pi_\bot \sqcup \bigsqcup_{Y\in\mathbf{V}_H}\Pi_Y, \qquad \tau(\mathbf{v}) = \big(\pi_Y(\mathbf{v}_{\Pi_Y})\big)_{Y\in\mathbf{V}_H},$$

with $\Pi_\bot$ the discarded variables. They conjecture that strong abstractions are constructive modulo technical conditions. A published review notes that constructive abstraction cannot express "ontology shifts", where high-level variables do not correspond to disjoint clusters of low-level variables.

### A.3 Alignments, interchange interventions and IIA

An *alignment* $\langle\Pi,\pi\rangle$ is the partition and value maps of a constructive abstraction (Geiger et al., 2021; 2025). For a base input $b$, a source input $s$ and a high-level variable $Y$, the *interchange intervention* sets the aligned cell to the value it takes on the source:

$$\mathcal{N}^{\,Y}_{b\leftarrow s} := \mathrm{Solve}\big(\mathcal{N}_{\Pi_Y\leftarrow \Pi_Y(\mathcal{N},s)},\, b\big), \qquad P^{\,Y}_{b\leftarrow s} := \mathrm{Solve}\big(P_{Y\leftarrow Y(P,s)},\, b\big).$$

Given a distribution $\mathcal{D}$ over (base, source) pairs, the interchange-intervention accuracy is

$$\mathrm{IIA}(\mathcal{N},P,\tau;\mathcal{D}) = \Pr_{(b,s)\sim\mathcal{D}}\Big[\tau_{\mathrm{out}}\big(\mathcal{N}^{\,Y}_{b\leftarrow s}\big) = P^{\,Y}_{b\leftarrow s}\Big].$$

Multi-source interchanges set several cells from several sources at once. Recalled characterization: under a constructive alignment, $P$ is an exact abstraction of $\mathcal{N}$ if and only if all (multi-source, recursive) interchange interventions agree, i.e. IIA $=1$ over the full intervention set. Geiger et al. (2025) are also recalled to decompose constructive abstraction into three operations: marginalization, variable merge and value merge. Both statements are from memory, since the JMLR text could not be retrieved.

### A.4 Distributed abstraction and DAS

*Distributed* abstraction first applies an invertible change of variables $\phi$ (a "bijective translation") to the low-level model, then seeks a constructive abstraction of the translated model. DAS (Geiger et al., 2024) restricts $\phi$ at a site $h\in\mathbb{R}^d$ to an orthogonal matrix $R$ and aligns $Y$ with a subset $S_Y$ of the rotated coordinates. With $D_Y$ the diagonal projector onto $S_Y$, a distributed interchange intervention replaces $h_b$ by

$$\tilde h = R^{\top}\big((I-D_Y)\,R h_b + D_Y\,R h_s\big),$$

and $R$ is learned by gradient descent on a loss, typically cross-entropy, between the network's counterfactual output and the high-level model's counterfactual output. Boundless DAS learns soft boundaries for $S_Y$ (Wu et al., 2023). Interchange intervention training (IIT; Geiger et al., 2022) inverts the direction: it trains $\mathcal{N}$ so that a fixed alignment to a given $P$ holds. Strict IIT (SIIT; Gupta et al., 2024) also intervenes on low-level components aligned with no high-level node, so that unaligned components are causally inert.

### A.5 Approximate abstraction and compositional error

*Graded faithfulness* replaces the universal quantifier over interventions by an expectation under a distribution over interventions; IIA is the special case of 0–1 agreement. Beckers, Eberhardt & Halpern (2019) define approximate abstraction on top of $\tau$-abstraction. A recalled form of their distance is

$$d_\tau(\mathcal{L},\mathcal{H}) = \max_{i\in\mathcal{I}_L} d_{\mathcal{H}}\Big(\tau\big(\mathrm{Solve}(\mathcal{L}_i)\big),\ \mathrm{Solve}\big(\mathcal{H}_{\omega_\tau(i)}\big)\Big),$$

with $\mathcal{H}$ an $\alpha$-approximate abstraction when $d_\tau\le\alpha$ (variants average rather than maximize). Rischel & Weichwald (2021) place finite interventional causal models in a category and prove, using enriched category theory, that abstraction error is compositional. A recalled form is $e(\tau_2\circ\tau_1)\le e(\tau_1)+e(\tau_2)$ for a worst-case Jensen–Shannon-type error, which is what licenses multi-level explanations (network $\to$ circuit $\to$ program) with additive error. Lorenz & Tull (2026) define abstraction as a *natural transformation between the models' query functors*. This covers constructive, Q-$\tau$-consistent, interchange-based and distributed abstraction, applies to any compositional model (not only causal ones), and introduces a stronger *component-level* (mechanism-level) abstraction.

### A.6 Causal scrubbing

A causal-scrubbing hypothesis (Chan et al., 2022) is a triple $h=(G,I,c)$. Here $G$ is the model's computational graph, which may first be rewritten into an extensionally equal graph (same function on every input); $I$ is a human-interpretable computational graph; and $c: I\to G$ is a correspondence (one summary calls it an injective graph homomorphism). The graph $G$ is *treeified* so that every path can receive its own input. Working back from the output, each activation that $h$ claims depends only on the value of some $I$-node is resampled from a different input with the same value of that node; activations outside the image of $c$ are resampled freely. The score is the fraction of loss recovered, for which a standard normalization is

$$\mathrm{LR}(h) = \frac{\mathbb{E}[\ell_{\mathrm{rand}}] - \mathbb{E}[\ell_{\mathrm{scrub}}(h)]}{\mathbb{E}[\ell_{\mathrm{rand}}] - \mathbb{E}[\ell_{\mathcal{N}}]},$$

where $\ell_{\mathrm{rand}}$ is the loss when all relevant activations are resampled (schematic; normalizations vary between write-ups). In causal-abstraction terms, causal scrubbing tests a constructive abstraction using only invariance-preserving (resampling) interchanges and scores it by average loss. It fixes the basis and so avoids the triviality of A.7, but it has no built-in minimality pressure: coarse hypotheses pass easily and errors can cancel. If arbitrary extensionally equal rewrites of $G$ were allowed, including ones that insert invertible reparameterizations, it would inherit the triviality problem (an inference in the notes, not a published result).

### A.7 The triviality result and its philosophical ancestry

**Informal theorem** (Sutter et al., 2025; verified at the level of the abstract). If the admissible class of alignment maps contains arbitrary invertible nonlinear functions then, under reasonable assumptions, any neural network can be mapped to any algorithm, so causal abstraction without assumptions about how information is encoded is vacuous. Recalled assumptions: distinct inputs receive distinct hidden representations at the aligned site (injectivity) and the input space is countable.

**Proof idea** (our reconstruction, not checked against the paper). If $h=g(x)$ is injective, choose an invertible $\phi$ with $\phi(h) = \big(Y(g^{-1}(h)),\ r(h)\big)$, where $r$ carries whatever else is needed to recover $x$. Swapping the first block between base and source then realizes $Y\leftarrow Y(s)$ exactly, and downstream computation can be composed with $\phi^{-1}$. The recalled empirical counterpart, still to be verified, is that with expressive invertible maps even randomly initialized language models reach near-perfect IIA for the indirect-object-identification algorithm.

The ML and philosophical triviality arguments align point by point:

| Philosophy of computation | Causal abstraction in ML |
|:---------------------------------|:---------------------------------|
| Physical state of a system | Activation vector at a site |
| Mapping from physical to computational states | Alignment map $\tau\in\mathcal{T}$ |
| Putnam (1988): every open physical system implements every inputless finite-state automaton; with inputs and outputs, every automaton with the right input–output pairs | Sutter et al. (2025): any network abstracts to any algorithm under unrestricted $\tau$ |
| Searle's wall that implements WordStar | Plausible explanations of randomly initialized networks (Méloux et al., 2026; Heap et al., 2025) |
| Chalmers (1996): implementation needs reliable, counterfactual-supporting transitions over combinatorial-state automata | Interventions plus constructive (partitioned) alignments; Sutter et al. show this is not enough once $\mathcal{T}$ is unrestricted |
| Responses: physical naturalness, semantic, mechanistic and pragmatic constraints (Sprevak, 2018; Piccinini, 2015) | Restricted map classes; representational use (Geiger, Harding & Icard, 2026); parameter components; description-length penalties |

Table: The triviality argument in philosophy and in mechanistic interpretability.

### A.8 Identifiability and interpretive equivalence

The notes distinguish three kinds of non-identifiability (a synthesis):

1. *Algorithmic*: several programs $P$ fit the same network.
2. *Localization*: several alignments $\tau$ fit one program.
3. *Implementational*: one program has many weight realizations that look nothing alike (Wen et al., 2023).

For safety, kind 1 matters most. Sun & Toneva (2026) define *interpretive equivalence*: two interpretations are equivalent if all their possible implementations are equivalent. They give necessary and sufficient conditions in terms of representation similarity and an estimation algorithm, which lets one test whether two models share a mechanism without writing the mechanism down. On complexity, many circuit-discovery queries, such as finding a minimal sufficient circuit, are recalled to be NP-hard or harder and inapproximable in general (Adolfi, Vilas & Wareham, 2025).

### A.9 Circuit criteria

Let $F(C)$ be task performance (for example logit difference) when everything outside the candidate circuit $C$ is mean-ablated, and $M$ the full model. The recalled criteria of Wang et al. (2023) are:

$$\text{faithfulness: } |F(M)-F(C)| \text{ small};\qquad \text{completeness: } \forall K\subseteq C,\ |F(C\setminus K)-F(M\setminus K)| \text{ small};$$

$$\text{minimality: } \forall v\in C\ \exists K\subseteq C\setminus\{v\},\ \big|F(C\setminus(K\cup\{v\}))-F(C\setminus K)\big| \text{ large}.$$

Shi et al. (2024) recast *mechanism preservation*, *mechanism localization* and *minimality* as statistical hypothesis tests that need no search over circuits.

### A.10 Compact proofs

Setup (Gross et al., 2024): a model $M_\theta$, a finite input distribution $\mathcal{D}$ and labels $y(x)$. A *proof* is a verifier program $V$ that, given $\theta$, outputs a number $b$ with the guarantee

$$\Pr_{x\sim\mathcal{D}}\big[\arg\max M_\theta(x) = y(x)\big] \ \ge\ b.$$

The *cost* of the proof is the verifier's compute (FLOPs, or asymptotic complexity in vocabulary size $v$, context length $k$ and width $d$). Its *tightness* is the gap between true accuracy and $b$. Brute force on max-of-$K$ costs $O(v^{k+1}kd)$. *Unexplained dimensionality* is the log-cardinality of the set of black-box computations the proof still enumerates; less of it means more mechanistic understanding. Mechanistic proofs replace enumeration with structure. The subcubic proofs, for example, use a rank-one approximation of the query–key ("EQKE") matrix and bound the residual worst-case; that residual is the "structureless noise". The group-operation verifier of Wu et al. (2025a) compiles a representation-theoretic explanation into a program that outputs an accuracy bound, and Manning-Coe et al. (2026) propose deriving proofs from sparse crosscoders, so that the proof's error term measures feature interactions.

### A.11 Heuristic estimators, surprise accounting and the Matching Sampling Principle

A *heuristic estimator* $\mathbb{G}(Y\mid\pi_1,\dots,\pi_n)$ maps a quantity $Y$, such as $\mathbb{E}_x[\mathcal{N}(x)]$, and a set of arguments $\pi_i$ to an estimate. The *presumption of independence* says that, absent an argument for correlation,

$$\mathbb{G}\big(\mathbb{E}[XY]\big) = \mathbb{G}\big(\mathbb{E}[X]\big)\,\mathbb{G}\big(\mathbb{E}[Y]\big).$$

Desiderata (Christiano, Neyman & Xu, 2022; Christiano et al., 2024) include linearity, respecting proofs, and the requirement that the estimator cannot predict its own errors. The last is formalized as *iterated estimation*, schematically

$$\mathbb{G}\big(\mathbb{G}(Y\mid\Pi')\ \big|\ \Pi\big) = \mathbb{G}(Y\mid\Pi)\qquad\text{for } \Pi\subseteq\Pi',$$

and as *error orthogonality*. An alternative "accuracy" desideratum was rejected after it hit barriers. The central open problem since 2022 is how to accept valid uses of the presumption of independence without also accepting spurious arguments. *Surprise accounting* (Hilton, 2024a) scores an explanation $\pi$ in bits:

$$S(\pi) = \underbrace{L(\pi)}_{\text{surprise of the explanation}} + \underbrace{\mathbb{E}\big[-\log_2 p(\text{observed behaviour}\mid\pi)\big]}_{\text{surprise remaining given the explanation}}.$$

The two terms are described as "analogous to proof length and bound tightness respectively". In ARC's Boolean-circuit example the total falls from 256 bits with no explanation to 23 bits (16 + 7). The *Matching Sampling Principle* (schematic) asks for a mechanistic estimator $E(\theta,\pi,\varepsilon)$ whose mean squared error, for every $\theta$, is no worse than that of Monte Carlo sampling at equal compute; the conjecture is that such an estimator then beats sampling on structured models. *Cumulant propagation* (Robinson, Hilton & Christiano, 2026) alternates a *deduction* step, which maps layer-$\ell$ activation cumulants exactly to layer $\ell+1$, with a *projection* step, which drops terms that contribute little relative to their compute cost.

### A.12 Backdoor defendability

Christiano et al. (2025) formalize runtime backdoor detection as a game. An attacker picks $f$ from a class $\mathcal{F}$ and a backdoored $f^*$ that agrees with $f$ except on a trigger; the defender, given $f^*$ and an input, must flag trigger inputs. Results: without computational limits, defendability is governed by VC dimension; with them, efficient PAC learnability implies efficient defendability but not conversely; assuming indistinguishability obfuscation, polynomial-size circuits are *not* efficiently defendable; and polynomial-size decision trees under uniform inputs are defendable in about the time of one evaluation. This is the closest thing to a complexity-theoretic treatment of mechanistic anomaly detection, and it implies that worst-case program detection is impossible for arbitrary circuits.

### A.13 Parameter decomposition: APD, SPD and VPD

APD (Braun et al., 2025) writes the parameter vector as a sum of components, $\theta=\sum_{c=1}^{C}P_c$, and trains with three losses (schematic):

$$\mathcal{L}_{\text{faith}} = \Big\|\theta-\sum_{c}P_c\Big\|_2^2, \qquad \mathcal{L}_{\text{min}} = D\Big(f(x;\theta),\ f\big(x;\textstyle\sum_{c\in S(x)}P_c\big)\Big), \qquad \mathcal{L}_{\text{simp}} = \sum_{c}\sum_{l}\big\|P_{c,l}\big\|_{p}^{p}.$$

Here $S(x)$ is the set of components with the top-$k$ attributions on input $x$ (recalled), $D$ is a divergence on outputs, and $\|\cdot\|_p$ is a Schatten quasi-norm with $p<1$ that favours low rank. SPD (Bushnaq, Braun & Sharkey, 2025) writes each weight matrix as a sum of rank-one subcomponents, $W_l=\sum_c u_{l,c}v_{l,c}^{\top}$. Small learned functions output causal importances $g_{l,c}(x)\in[0,1]$, and masks are sampled as $m_{l,c}\sim\mathcal{U}[g_{l,c}(x),1]$. A stochastic-reconstruction loss requires the masked model to match the original, and an importance-minimality loss $\sum_{l,c}|g_{l,c}(x)|^{p}$ makes causal importance sparse (details recalled). VPD (Bushnaq et al., 2026) replaces random masks with adversarially chosen ones, so unimportant subcomponents must be *adversarially* ablatable, which makes the decomposition less dependent on the choice of ablation distribution.

### A.14 Sparse dictionaries and replacement models

Standard forms (individual papers differ in detail):

- **SAE**: $f(h)=\sigma(W_e h+b_e)$, $\hat h = W_d f(h)+b_d$, trained on $\|h-\hat h\|_2^2+\lambda\|f(h)\|_1$ or with a TopK constraint (Gao et al., 2025).
- **Transcoder**: replaces an MLP by $\widehat{\mathrm{MLP}}(h)=W_d f(h)$ trained on $\|\mathrm{MLP}(h)-\widehat{\mathrm{MLP}}(h)\|_2^2$ plus sparsity (Dunefsky, Chlenski & Nanda, 2024); *skip transcoders* add an affine term $W_s h$ (Paulo, Shabalin & Belrose, 2025).
- **Cross-layer transcoder (CLT)**: features read from the residual stream at layer $\ell$ and write to every later MLP output, $\widehat{\mathrm{MLP}}_{\ell'}=\sum_{\ell\le\ell'}W_d^{\ell\to\ell'}f_\ell$.
- **Local replacement model** (Ameisen et al., 2025): for a fixed prompt, attention patterns and normalization denominators are frozen and error nodes $e_\ell = \mathrm{MLP}_\ell-\widehat{\mathrm{MLP}}_\ell$ are added so that the replacement reproduces the model exactly on that prompt; the attribution graph's edges are then linear in features.
- **Jacobian SAE**: penalizes the density of the Jacobian between input-side and output-side latents of an MLP (Farnik et al., 2025).
- **MDL-SAE**: chooses dictionaries by description length rather than $L_0$ sparsity (Ayonrinde, Pearce & Sharkey, 2024).

### A.15 The RASP family

RASP programs manipulate sequence-valued operations ("s-ops"). `select(k, q, pred)` returns a selector $S_{ij}=\mathrm{pred}(k_j,q_i)$; `aggregate(S, v)` returns $\frac{1}{|\{j:S_{ij}\}|}\sum_{j:S_{ij}}v_j$, i.e. attention as averaging; `selector_width(S)` returns $|\{j:S_{ij}\}|$; elementwise maps model MLPs (Weiss et al., 2021).

| Dialect | Semantics | Exact correspondence | Main use |
|:----------|:-----------------------|:--------------------------------|:----------------|
| RASP / Tracr | Numerical and categorical s-ops, compiled to weights via an intermediate representation | Compile direction only | Ground-truth models (Lindner et al., 2023) |
| RASP-L | Restricted RASP for causal transformers | None; a learnability prior | Predicts length generalization (Zhou et al., 2024a) |
| B-RASP | Boolean vectors; hard attention to the leftmost or rightmost position satisfying a predicate | Masked hard-attention transformers (strict masking, no position embeddings) $\equiv$ B-RASP $\equiv$ star-free languages $\equiv$ LTL; with rational sinusoidal positions, regular languages in $\mathsf{AC}^0$ | Two-way compile and decompile (Yang, Chiang & Angluin, 2024) |
| C-RASP | Boolean and count operations, e.g. prefix counts $\#_{j\le i}[\phi(j)]$ compared linearly (schematic) | $\equiv$ temporal counting logic $K_t[\#]$; compiles into future-masked softmax encoders at every length; transformers that round outside attention $\equiv$ C-RASP, depth-preserving, with a strict depth hierarchy | Decompilation target; depth predictions (Yang & Chiang, 2024; Yang, Cadilhac & Chiang, 2025) |
| ALTA | RASP plus loops and dynamic control flow | Compiles to Universal Transformers | Length-invariant parity and addition; SCAN parser (Shaw et al., 2025) |
| D-RASP | "Decompiled RASP" obtained by reparameterizing trained weights | Exact under linearized LayerNorm; exponentially large before causal pruning | Decompiling trained transformers (Huang et al., 2026) |

Table: Dialects of RASP and their formal status.

### A.16 Computation in superposition

*Representational* superposition stores $m\gg d$ sparse features as nearly orthogonal directions in $\mathbb{R}^d$ (Elhage et al., 2022). *Computational* superposition uses the superposed representation in the computation itself (Hänni et al., 2024). Recalled from that paper's abstract: a one-layer MLP computes all $\binom{m}{2}$ pairwise ANDs of $m$ sparse Boolean features (the "universal AND") to error $\varepsilon$ with $\tilde O(m^{2/3})$ neurons, even when the inputs are themselves superposed; with error-correction layers, width-$d$ networks emulate sparse circuits of width $\tilde O(d^{1.5})$ at any polynomial depth. Lower bounds (Adler & Shavit, 2024): for a broad class of problems including permutations and pairwise logical operations, computing $m'$ features in superposition needs

$$\Omega\big(\sqrt{m'\log m'}\big)\ \text{neurons} \qquad\text{and}\qquad \Omega\big(m'\log m'\big)\ \text{parameters},$$

with a nearly matching construction within a $\sqrt{\log m'}$ factor of the neuron bound. Merely representing the features needs only about logarithmically many dimensions, hence the "exponential gap". A 2026 preprint known only from a summary argues that the neuron bound depends on architectural assumptions and contributes an unconditional geometric floor on cross-talk for linear readouts. Toy evidence is mixed: the "compressed computation" model, which appears to compute 100 ReLU functions with 50 neurons, is explained by a mixing matrix in the labels (Bhagat et al., 2025); trained universal-AND models find dense rather than sparse circuits (Newgas, 2025); and under an $L^4$ loss each feature reportedly gets a sparse binary codeword over neurons, decoded with a pseudoinverse (Ferreira da Silva & Heimersheim, 2026).

### A.17 Expressivity and learnability results that shape learned programs

- Log-precision transformers lie in uniform $\mathsf{TC}^0$ and so cannot solve $\mathsf{NC}^1$-complete problems, such as the $S_5$ word problem, unless $\mathsf{TC}^0=\mathsf{NC}^1$ (Merrill & Sabharwal, 2023). Chain-of-thought with linearly many steps reaches the regular languages and with polynomially many reaches $\mathsf{P}$ (Merrill & Sabharwal, 2024).
- Every automaton has an $O(\log T)$-depth, polynomial-size transformer simulation over horizon $T$, and automata whose transformation semigroups contain only solvable groups have $O(1)$-depth simulations via Krohn–Rhodes decomposition; trained transformers find such shortcuts, which are brittle out of distribution (Liu et al., 2023).
- Hard attention cannot recognize PARITY or 2-Dyck at unbounded length, and soft attention's sensitivity to a single input change decays with length (Hahn, 2020).
- Transformers expressing highly sensitive functions occupy isolated, sharp minima, which explains a bias toward low-sensitivity programs (Hahn & Rofin, 2024).
- Functions expressible by a "limit transformer", including C-RASP-definable ones, provably length-generalize under idealized inference (Huang et al., 2025).
- Length-generalizable softmax chain-of-thought transformers are Turing-complete when relative positional encodings are added (Jiang et al., 2026).

### A.18 Two synthesized formalizations (ours, not from the literature)

**(a) Description-length selection of explanations.**

$$(P^\star,\tau^\star) = \arg\min_{P\in\mathcal{L},\ \tau\in\mathcal{T}}\ L(P) + L(\tau) + L\big(\mathcal{N}\mid P,\tau;\ \mathcal{D}_{\mathcal{I}}\big),$$

where the last term is the code length of the residual disagreement between $\mathcal{N}$ and $P$ under interchange interventions drawn from $\mathcal{D}_{\mathcal{I}}$. Charging for $L(\tau)$ blocks gerrymandered Putnam-style maps and gives a principled tie-break among non-identified explanations. APD applies this idea to parameter-space mechanisms and MDL-SAEs to features; we found no work applying it to alignment maps.

**(b) A runtime program-presence query.** For a candidate misaligned program $P_{\text{bad}}$ and an input $x$, define

$$\mathrm{Runs}_\epsilon(P_{\text{bad}}, x) \iff \exists\,\tau\in\mathcal{T}:\ \mathrm{IIA}\big(\mathcal{N}, P_{\text{bad}}, \tau;\ \mathcal{D}_x\big) \ge 1-\epsilon,$$

where $\mathcal{D}_x$ is a distribution of interchange interventions whose base input is $x$ (and whose sources are nearby inputs). A positive answer is prone to false positives when $\mathcal{T}$ is too rich (A.7) and to false negatives when it is too poor, for example linear maps applied to a nonlinearly or superposed implementation. Certifying a negative is a universally quantified statement over $\mathcal{T}$, which is why "absence" claims are the hard ones and why the search can be intractable (A.8). Mechanistic anomaly detection replaces $P_{\text{bad}}$ by a trusted explanation $E$ of normal behaviour and flags $x$ when $E$ no longer accounts for the output, so it does not require $P_{\text{bad}}$ to be known; A.12 bounds what any such detector can achieve in the worst case.

## B. Detailed literature by area

Each subsection corresponds to one research-notes file. Claims attributed to 2025–2026 preprints rest mostly on abstracts and official pages (see Appendix F); items whose content was recalled rather than retrieved are flagged.

### B.1 Foundations: causal abstraction, triviality, identifiability and explanation quality

**The causal-abstraction lineage.**

- Rubenstein et al. (2017) define exact transformations between structural equation models, with examples including marginalization, aggregation of micro-variables into macro-variables, and passing from time-series models to their equilibria (recalled).
- Beckers & Halpern (2019) introduce the $\tau$-, strong and constructive abstraction hierarchy (A.2). Beckers, Eberhardt & Halpern (2019) add approximate abstraction.
- Geiger et al. (2021) bring the framework to neural networks with interchange interventions. On a natural-logic inference task (MQNLI), BERT realizes significant parts of the natural-logic causal structure and a BiLSTM does not.
- Interchange intervention training (Geiger et al., 2022; recalled) adds a loss so that a network becomes an abstraction of a chosen program by construction.
- DAS (Geiger et al., 2024) learns an orthogonal rotation and aligns variables with subspaces; a survey reports 100% IIA on some tasks (*Causal abstraction in model interpretability: A compact survey*, 2024). The conceptual step, letting the alignment map include a learned change of basis, is what the triviality result later exploits.
- Boundless DAS scales DAS to Alpaca (7B) on a "price tagging" numerical-reasoning task and finds alignments with interpretable Boolean variables (Wu et al., 2023).
- Geiger et al. (2025, JMLR 26(83)) give the general theory: causal abstraction under arbitrary mechanism transformations; a common language for activation patching, path patching, causal mediation, causal scrubbing, causal tracing, circuit analysis, concept erasure, SAEs, differential binary masking, DAS and steering; formal treatments of polysemantic neurons, the linear representation hypothesis, modular features and graded faithfulness; and the argument that causal abstraction is the theoretical foundation of mechanistic interpretability. Whether the JMLR version uses the term "typed interventions" could not be confirmed.

**Extensions.**

- Soft interventions: Massidda et al. (2023) extend $\tau$-abstraction to interventions that replace mechanisms with non-constant functions; hard interventions are the special case of constants.
- Category theory: Rischel & Weichwald (2021) prove that abstraction error is compositional. Tull et al. (2024) model AI systems as string diagrams that combine abstract structure with concrete implementation. Englberger & Dhami (2025) and a sheaf-theoretic framework for networks of abstractions (2025) are known only by metadata. Lorenz & Tull (2026) unify constructive, distributed and interchange-based abstraction as natural transformations between query functors, introduce component-level abstraction, and take first steps from quantum circuits to classical causal models.
- Input-dependent programs: Pîslar, Magliacane & Geiger (2025) are recalled to combine several candidate causal models into one input-dependent model, trading hypothesis strength against IIA, on GPT-2-small arithmetic.
- Mueller et al. (2024) survey causal interpretability by type of mediator (neurons, subspaces, nonlinear features) and ground the field in mediation and abstraction (recalled).

**Causal scrubbing.**

- Chan et al. (2022) turn an informal hypothesis into a formal correspondence between the model's graph and an interpretable graph, tested by behaviour-preserving resampling ablations, with extensionally equal rewrites allowed. Applications include induction heads and a parenthesis-balance checker (B.3).
- A 2023 comparison post identifies *treeification* as the second key ingredient and contrasts invariance testing (scrubbing) with counterfactual prediction (abstraction).
- Known issues, partly recalled: cancellation and over-crediting; coarse hypotheses pass easily; scores depend on the dataset and resampling distribution; and faithfulness scores of this type vary with methodological choices (Miller, Chughtai & Saunders, 2024). No 2025–2026 primary source revives causal scrubbing as a separate framework; it appears to have been absorbed into causal abstraction.

**Triviality and the philosophy of computation.**

- Sutter et al. (2025, NeurIPS spotlight) prove that unrestricted alignment maps make causal abstraction trivial. They note that most prior work uses linear maps, justified by the linear representation hypothesis, which causal abstraction itself does not require. Once linearity is dropped there is no principled way to trade map complexity against accuracy.
- Putnam (1988) gives the first rigorous argument for unlimited pancomputationalism (credited by the Stanford Encyclopedia entry on computation in physical systems). Searle's wall-implements-WordStar argument follows.
- Chalmers (1996) responds with combinatorial-state automata and counterfactual-supporting transitions, and concedes that any system with a clock and a sufficiently rich dial implements every *inputless* automaton.
- Piccinini (2015) offers a mechanistic account that blocks triviality via functional organization. Sprevak (2018) classifies triviality arguments and the physical, counterfactual, semantic, mechanistic and pragmatic responses.
- Geiger, Harding & Icard (2026) argue that causal abstraction answers what it takes for a system to implement a computation over representations and connect classical philosophy of computation to current neural-network work. Their exact position on triviality could not be read.
- Williams et al. (2025) argue that mechanistic interpretability needs philosophy as an ongoing collaborator. Harding (2023) proposes information, use and misrepresentation criteria for when a component represents a property (recalled).

**Identifiability, illusions and search artefacts.**

- Méloux et al. (2025, ICLR) separate "where-then-what" (find a circuit, then interpret it) from "what-then-where" (posit algorithms, then search for subspaces). On small MLPs with Boolean tasks, where every explanation can be enumerated, they find multiple circuits, multiple interpretations per circuit, multiple algorithms aligned with one network, and one algorithm aligned with several subspaces.
- Méloux et al. (2026; arXiv Dec 2025, listed as a NeurIPS 2026 oral) report that feature attribution, probing, sparse autoencoding and even causal analyses give plausible explanations for randomly initialized networks, and attribute this to the non-identifiability of interpretability queries.
- Makelov et al. (2024) show that subspace activation patching can produce effects through a dormant parallel pathway. Wu et al. (2024) reply that alignments meeting the causal-abstraction definition are not illusory by that definition (recalled).
- Tanyel & Ayvaz (2026) argue that a learned sub-part can have more effect than patching the whole state only if the remaining components push the output back. DAS trained with cross-entropy exceeds whole-state patching just before the output on almost all tasks; changing only the objective removes most of the excess. They conclude that a larger learned effect is not, by itself, stronger evidence.
- Lin & Liu (2026) audit mechanistic-interpretability papers and find none with a dedicated identification-assumptions section; high IIA can come from spurious alignments learned by the optimizer. The audit size is reported inconsistently (10 or 30 papers).
- Wen et al. (2023) characterize the transformers that solve bounded Dyck languages: a Perfect Balance condition for two-layer models with a minimal first layer and an Approximate Balance condition for bounded length. Many solutions look nothing like the intended algorithm, so inspecting components in isolation can mislead.
- Friedman, Lampinen et al. (2024) are recalled to show that simplified proxies faithful in distribution can fail out of distribution.
- Shi et al. (2024) give hypothesis tests for circuit criteria; synthetic circuits pass and literature circuits pass to varying degrees (the induction circuit passes two of three).
- Adolfi, Vilas & Wareham (2025) are recalled to show that many circuit-discovery queries are NP-hard, $\Sigma_2^p$-hard or inapproximable, with some tractable cases.
- Sun & Toneva (2026) define interpretive equivalence (A.8); a secondary review reports Pythia-2.8B and Pythia-160M to be interpretively equivalent on one task.
- Zhang & Nanda (2024) and Heimersheim & Nanda (2024) show that patching conclusions depend on the corruption method and metric (recalled).

**Explanation quality and compression.**

- Ayonrinde, Pearce & Sharkey (2024) treat SAEs as compression algorithms for communicating explanations and select them by description length; $L_0$ and description length can diverge, and the MDL choice is more intuitive (MNIST demonstration).
- APD frames interpretability as minimizing mechanistic description length (Braun et al., 2025), and compact proofs measure understanding by proof length (Gross et al., 2024).
- Ayonrinde & Jaburi (2025a) propose the Explanatory View Hypothesis (networks contain implicit explanations that can be extracted), a Principle of Explanatory Optimism, and explanatory faithfulness as a criterion. Ayonrinde & Jaburi (2025b) evaluate explanations against Bayesian, Kuhnian, Deutschian and nomological virtues and find that compact proofs score well on many of them.
- Vilas et al. (2024) adapt Marr's levels to a four-level hierarchy (computational, algorithmic, primitive, implementation). Jonas & Kording (2017) show that standard neuroscience analyses fail to recover a microprocessor's known information processing (recalled).
- Hu et al. (2026) propose a recursive logic of mechanistic inference with principles P0–P5. P0 says inference is measurement-dependent; P4 separates causal roles from mechanistic organization.
- Sharkey et al. (2025) list open problems, including what a feature or mechanism is and how to validate explanations.

The notes identify four notions of "good explanation" that are rarely reconciled: causal-counterfactual fidelity, coverage, parsimony, and epistemic or pragmatic virtues. Verification needs the first to be worst-case and the third to be the length of a checkable artefact.

### B.2 Program representations and extraction

**Languages and compilers.** The RASP family (A.15) runs from RASP itself (Weiss et al., 2021), which predicts layer and head budgets for histograms, sorting and Dyck (attention-pattern resemblance recalled), to Tracr (Lindner et al., 2023), which compiles via an intermediate "craft" representation and includes an experiment that compresses compiled models with a learned projection to induce superposition (recalled). Tracr models differ markedly from trained ones: "most of their weights and activations are zero, none of their features are in superposition" (Gupta et al., 2024). The remaining entries:

- RASP-L (Zhou et al., 2024a) states the RASP-Generalization Conjecture: transformers tend to learn a length-generalizing solution if a short RASP-L program works for all lengths. Using it gave the first strong length generalization on parity and addition for transformers trained from scratch, and the authors report that a min-degree-interpolator model mispredicts out-of-distribution behaviour.
- B-RASP (Yang, Chiang & Angluin, 2024) is the first exact two-way correspondence. C-RASP (Yang & Chiang, 2024) is the first RASP variant that provably compiles into softmax transformers with no restriction on input length, improving the earlier lower bound FOC[+;MOD]. Yang, Cadilhac & Chiang (2025) show depth-preserving equivalence and a strict depth hierarchy that also holds with RoPE and ALiBi and predicts the depth NoPE transformers need to length-generalize.
- A 2026 preprint (arXiv:2602.16473; title not retrieved) reportedly proves that checking whether a C-RASP program's language is nonempty is undecidable (secondary).
- ALTA (Shaw et al., 2025) adds loops for Universal Transformers. It gives length-invariant parity and addition and a shift-reduce parser for SCAN, uses execution traces as intermediate supervision, and defines when a program is *minimal* with respect to a training set; a non-minimal program leaves compiled parameters under-determined by the data.
- InterpBench (Gupta et al., 2024) contains 86 semi-synthetic transformers: 85 from SIIT applied to Tracr circuits (59 from TracrBench) plus one GPT-2-style model with a simplified IOI circuit. SIIT weights are much closer to natural ones, and SIIT yields the intended circuits even when IIT does not.
- TracrBench (Thurnherr & Scheurer, 2024) has 121 RASP programs; GPT-4-turbo (20-shot, best of 5) implemented only 57 of 101 test programs correctly, and LLMs are notably weaker at RASP than at Python.
- Hand-built looped transformers can emulate a basic instruction-set computer (Giannou et al., 2023).

**Weight-space programming (late 2026, mostly secondary).**

- A November 2026 blog post from MIT CSAIL introduced "weight-space programming": an LLM writes network weights directly from a specification, with no gradient descent (Takehi et al., 2026). Headline numbers conflict across secondary sources, including a Breakout score of about 517 against 15–25 for PPO and a MATH-500 improvement after editing a tiny fraction of weights.
- A replication (Goworek et al., 2026) reports that two AI agents independently translated a Breakout MLP (600–32–32–6, tanh) into Python. Both programs chose the network's move in 100% of 49,189 tested states and averaged 502.9 points over 1,000 games, as the network does. Earlier models could write the policy as Python a generation before they could write it as weights, and open-weight models are "not there yet". The network was LLM-written, and a summary says it essentially predicts the ball's landing position.
- Spec2Weights (Bhattacharjee et al., 2026) reportedly certifies 12 of 15 LLM-written small networks as exact in float32 using dynamic programming, SMT and induction; the dates and numbers are uncertain.
- A skeptical preprint (*Can an LLM actually reason about weights?*, 2026) argues these reports need careful evaluation.

**Decompilers.**

- Thurnherr & Riesen (2024) train a transformer on random compilable RASP programs and their Tracr weights. It reproduces over 30% of test programs exactly, and over 70% of its outputs are functionally equivalent; a related LessWrong write-up reports 73%.
- Huang et al. (2026, ICML) reparameterize GPT-2-style transformers into D-RASP programs that exactly preserve input–output behaviour under LayerNorm linearization but are exponentially large, then prune causally unnecessary steps. On small transformers trained on algorithmic and formal-language tasks, length-generalizing models often implement simple discrete RASP algorithms. Per-task success rates could not be retrieved.
- No decompiler has been applied to a pretrained language model.

**Interpretable by construction.**

- Learning Transformer Programs (Friedman, Wettig & Chen, 2023) constrain a transformer so that every parameter setting is a discrete program, mapped deterministically to Python. Tasks include in-context learning, sorting, Dyck, text classification and named-entity recognition, with performance on par with standard transformers of comparable size; the Python can be debugged with standard tools.
- Adaptive Transformer Programs (2025) improve the conversion with smoothing and uncertainty-aware attention (authors and numbers not retrieved).
- Weight-sparse transformers (Gao et al., 2026) are trained on Python code with the sparsest models at about 1 in 1,000 nonzero weights. Per-task circuits are roughly 16 times smaller at matched loss, and capability and interpretability trade off along a Pareto frontier. Analysed circuits include closing a string with the matching quote type, tracking bracket-nesting depth (detect open brackets, sum via an attention head, threshold) and tracking variable types (mechanism details secondary). Preliminary "bridges" map between sparse and dense activations.
- A 2026 follow-up reports that 17–35% of nonzero weights in sparse transformers are individually interpretable, against 5–9% in dense models (*Parameters in weight-sparse transformers*, 2026).
- Kolmogorov–Arnold networks can be "symbolified" into closed-form formulas for small regression problems (Liu et al., 2025).

**What programs transformers can express and learn.** Appendix A.17 lists the main theorems. The notes' synthesis: learned transformer programs for sequential tasks are typically constant- or log-depth parallel algorithms (prefix sums, counts, Krohn–Rhodes cascades, select–aggregate lookups) rather than recurrent state updates. They are frequently correct only within the training length, so a decompiled program must be checked against the network, not against the task specification. Supporting results include the Chomsky-hierarchy benchmark (Delétang et al., 2023), simplicity bias toward low-sensitivity sparse Boolean functions (Bhattamishra et al., 2023), the formal-language survey (Strobl et al., 2024), limit transformers (Huang et al., 2025; a 2026 follow-up notes that no quantitative sample-size bounds were given) and Turing completeness with chain-of-thought (Jiang et al., 2026).

**Automata and rule extraction.**

- First generation: rule extraction surveys (Andrews et al., 1995; Jacobsson, 2005) and state-space quantization into DFAs, which sometimes generalize better than the source network (Omlin & Giles, 1996).
- Query-based extraction: L* with the RNN as membership oracle and abstraction refinement as the equivalence oracle (Weiss et al., 2018). It also exposed networks that had not learned the intended language despite high test accuracy.
- Weighted extensions: spectral learning of weighted automata (Ayache et al., 2018) and regression-based equivalence queries (Okudono et al., 2020).
- Transformers: Moore-machine extraction in which, once a transformer has generalized, the automaton's states appear as directions in the output layer (Adriaensen & Maene, 2024); and DFAs from encoder-only transformers via a continuous-state automaton abstraction (Zhang, Wei & Sun, 2024).
- Scope: extraction scales with the target automaton's size, not the network's, and produces behavioural models whose mechanistic alignment still has to be tested.

**Program synthesis and agents.**

- MIPS (Michaud et al., 2024) trains RNNs, simplifies them, extracts finite-state machines with an integer autoencoder that handles affinely deformed, sparsely populated hidden-state lattices, and applies Boolean or integer symbolic regression. It solved 32 of 62 tasks, including 13 that GPT-4 did not, while GPT-4 solved 30; the authors call it "a modest first step". A journal version appeared in *Entropy* (December 2024), although one search summary denied this.
- Symbolic distillation recovers force laws from graph networks (Cranmer et al., 2020).
- MAIA writes code for experiments, not programs that replicate the model (Shaham et al., 2024).
- HyVE (Khan et al., 2026) is a hypothesize–validate–explain agent evaluated on AgenticInterpBench (84 semi-synthetic circuits, 163 component annotations). It reaches up to 79% component-tag accuracy and 83% task accuracy and includes a case study on three-operand addition in Llama-3-8B. Failures concentrate in validation.
- A 2026 preprint warns that agents may recall published component roles instead of deriving them (*The story is not the science*, 2026).

**States and transitions as dynamics.**

- RNN dynamics: fixed and slow points found by minimizing $\|F(h)-h\|^2$, then linearized (Sussillo & Barak, 2013). Sentiment RNNs integrate evidence along a line attractor (Maheswaranathan et al., 2019a), and fixed-point topology is universal across architectures even where geometry differs (Maheswaranathan et al., 2019b).
- Computational mechanics: transformers trained on HMM data linearly embed belief states, including fractal mixed-state geometry (Shai et al., 2024). Attention implements a parallelizable, constrained belief update (Piotrowski et al., 2025). Transformers prefer factored representations when latent factors are independent and otherwise first learn a lossy factored one (Shai et al., 2026). Pretrained LLMs reportedly build causally relevant belief-state geometry in context (Balcells et al., 2026).
- World models: Othello-playing GPTs encode the board nonlinearly (Li et al., 2023) and linearly in a "mine/theirs" basis (Nanda, Lee & Wattenberg, 2023).
- Singular learning theory: programs correspond to singularities of an analytic loss (Clift, Murfet & Wallbridge, 2021), and functionally equivalent programs can have different local geometry that the Bayesian posterior distinguishes (Murfet & Troiani, 2025).

**Bottom line of the notes.** Every end-to-end extraction of an executable or formal program from a gradient-trained network concerns small task-specific models. The most complete executable decompilation reported involves an LLM-written network. The plausible next pipeline, never demonstrated end to end, has four stages:

1. sparsify or decompose the model;
2. choose a principled target language such as C-RASP or D-RASP;
3. decompile with an agent;
4. check the result formally against the network.

### B.3 Reverse-engineered case studies

**Toy and algorithmic models.**

- *Modular addition.* Nanda et al. (2023a) reverse-engineered the trigonometric "clock" algorithm in a one-layer transformer on $a+b \bmod 113$. They validated it with Fourier-space ablations and restricted and excluded loss, which split grokking into memorization, circuit formation and clean-up.
  - Zhong et al. (2023) show that small hyperparameter changes yield a different "pizza" algorithm or mixtures, so even this task has no unique learned program.
  - Gromov (2023) gives closed-form weights that trained networks approach.
  - Yip et al. (2024) explain the MLP step as numerical integration: each neuron computes one rectangle of a quadrature.
- *Finite-group composition.* Chughtai et al. (2023) propose composition via irreducible representations, with the irreps learned varying across seeds ("weak universality"). Stander et al. (2024) reproduce the setup for $S_5$ and $S_6$ and "completely reverse-engineer the most common mechanism" via coset circuits, adding that it is "incredibly difficult to … be confident about one's conclusions". Wu et al. (2025a) unify both and verify the result with formal bounds (B.5).
- *Induction and copying.* Elhage et al. (2021) give complete weight-level accounts of zero-, one- and two-layer attention-only transformers. Olsson et al. (2022) give six lines of evidence that induction heads drive most in-context learning. In Redwood's causal scrubbing of a two-layer model, the naive induction hypothesis recovered only about 35% of loss when all query, key and value inputs were scrubbed, while the value-path sub-hypothesis reached about 90%; a secondary source reports a refined hypothesis at 86%.
- *Parenthesis balance.* High-level claims recovered 88–93% of loss. A more specific hypothesis recovered about 80% but yielded a loss worse than a constant model, which shows that "% recovered" can mislead.
- *Addition.* A one-layer model splits $n$-digit addition into parallel digit streams but misses cascading carries (Quirke & Barez, 2024). A follow-up describes an algorithm with cascade subtasks at 99.999% accuracy in small models, which is task accuracy, not an explanation-fidelity score (Quirke, Neo & Barez, 2024).
- *Board games.* OthelloGPT encodes the board linearly (Nanda, Lee & Wattenberg, 2023) but computes it with a bag of local heuristics: rule neurons classify legality-relevant configurations with F1 above 0.99 and do not generalize to board translations (*OthelloGPT learned a bag of heuristics*, 2024). Chess-PGN models encode the board and player skill linearly (Karvonen, 2024).
- *Mazes, trees and counting.* Maze transformers have adjacency heads (Ivanitskiy et al., 2023) and causal world models (Spies et al., 2024). A tree path-finding transformer implements backward chaining with deduction heads (Brinkmann et al., 2024). Counting algorithms depend on architecture (Behrens et al., 2024).
- *A small domain model.* A 2026 paper claims a complete mechanistic analysis of a 1.3M-parameter Particle Transformer jet tagger (*Dissecting jet-tagger*, 2026); this could be checked only at abstract level.

**Pretrained language models.**

- *IOI in GPT-2 small* (Wang et al., 2023). The circuit has 26 heads in 7 classes. Faithfulness: the model's mean logit difference is 3.56 and the circuit's is 0.46 lower (about 87%). Completeness fails: adversarial knockout sets make circuit and model differ by up to 3.09.
- *IOI follow-ups.* The IOI components are reused for a colored-objects task (Merullo et al., 2024). The algorithms recur across Pythia sizes and checkpoints even as the heads that implement them change (Tigges et al., 2024). The circuit behaves in unexpected but reusable ways off-template (Nainani et al., 2024).
- *Greater-than* (Hanna, Liu & Variengien, 2023). Heads move the year digits and MLPs 8–11 compute the comparison; patching all non-circuit edges leaves performance essentially unchanged. The exact percentage could not be retrieved.
- *Docstring* (Heimersheim & Janiak, 2023). The circuit later passes a minimality test (Shi et al., 2024).
- *Copy suppression* (McDougall et al., 2024). Head L10H7 is explained to at least 76.9% of its impact on the full training distribution, and copy suppression explains 39% of self-repair in a narrow task.
- *Successor heads* recur from about 31M to 12B parameters (Gould et al., 2024).
- *Binding.* Models use additive binding-ID vectors (Feng & Steinhardt, 2024). Entity-tracking circuits persist through fine-tuning (Prakash et al., 2024), and belief tracking uses a "lookback" mechanism (Prakash et al., 2025).
- *Arithmetic.*
  - LLMs compute arithmetic with a bag of heuristics implemented by single MLP neurons; errors come from under-promotion of the right answer (Nikankin et al., 2025).
  - Numbers are represented with Fourier features (Zhou et al., 2024b) and on generalized helices used in a clock-like way (Kantamneni & Tegmark, 2025).
  - Claude 3.5 Haiku adds with a low-precision magnitude path plus a lookup-table path, and its verbal account of how it adds does not match this mechanism (Lindsey et al., 2025).
- *Factual recall.* Neuron-level decomposition failed; lookup behaves like a distributed hash table (Nanda et al., 2023b).
- *Scale.* Circuit explanations in Chinchilla-70B held only partially under distribution shift (Lieberum et al., 2023).
- *Feature-level circuits.* Sparse feature circuits are more interpretable and faithful than neuron circuits at equal size (Marks et al., 2025a). Attribution graphs over CLT features (Ameisen et al., 2025; Lindsey et al., 2025) cover two-hop recall, rhyme planning, multilingual features, addition, diagnosis, hallucination, refusals, jailbreaks and chain-of-thought faithfulness. The authors stress that graphs are hypotheses about a replacement model, that attention formation is untraced, and that global circuits are harder to read than per-prompt graphs.
- *Geometry.*
  - Line breaking in Claude 3.5 Haiku uses curved count manifolds, rotations by attention heads and an orthogonal arrangement that makes the decision linear. This was validated by interventions and "visual illusions" that hijack the counter (Gurnee et al., 2026).
  - A 2026 study reports linear, additive number representations for comparison in Qwen2.5-7B (*When models don't manipulate manifolds*, 2026).
  - Days and months are encoded as circles (Engels et al., 2025a).

**Planning and learned optimization.**

- *Sokoban.* A DRC agent benefits from extra thinking time and "paces" to buy computation (Taufeeque et al., 2024). Its plan is stored in path channels, initialized at boxes, agent and targets, and extended forward from boxes and backward from goals by convolutional kernels. Negative values implement backtracking, and plan value emerges as an equilibrium (Taufeeque et al., 2026). Concept probes show plans refined over internal ticks (Bush et al., 2025).
- *Chess.* In Leela Chess Zero, the square of the move two turns ahead is unusually causally important, heads move information along the line of play, and a bilinear probe predicts that move with 92% accuracy where a single best line exists (Jenner et al., 2024). The look-ahead is context-dependent (Cruz, 2025). AlphaZero's human concepts are linearly decodable (McGrath et al., 2022).
- *Mazes.* A maze policy has retargetable cheese-location channels (Mini et al., 2023).
- *In-context optimization.* Linear self-attention converges to one gradient-descent step per layer (von Oswald et al., 2023a). Autoregressive transformers implement a two-stage mesa-optimizer (von Oswald et al., 2023b). Related work asks which learning algorithm in-context learning implements (Akyürek et al., 2023).
- *LLM planning.* Latent planning grows with scale in Qwen-3: features for the planned word cause "an" rather than "a", while backward planning lags (Hanna & Ameisen, 2026).

**Automated circuit discovery.**

- ACDC rediscovers known circuits (Conmy et al., 2023; "68 of 32,000 edges" recalled). Attribution patching matches it far more cheaply (Syed, Rager & Conmy, 2023), and integrated gradients improves faithfulness (Hanna, Pezzelle & Belinkov, 2024).
- On InterpBench, ACDC beats subnetwork probing and is statistically indistinguishable from EAP-IG (Gupta et al., 2024). On MIB, attribution and mask-optimization methods lead (Mueller et al., 2025).
- Faithfulness metrics are not robust to methodological choices (Miller, Chughtai & Saunders, 2024).
- These methods localize; they do not assign algorithmic roles.

**Universality and completeness.** The record supports weak universality: motifs and algorithm families recur while implementations differ. About 1–5% of GPT-2 neurons are universal across seeds (Gurnee et al., 2024; recalled). No explanation of a nontrivial pretrained-LM behaviour reports more than 95% of loss explained, and metrics differ across studies.

### B.4 Superposition and decomposition

**Theory.**

- Toy models show phase diagrams over sparsity and importance and polytope geometries (Elhage et al., 2022). Capacity allocation gives important features their own dimensions (Scherlis et al., 2022). The linear representation hypothesis is formalized with a causal inner product (Park, Choe & Veitch, 2024). Spectral analysis of $WW^\top$ classifies the geometries that form when capacity saturates (Ivanov et al., 2026).
- The computation-in-superposition bounds and toy-model disputes are summarized in A.16.
- RNNs store positions in non-linear "onion" representations (Csordás et al., 2024). SAEs spend latents tiling feature manifolds (Michaud, Gorton & McGrath, 2025).
- A post on "circuits in superposition", which emulates many small circuits in one network, could not be located (Appendix F).

**Activation-space dictionaries.**

- SAEs on a one-layer model's MLP yield more monosemantic features that split as the dictionary grows (Bricken et al., 2023). SAE features are more interpretable than neurons, PCA or ICA directions (Cunningham et al., 2024). Dictionaries scaled to 34M latents on Claude 3 Sonnet with safety-relevant features (Templeton et al., 2024) and to 16M latents on GPT-4 with TopK (Gao et al., 2025).
- End-to-end SAEs preserve downstream KL divergence (Braun et al., 2024). Transcoders (Dunefsky, Chlenski & Nanda, 2024) beat SAEs on interpretability (Paulo, Shabalin & Belrose, 2025). Jacobian SAEs sparsify computation (Farnik et al., 2025).
- Crosscoders capture cross-layer features and enable model diffing (Lindsey et al., 2024). CLTs yield replacement models with stated limitations: QK circuits are unexplained, reconstruction is incomplete, feature generality falls with size, and global weights ignore attention (Ameisen et al., 2025). Follow-ups trace attention through QK interactions and report attention superposition (Kamath et al., 2025).
- Gemma Scope 2 (Google DeepMind, 2025) ships SAEs, skip-transcoders and CLTs for every layer of every Gemma 3 model (270M–27B), with Matryoshka training (Bussmann et al., 2025).

**Pathologies.**

- About half of the SAE error vector, and over 90% of its norm, is linearly predictable from the input (Engels et al., 2025b).
- Absorption appears in every LLM SAE tested (Chanin et al., 2025).
- For a 131K-latent SAE on a Llama 3 8B MLP, only about 30% of features are shared across seeds, and ReLU/L1 SAEs are more stable than TopK (Paulo & Belrose, 2026). No dictionary size is canonical (Leask et al., 2025), and each SAE architecture implicitly assumes a concept geometry (Hindupur et al., 2025).
- SAEs on random transformers are about as interpretable as on trained ones (Heap et al., 2025).
- Korznikov et al. (2026) report that frozen random baselines roughly match trained SAEs on interpretability (0.87 vs 0.90), sparse probing (0.69 vs 0.72) and causal editing (0.73 vs 0.72), and that SAEs recover only about 9% of ground-truth features on synthetic data despite 71% explained variance. A rebuttal argues the synthetic data are unrealistically dense.
- Across 13 open transcoders, many late-layer features align with single neurons, and only those features are seed-stable and match the MLP Jacobian (*Many transcoder features are neurons in disguise*, 2026).
- A post argues that the CLT objective incentivizes unfaithful circuits (*CLTs incentivized to learn unfaithful circuits*, 2025).
- Downstream usefulness:
  - SAE probes underperformed linear probes at detecting harmful intent out of distribution, and the GDM team deprioritized SAE research (Smith et al., 2025).
  - SAE probes do not consistently beat baselines across many datasets and four hard regimes (Kantamneni et al., 2025).
  - SAEs lose to simple baselines on concept detection and steering (Wu et al., 2025b).
  - Proxy metrics do not predict practical value (Karvonen et al., 2025).

**Parameter space.**

- Degeneracy in the loss landscape motivates an interaction basis (Bushnaq et al., 2024a). The local interaction basis works in toy models but not in language models (Bushnaq et al., 2024b).
- APD recovers ground-truth mechanisms in toy models, including superposition, compressed computation and cross-layer circuits (Braun et al., 2025). SPD is more scalable and robust to hyperparameters (Bushnaq, Braun & Sharkey, 2025).
- VPD (Bushnaq et al., 2026; 124 pages) decomposes about 28M non-embedding parameters of a 67M-parameter, four-layer Pile model. Attention subcomponents usually span several heads, and the paper reports circuit analysis and parameter editing. A secondary source reports 38,912 rank-one subcomponents.
  - A Goodfire exploration reports that scaling one German-related subcomponent degrades German while sparing other languages.
  - An unreviewed repository claims a training-free SVD plus orthogonal-matching-pursuit baseline Pareto-dominates VPD on 18 of 24 matrices.
- Bilinear MLPs allow interpretation from weights alone (Pearce et al., 2025); a NeurIPS 2026 reproduction attributes their structure mainly to weight decay.

**The atoms of a learned program.** There are three candidate definitions: sparse latent variables, computation-aware dictionaries, and parameter components that minimize mechanistic description length. The 2026 landscape splits accordingly into activation-dictionary pragmatists, parameter-space formalists and builders of interpretable-by-construction models. Ladner & Althoff (2026) claim the first formal guarantees for interpretations of LLMs (B.5).

### B.5 Proofs, verification and heuristic arguments

**Compact proofs.**

- Gross et al. (2024, NeurIPS) bound the accuracy of 151 max-of-$K$ transformers, compare 102 proof strategies, validate transfer across random seeds and several values of $K$, and name "compounding structureless errors" as the main obstacle. The brute-force bound is $0.9992\pm0.0015$.
- Cubic proofs reportedly give about 94.1%, 91.4% and 88.4% for max-of-5, 10 and 20, running in under two minutes where brute force for max-of-20 would need about $2^{148}$ FLOPs. Other secondary figures conflict (Appendix F).
- Subcubic proofs rely on a rank-one approximation of EQKE; the closer EQKE is to rank one, the tighter the bound.
- Wu et al. (2025a, ICLR spotlight) unify the group-operation explanations into a verifier. On $S_5$ the bound is at least 95% for 45% of models, about three times faster than brute force; earlier explanations alone gave vacuous bounds.
- Yip et al. (2024) compress the MLP's quadrature into a bound computable in time linear in the parameter count (bound values not retrieved).
- Manning-Coe et al. (2026) derive proofs from sparse crosscoders; venue listings conflict.
- Gross's work involved machine-checked proofs in Coq; how much of the NeurIPS results was Coq-checked is unclear.

**ARC heuristic arguments.**

- Foundations: the presumption of independence (Christiano, Neyman & Xu, 2022), the law of iterated expectations for heuristic estimators (Christiano et al., 2024; five authors), surprise accounting (Hilton, 2024a), and the overall plan of low-probability estimation and mechanistic anomaly detection (Hilton, 2024b; Christiano, 2022).
- Low-probability estimation: for target tokens with probabilities of about $10^{-9}$ to $10^{-5}$, importance sampling beats activation extrapolation, and both beat naive sampling (Wu & Hilton, 2025).
- The no-coincidence principle (Neyman, 2025) conjectures that surprising regularities in reversible circuits have short, checkable reasons. Wide random networks are a weaker baseline because their output dependence is only polynomially small (Dunbar & Aaronson, 2025).
- The Matching Sampling Principle was introduced in a progress update (ARC, 2025). It reported mechanistic algorithms competing with sampling for a two-layer MLP with a trained second layer and for the volume of intersecting random halfspaces.
- Cumulant propagation beats Monte Carlo across seven orders of magnitude of FLOPs on 4-layer, width-256 ReLU MLPs (Robinson, Hilton & Christiano, 2026; Hilton, 2026).
- The current pipeline runs from mechanistic estimators to structure identification, with MAD optional; ARC admits it has no definition of "mechanistic" (Winer, 2026).
- Critiques: a former ARC researcher became "very skeptical" and names unexplained empirical regularities as a key obstacle (Matolcsi, 2025).

**Guaranteed Safe AI.**

- The framework has three parts: world model, safety specification and verifier (Dalrymple et al., 2024). Interpretability enters through the proposal to distil learned algorithms into verifiable code (Tegmark & Omohundro, 2023), with MIPS as the proof of concept.
- Critiques: proofs about the physical world concern only simplified representations (Dickson, 2024), and weights are intractable for formal tools (Hatfield-Dodds, 2024). A 2025 response defends the agenda (*In response to critiques of GSAI*, 2025).
- ARIA cancelled the original second technical area of Safeguarded AI as "part of a strategic pivot", broadened tooling toward cybersecurity, and davidad became Technical Advisor in April 2026 (ARIA, 2026). The £18m figure and the successor's identity come from third parties.

**Neural-network verification and hybrids.**

- $\alpha,\beta$-CROWN won VNN-COMP 2021–2025 and scales to convolutional networks with millions of parameters (*VNN-COMP 2025 report*, 2025).
- Hadad, Katz & Bassan (2026) discover circuits with provable guarantees over continuous input domains for vision models.
- Anani et al. (2026) certify circuits stable under bounded dataset edits at 99.9% confidence. Reported gains differ by version: up to 91% higher accuracy with 45% fewer neurons, or 56% and 80%.
- Ladner & Althoff (2026) show that semantically neutral input changes shift dominant features in GPT-2, Gemma 2 2B, Gemma 3 1B, Llama 3.2 1B and R1-Distill-Qwen 1.5B, and give reachability-based sound upper bounds on the faithfulness gap, with Lean formalizations.
- BlockCert (Andric, 2025) mechanizes a Lipschitz composition theorem in Lean 4 and instantiates it with empirical per-block bounds on TinyLlama-1.1B (perplexity within about $6\times10^{-5}$), GPT-2 small and Llama-3.2-3B.
- A 2026 preprint proves that no finite deterministic black-box test can certify that an edit removes one skill while preserving another, and certifies edits by bound propagation (*Certified mechanistic edits*, 2026).
- The common pattern is "Lean proves the glue, numerics supply the premises", so soundness depends on whether the premises are certified or measured.

### B.6 Safety applications and strategy

**Theories of change.**

- *Threat models.* Mesa-optimization and inner alignment are defined in Hubinger et al. (2019). Sleeper agents keep backdoors through SFT, RL and adversarial training, and adversarial training teaches better trigger recognition (Hubinger et al., 2024).
- *Interpretability's roles.* Nanda (2022) lists 19 theories of impact and later says auditing was undersold. Hubinger (2022) distinguishes best-case from worst-case and robust-to-training transparency. Wentworth (2022) proposes retargeting a general-purpose search, contested by Shah on the ground that heuristic-driven systems may have no retargetable search.
- *Formal ARC proposals.* MAD (Christiano, 2022), with its "diamond in a vault" example, is the clearest formal statement of checking whether the operating mechanism differs from the trusted one.
- *Lab visions.* Olah (2023) is optimistic but "extremely speculative". Segerie (2023) critiques most theories of impact, later conceding enumerative safety could be an endgame.
- *Safety cases.* Anthropic's ASL-4 sketch 1 is mechanistic interpretability validated by red–blue games, with "none of the sketches … fully succeeds" (Anthropic, 2024b).
- *Audit access.* Black-box access is insufficient for rigorous audits (Casper et al., 2024).
- *Lab framing, 2025.* GDM treats interpretability as an enabler (Shah et al., 2025). Amodei (2025) sets a 2027 goal of reliably detecting most model problems.

**Empirical evidence and debate.** These are tabulated in Appendix D.

## C. Catalogue of reverse-engineered learned algorithms

"Fidelity" numbers use different metrics and ablation schemes and are not directly comparable (Miller, Chughtai & Saunders, 2024). Entries resting only on abstracts or secondary sources are marked in the caveats column.

| # | Model and task | Algorithm found | Validation | Fidelity or completeness | Caveats | Sources |
|:--|:--------------|:-----------------|:-------------|:---------------|:--------------|:--------------|
| 1 | One-layer transformer, $a+b \bmod 113$ | Fourier "clock": embed inputs as sines and cosines at a few key frequencies, compose with trigonometric identities, read out logits $\propto\cos(w(a+b-c))$ | Fourier-space ablations; restricted and excluded loss; grokking phases | Near-complete for the embedding and attention path | MLP multiplication partly a black box until Yip et al.; "pizza" alternative and mixtures | Nanda et al., 2023a; Zhong et al., 2023 |
| 2 | Two-layer MLP, modular arithmetic | Closed-form periodic weights that trained networks approach | Analytic solution | Existence result | Not a decompilation | Gromov, 2023 |
| 3 | One-layer "pizza" transformer, modular addition | MLP computes a quadrature; each neuron is one rectangle under a trigonometric integral | Compression into a bound computable in time linear in parameters | Non-vacuous bound claimed (values not retrieved) | First compression of a nonlinear feature map | Yip et al., 2024 |
| 4 | One-hidden-layer MLPs, composition in $S_5$ and $S_6$ | Irreducible representations, then coset circuits, then a unified account | Group Fourier analysis; causal interventions; formal verifier | Accuracy bound of at least 95% for 45% of $S_5$ models; earlier explanations gave vacuous bounds | Seed-dependent irreps; explanation revised twice | Chughtai et al., 2023; Stander et al., 2024; Wu et al., 2025a |
| 5 | One-layer attention-only, max-of-$K$ | Attention selects the maximum token | 151 models, 102 proof strategies | Proved accuracy lower bounds; length–tightness trade-off | Tiny model | Gross et al., 2024 |
| 6 | Two-layer attention-only, induction | Previous-token head plus induction head via K-composition | Weight analysis; causal scrubbing | Naive hypothesis 35% of loss recovered; value path about 90%; refined about 86% (secondary) | Simple story incomplete | Elhage et al., 2021; Olsson et al., 2022; Chan et al., 2022 |
| 7 | Small transformer, balanced parentheses | Counting and position checks | Causal scrubbing | 88–93% for high-level claims; most specific hypothesis about 80% yet worse than a constant model | Shows "% recovered" can mislead | Chan et al., 2022 |
| 8 | Two-layer transformers, bounded Dyck | Many structurally different solutions | Theory and experiments | Not applicable | Myopic, per-component interpretation misleads | Wen et al., 2023 |
| 9 | Small transformers, $n$-digit addition and subtraction | Parallel digit streams plus cascading-carry subtasks | Ablations; attention analysis | 99.999% task accuracy of models (not an explanation score) | First version missed cascading carries | Quirke & Barez, 2024; Quirke, Neo & Barez, 2024 |
| 10 | OthelloGPT (8 layers) | Linear "mine/theirs" board state plus a bag of local heuristics | Probes; interventions; neuron rules | Rule neurons F1 above 0.99 | No compact algorithm found | Li et al., 2023; Nanda, Lee & Wattenberg, 2023; *OthelloGPT learned a bag of heuristics*, 2024 |
| 11 | Tree path-finding transformer | Backward chaining with "deduction heads", register-like tokens | Patching; probes | Not quantified | Synthetic task | Brinkmann et al., 2024 |
| 12 | Small transformers, counting | Relation-based or inventory-based, depending on architecture | Mechanistic analysis | Not quantified | Non-unique | Behrens et al., 2024 |
| 13 | GPT-2 small, indirect-object identification | 26 heads in 7 functional classes | Path patching; mean-ablation knockouts | Faithfulness about 87% (3.10 of 3.56 logit difference); adversarial completeness gap up to 3.09 | Template-bound; metric-sensitive | Wang et al., 2023 |
| 14 | GPT-2 small, greater-than | Heads move year digits; MLPs 8–11 compute the comparison | Path patching | Non-circuit patching leaves performance essentially unchanged | Exact percentage not retrieved | Hanna, Liu & Variengien, 2023 |
| 15 | GPT-2 small, head L10H7 | Copy suppression | Weight-based analysis; ablations on OpenWebText | At least 76.9% of the head's impact on the training distribution; 39% of self-repair | Activation conditions not fully explained | McDougall et al., 2024 |
| 16 | Four-layer attention-only, docstrings | Heads attend to signature arguments, track position, suppress duplicates | Patching; hypothesis tests | Passes minimality | Small model | Heimersheim & Janiak, 2023; Shi et al., 2024 |
| 17 | Models from 31M to 12B parameters, successor heads | Increment ordinal tokens using mod-10 features | Cross-model comparison | Recurs across scale | Single motif | Gould et al., 2024 |
| 18 | LLaMA and Pythia, entity binding | Binding-ID vectors; "lookback" pointers | Causal swaps | Not quantified | Abstract mechanism, not a full circuit | Feng & Steinhardt, 2024; Prakash et al., 2024; Prakash et al., 2025 |
| 19 | GPT-J, Pythia, Llama, arithmetic | Fourier or helical number codes feeding many heuristic neurons | Causal patching; neuron ablation | "Most" behaviour explained | Heuristics, not an algorithm | Zhou et al., 2024b; Kantamneni & Tegmark, 2025; Nikankin et al., 2025 |
| 20 | Pythia-2.8B, factual recall | None found; distributed lookup | Neuron-level analysis | Negative result | Treat lookups as black boxes | Nanda et al., 2023b |
| 21 | Chinchilla-70B, multiple choice | "Correct letter" heads and features | Patching | Partial generalization under shift | Mixed result | Lieberum et al., 2023 |
| 22 | Claude 3.5 Haiku, many behaviours | Attribution graphs: two-hop recall, rhyme planning, addition, refusals | Interventions on a replacement model | Per prompt; error nodes; attention formation untraced; satisfying for a minority of prompts | Hypotheses about a lossy replacement | Ameisen et al., 2025; Lindsey et al., 2025 |
| 23 | Claude 3.5 Haiku, line breaking | Curved count manifolds; rotation by attention heads; linear decision boundary | Interventions; adversarial "visual illusions" | Qualitatively comprehensive; no percentage seen | One behaviour; abstract-level for numbers | Gurnee et al., 2026 |
| 24 | Qwen2.5-7B, numeric comparison | Linear number representations combined additively | Causal tests | Not retrieved | Abstract only | *When models don't manipulate manifolds*, 2026 |
| 25 | Qwen-3 0.6B–14B, a/an and rhymes | Features for a planned word cause earlier tokens | Causal interventions | Scale-dependent | Short planning horizon | Hanna & Ameisen, 2026 |
| 26 | Sokoban DRC recurrent agent | Path channels; plan-extension kernels; backtracking by negative values; bidirectional-search-like | Channel interventions; kernel analysis | Not retrieved | Small convolutional agent | Taufeeque et al., 2024; Taufeeque et al., 2026; Bush et al., 2025 |
| 27 | Leela Chess Zero | Two-move look-ahead via routing between future-move squares | Activation patching; probes | Bilinear probe 92% | Context-dependent; no full search | Jenner et al., 2024; Cruz, 2025 |
| 28 | Procgen maze policy | Retargetable cheese-location channels | Channel edits | Not quantified | No decompiled search | Mini et al., 2023 |
| 29 | Linear-attention transformers, in-context regression | One gradient-descent step per layer; two-stage mesa-optimizer | Weight match to construction | Near exact | Synthetic, purpose-built | von Oswald et al., 2023a; von Oswald et al., 2023b |
| 30 | Small RNNs, 62 algorithmic tasks | Finite-state machine plus symbolic regression into code | Program equivalence on task | 32 of 62 tasks solved | Needs discrete lattice state | Michaud et al., 2024 |
| 31 | RNNs on regular languages | DFAs via L* | Equivalence queries; counterexamples | Exact for small DFAs | Behavioural model | Weiss et al., 2018 |
| 32 | Transformers on regular languages | Moore machines; states as output-layer directions | L* with counterexamples | Not quantified | Small languages | Adriaensen & Maene, 2024 |
| 33 | Small length-generalizing transformers | Short D-RASP programs | Exact reparameterization, then causal pruning | Exact under linearized LayerNorm; per-task rates not retrieved | Small models; abstract-level | Huang et al., 2026 |
| 34 | Tracr-compiled transformers | RASP recovered by a learned decompiler | Functional equivalence | Over 30% exact; over 70% functionally equivalent | Compiled, not trained | Thurnherr & Riesen, 2024 |
| 35 | Transformers on HMM data | Belief-state geometry; constrained belief updates; factored representations | Linear regression; attention analysis | Not applicable | Describes what is computed more than how | Shai et al., 2024; Piotrowski et al., 2025; Shai et al., 2026 |
| 36 | Sentiment RNNs | Line-attractor evidence integration | Fixed-point analysis | Not applicable | Continuous state | Maheswaranathan et al., 2019a |
| 37 | Weight-sparse transformers on Python | Quote-type closing; bracket depth; variable types | Pruning plus ablation | Circuits about 16 times smaller; not fully faithful by causal-scrubbing standards | New models, not existing ones | Gao et al., 2026 |
| 38 | Four-layer, 67M-parameter Pile model | Rank-one parameter subcomponents, including multi-head attention mechanisms | Adversarial ablation; hand edits | Quantitative results not retrieved | Single small model; abstract-level | Bushnaq et al., 2026 |
| 39 | LLM-written Breakout MLP (600–32–32–6) | Python policy written by agents | Action agreement | 100% on 49,189 states | Network not gradient-trained | Goworek et al., 2026 |
| 40 | Particle Transformer jet tagger (1.3M parameters) | Physics-meaningful classification circuit | Not checked | Claimed complete | Abstract only | *Dissecting jet-tagger*, 2026 |

Table: Catalogue of reverse-engineered learned algorithms.

**Patterns in the catalogue.**

- *Tractable classes*, roughly in order of how close we get to full decompilation: algebraic algorithms with symmetry (rows 1–5); token routing and copying motifs (6, 13–17); low-dimensional continuous computation (19, 23); spatial planning in small recurrent agents (26–28); and narrow multi-step routing in production LLMs (22, 25).
- *Intractable so far*: memorized knowledge (20); "bag-of-heuristics" computation (10, 19), whose explanation grows with the number of special cases so that the program is not shorter than the network; attention-pattern formation at scale (22); long-horizon reasoning and search in LLMs; and any whole-model decompilation of a dense model above roughly 10M parameters.
- *Revisions are common.* Rows 1, 4, 6 and 9 were each revised or contested after a first "complete" account, so agreement among independent analyses should be required before a decompilation is treated as settled.

## D. Safety use cases, empirical evidence and the 2025–2026 strategy debate

### D.1 A ladder of theories of change

The safety theories of change for interpretability form a ladder, ordered by how much program-level understanding each requires. The user's target, checking whether a program known to produce misaligned behaviour is being run, sits at rungs 2–3.

| Rung | What it requires | Representative proposals | Status, December 2026 |
|:--|:-----------------------|:--------------------|:-------------------------|
| 1. Concept or representation monitoring | A direction or feature that tracks a concept (deception, evaluation awareness, concealment) | Probes; SAE features; activation oracles; natural-language autoencoders | Works on model organisms and in production audits; evadable under optimization; non-mechanistic verbalizers can confabulate |
| 2. Mechanism distinction (MAD) | A trusted explanation of normal behaviour, not necessarily human-readable | Christiano, 2022; Hilton, 2024b | Weak detectors in practice; worst-case impossibility for arbitrary circuits under obfuscation (A.12) |
| 3. Program-presence check | A candidate misaligned program, a constrained map class, a local abstraction test (A.18) | Implicit in Hubinger, 2022 and ASL-4 sketch 1 | Not demonstrated on any model |
| 4. Enumerative safety or full audit | Coverage of all mechanisms | Olah, 2023; critiqued by Segerie, 2023; Anthropic, 2024b | No safety-case sketch claims success |
| 5. Retargeting the search | A localizable general-purpose search with a goal slot, and the ability to edit it | Wentworth, 2022 | Search found only in small agents (C, rows 26–29) |

Table: Theories of change ordered by required understanding.

Two requirements from Hubinger (2022) make rungs 3–4 hard. *Worst-case* transparency must quantify over the whole model ("is this anywhere?"), whereas most tools are best-case. *Robust-to-training* transparency must keep working if the model is trained against the tool's output.

### D.2 Empirical tests of white-box detection

| Study | Setting | White-box method | Result | Lesson |
|:----------|:----------------|:-------------|:---------------------|:----------------|
| Anthropic, 2024a | Sleeper-agent models | Linear "defection probes" from generic contrast pairs | AUROC above 0.99 without trigger knowledge (one secondary source gives 99.3%) | Works for inserted backdoors; transfer to natural deception open |
| Goldowsky-Dill et al., 2025 | Llama-3.3-70B, strategic deception | Linear probes | AUROC 0.964 (role-play) to 0.999 (insider-trading report); 0.983 sandbagging | Authors: "insufficient as a robust defence" |
| Bailey et al., 2026 | Latent-space defences | Probes, SAEs, OOD detectors under attack | Probe recall cut from 100% to 0% at a 90% jailbreak rate; "obfuscation tax" on complex tasks | Not robust to optimization pressure |
| Casper et al., 2023 | 12 trojans in image classifiers | 16 attribution methods; 7 feature-synthesis methods | Attribution methods "regularly fail"; robust feature-level adversaries best | Early negative benchmark |
| Mallen et al., 2023 | "Quirky" LMs | Mechanistic anomaly detection | AUROC 0.95 (an earlier version reported above 0.99) | Headline number changed between versions |
| Johnston et al., 2025 | Quirky LMs | MAD detectors | Performance varies across models; "weak detectors" | Reliability in realistic settings open |
| EleutherAI, n.d. (MAD research updates) | Quirky datasets, Llama 3.1 8B | Attribution-patching, normalizing-flow and SAE detectors | Mechanistic detectors did not consistently beat activation baselines; poor on non-arithmetic datasets; batch detection better | "Discouraging" for mechanistic MAD |
| Marks et al., 2025b | Model with a hidden reward-model-sycophancy objective | SAEs, data search, black-box probing | 3 of 4 blinded teams found the objective; the black-box-only team failed; SAE features lit up on incriminating training documents | Possibly "unrealistically easy" with data access |
| Anthropic, 2025a | Same game, investigator agents | Agent with interpretability tools | About 13% alone; about 42% aggregating many agents | Agents fixate on early hypotheses |
| UK AISI et al., 2025 | 5 models, some sandbagging | Probes; fine-tuning access | Black-box could not reliably discriminate; with probes 1 of 5 correct, with fine-tuning 2 of 5 (summary) | White-box "significantly more promising" but needs deep access |
| Sheshadri et al., 2026 | 56 Llama-3.3-70B targets, 14 hidden behaviours, 13 tool configurations | Black-box, white-box and scaffolded tools for an agent | Scaffolded black-box best overall; white-box complements prompting on some targets; "tool-to-agent gap" | Standalone tool quality does not transfer to agents |
| Szablewski et al., 2026 | 54 organisms on OLMo2-1B and gemma-3-1b-it | Activation oracles, steering, logit lens, SAEs | Success varies with training method at matched behaviour; integrated training made quirks less interpretable | Model organisms are "doubtful proxies" |
| Smith et al., 2025; Kantamneni et al., 2025; Wu et al., 2025b | Downstream tasks | SAEs versus baselines | SAE probes lose to linear probes on OOD harmful-intent detection; no consistent wins across hard regimes; SAEs lose to simple steering baselines | Decomposition does not beat simple baselines |
| Korznikov et al., 2026 | Synthetic and real activations | SAEs versus random baselines | Near-parity on interpretability, probing and editing; about 9% recovery of true features | Contested by a rebuttal |
| Minder et al., 2025 | Gemma-2-2B chat tuning | Crosscoders with latent scaling, BatchTopK | Recover causally effective chat-specific latents (refusal, false information) | Model diffing as an auditing primitive |
| Anthropic, 2025b; 2025c | Claude Sonnet 4.5 and Opus 4.5 audits | Inhibiting evaluation-awareness representations | Mitigations "partially, though not entirely, effective"; a secondary source reports misalignment rising from 0% to 8% when the vector is subtracted | First production use of mechanistic tools |
| Anthropic, 2026a; 2026d | Opus 4.6 audit; natural-language autoencoders | Verbalizer and reconstructor of activations | Unverbalized evaluation awareness in 16% of destructive-coding transcripts, 26% of SWE-bench Verified problems, under 1% of opted-in claude.ai transcripts; without NLAs an auditor succeeded under 3% of the time in a game | No ground truth; the explainer is itself a black box |
| Anthropic, 2026b; 2026c | Mythos Preview and Mythos 5 cards | SAE-feature monitoring of RL transcripts | Concealment and manipulation features active while chain-of-thought looked clean; evaluation awareness in about 29% of audit transcripts (both secondary) | Non-mechanistic; may confabulate |

Table: Empirical tests of white-box detection of misaligned behaviour.

Across these results, every success is representation-level: a probe, feature or verbalized activation that correlates with a concept. None is program-level, of the form "algorithm $P$ with goal slot $G$ is executing". White-box methods help most when they reveal information outside the behavioural channel: training-data provenance, unverbalized beliefs, or sandbagging that defeats behavioural tests. They lose to scaffolded black-box tools on broad agentic audits. Two validity threats undercut the evidence base. Model organisms may be unrealistically easy, and the ASL-4 sketch was criticized for resting on three organisms. Latent monitors are evadable under optimization.

### D.3 Detecting learned search and optimization

**Mechanistic evidence.**

- Learned look-ahead in Leela Chess Zero (Jenner et al., 2024; Cruz, 2025).
- Bidirectional plan propagation in a Sokoban RNN (Taufeeque et al., 2024; 2026; Bush et al., 2025).
- In-context gradient descent and mesa-optimization in toy transformers (von Oswald et al., 2023a; 2023b).
- Latent planning features that grow with scale (Hanna & Ameisen, 2026), and rhyme planning in Claude 3.5 Haiku (Lindsey et al., 2025; a secondary source says this appeared in about half of the poems examined).

**Formal definitions.** These are behavioural or interventional rather than weight-level:

- agents as systems that would adapt their policy if their actions influenced the world differently, discoverable from interventional data via mechanized causal graphs (Kenton et al., 2023);
- maximum-entropy goal-directedness (MacDermott et al., 2024);
- activation classifiers whose results are "not conclusive" (Xu & Rivera, 2024);
- the argument that goal-directedness cannot be measured objectively (Rajcic & Søgaard, 2025).

**Planning in LLMs, 2025–2026.**

- Criteria separating planning from improvisation (*Detecting and characterizing planning in language models*, 2025).
- Horizon and branch awareness as measurable properties (*Internal planning in language models*, 2026).
- Probes that decode a coarse map and multi-step plans in an LLM agent (Arghal et al., 2026).
- Evidence that planning-compatible representations need not be causally used (*Where's the plan?*, 2026).

No work detects a learned optimizer in a frontier LLM or validates an "optimizer detector" against ground truth across many models. Wentworth's retargeting proposal presupposes exactly such a localizable search. Shah's objection, that heuristic-driven systems may have none, remains empirically open for LLMs.

### D.4 The ambitious-versus-pragmatic debate, 2025–2026

| Date | Actor | Position | Key argument |
|:----------|:--------------|:---------------------|:-----------------------------|
| Mar 2025 | GDM mechanistic-interpretability team (Smith et al., 2025) | Deprioritize SAE research | SAE probes lost to linear probes on a safety-relevant task; successes "niche and contrived" |
| Apr 2025 | Amodei, 2025 | Interpretability should "reliably detect most model problems" by 2027 | An "MRI for AI"; governments could require disclosure of interpretability use |
| Apr 2025 | Shah et al., 2025 | Interpretability as an enabler of other mitigations | Defence in depth; not a standalone guarantee |
| May 2025 | Hendrycks & Hiscott, 2025 | Bottom-up mechanistic interpretability is misguided | Reductionist "clockwork" assumption; prefers top-down representation engineering (Zou et al., 2023) |
| May 2025 | Nanda, 2025 | Interpretability will not *reliably* find deceptive AI | Superposition, tool error, models learning to be opaque; still "a valuable signal" |
| Dec 2025 | Nanda et al., 2025a; 2025b | "Pragmatic" interpretability | Ambitious reverse-engineering "disappointing"; proxy tasks; method minimalism; a single contrastive steering vector was their best method on one task |
| Dec 2025 | Gao, 2025 | Ambitious interpretability is "future-proof" | Pragmatic methods may stop working; rigorous sparse circuits show progress; concedes it "might not even be possible" |
| Oct 2026 | Cammarata, 2026 | "Neural networks are already clean" | Early polysemanticity was fixable issues, not superposition; reception skeptical |
| Dec 2026 | Lindsey, 2026 (Anthropic) | White-box monitoring first | Monitoring unverbalized misalignment and root-causing behaviours; secondary coverage describes a move away from full mechanistic decomposition toward a 6–18-month horizon |

Table: Positions in the 2025–2026 strategy debate.

Further signals and responses:

- Goodfire raised a \$150M Series B at a \$1.25B valuation in February 2026 (Goodfire, 2026).
- A 2026 survey judges current tools to "fall far short of the coverage and robustness required" (Barez et al., 2026).
- A review of the pragmatic vision warns of Goodharting on proxy tasks.
- A critique argues that pragmatic interpretability "bears interpretability's costs but gets judged by black-box baselines" (*The pragmatic interpretability trap*, 2026).
- A middle path trains end-to-end interpretability assistants that are ambitious internally and pragmatic in what they answer (*Scalable end-to-end interpretability*, 2025).

### D.5 Assessment

Arguments that complete program extraction is infeasible or not worth prioritizing:

1. The empirical record: attribution graphs give satisfying insight on a minority of prompts, SAEs fail to beat simple baselines, and mechanistic MAD rarely beats activation baselines.
2. Adversarial opacity: obfuscated activations work, and capable models might structure their computation to defeat specific tools.
3. Time: monitors are needed now, especially as reasoning becomes unverbalized.
4. Level of analysis: reductionism may be the wrong level.

Arguments that it is feasible or necessary:

1. Pragmatic methods are validated on today's model organisms and may not transfer.
2. Rigorous, much smaller circuits are achievable in models trained for interpretability.
3. Polysemanticity may be partly an artefact (contested).
4. Worst-case, robust-to-training assurance, which safety cases ultimately need, cannot come from correlational probes alone.

The evidence supports partial program-level understanding as a *discovery and diagnosis* tool, as in root-causing and finding unknown unknowns. It does not yet support it as a *certification* tool. The decisive open question is whether program-level descriptions can become robust enough to certify the absence of a misaligned program. No 2025–2026 source claims this.

Automation has so far scaled pragmatic interpretability more than program extraction. Investigator agents, activation oracles (Karvonen et al., 2026) and natural-language autoencoders scale well but are non-mechanistic and can confabulate. Agentic circuit explainers are limited by validation (Khan et al., 2026).

## E. Timeline of key results

| Year | Result | Why it matters for the ambitious agenda |
|:--|:-------------------------------|:-------------------------------|
| 1988–1996 | Putnam's triviality argument; Chalmers's combinatorial-state automata | The philosophical form of the triviality problem and its counterfactual reply |
| 1995–2005 | Rule and automaton extraction from RNNs (Omlin & Giles, 1996; Jacobsson, 2005) | First "network to state machine" programme |
| 2013 | Fixed-point analysis of RNN dynamics (Sussillo & Barak, 2013) | States and transitions in continuous form |
| 2017 | Exact transformations between causal models (Rubenstein et al., 2017) | Formal ancestor of "implements" |
| 2018 | L* automaton extraction with the RNN as oracle (Weiss et al., 2018) | Query-based decompilation |
| 2019 | Constructive and approximate abstraction (Beckers & Halpern, 2019; Beckers, Eberhardt & Halpern, 2019); risks from learned optimization (Hubinger et al., 2019) | Hierarchy of abstraction notions; the mesa-optimizer threat model |
| 2021 | Interchange interventions for neural networks (Geiger et al., 2021); RASP (Weiss et al., 2021); transformer-circuits framework (Elhage et al., 2021) | Causal abstraction meets networks; a target language for transformers |
| 2022 | Toy models of superposition; causal scrubbing; induction heads; presumption of independence; MAD proposal | Superposition named; hypothesis testing; ARC's formal programme begins |
| 2023 | Grokking modular addition (Nanda et al., 2023a); clock vs pizza; IOI; Tracr; DAS preprint; Towards Monosemanticity; transformers in $\mathsf{TC}^0$; shortcuts to automata; Dyck non-identifiability | Golden age of toy decompilation; the first evidence that it is non-unique |
| 2024 | Compact proofs (Gross et al., 2024); B-RASP, C-RASP, RASP-L; InterpBench; Scaling Monosemanticity; computation-in-superposition constructions and lower bounds; MIPS; belief-state geometry; interpretability illusion; sleeper agents and defection probes; ASL-4 safety-case sketches; Tracr decompiler | Formal guarantees and target-language theory mature; safety use made concrete |
| 2025 | JMLR causal-abstraction theory (Geiger et al., 2025); non-linear representation dilemma (Sutter et al., 2025); identifiability (Méloux et al., 2025); attribution graphs; APD and SPD; GDM SAE deprioritization; auditing games; backdoor defendability; Matching Sampling Principle; GDM "pragmatic" pivot; Gao's "ambitious vision"; Gemma Scope 2 | Definition consolidated and shown vacuous without constraints; strategic split |
| Early 2026 | Decompiling transformers to D-RASP (Huang et al., 2026); Dead Salmons; certified and provably faithful circuits; Lorenz & Tull categorical abstraction; SAE sanity checks; AuditBench; Goodfire Series B | First real decompiler for trained transformers; random-network null becomes standard |
| Mid 2026 | Cumulant propagation beats sampling on wide random MLPs; crosscoder compact proofs; Model Organism Lottery; natural-language autoencoders; weight-sparse transformers at ICML; $L^4$ computation in superposition; Mythos system cards | Formal estimators improve; safety evidence stays representation-level |
| Late 2026 | VPD on a 67M LM (Bushnaq et al., 2026); "neurons in disguise"; certified mechanistic edits; objective inflation of DAS; LLM weight-space programming and agent decompilation of a small MLP; Cammarata's "already clean" claim; Anthropic priorities update (Lindsey, 2026) | Parameter decomposition reaches a small real LM; agents enter decompilation; monitoring prioritized |

Table: Timeline of key results.

## F. Verification status and methodology

### F.1 How the evidence was gathered

This review synthesizes six research-note files compiled earlier in this project, one per sub-question:

1. foundations and causal abstraction;
2. program representations and extraction;
3. reverse-engineered case studies;
4. superposition and decomposition;
5. proofs, verification and heuristic arguments;
6. safety applications and strategy.

The note-takers searched the web through December 2026. Full-text access to arxiv.org, jmlr.org, transformer-circuits.pub and lesswrong.com was often blocked, so most findings rest on abstracts, search-engine extracts, conference listings, author pages and secondary summaries. No paper was read in full by the writer of this review. The notes tag each claim:

- **[V]**: identifier, title or abstract seen in the session.
- **[S]**: seen in search results or listings.
- **[M]**: recalled from model memory, not re-confirmed.
- **[secondary]**: known only from coverage by a third party.

The formal statements in Appendix A are reconstructions of standard definitions, marked "recalled" or "schematic" where wording or notation may differ from the sources. The two synthesized formalizations in A.18 are ours.

### F.2 Citation conventions and the dagger

- **Years.** Author–year citations use the year of the peer-reviewed venue where one is known; otherwise they use the preprint or post year. This is why some works carry a later year than their arXiv posting, for example Geiger et al., 2025 (arXiv 2023) and Paulo & Belrose, 2026 (arXiv 2025).
- **Suffixes.** Letter suffixes (2025a, 2025b) separate same-author, same-year works.
- **Short titles.** Works whose authors were not identified are cited by an italic short title.
- **The dagger.** In Appendix G a dagger (†) marks a low-confidence entry, meaning at least one of the following holds:
  (i) the arXiv identifier, author list or venue comes from model memory ([M]) and was not re-confirmed in session;
  (ii) only a title, listing, abstract snippet or secondary report was seen;
  (iii) the notes disagree about a bibliographic detail (F.3).
- **What the dagger does not mean.** On canonical works such as Elhage et al. (2021) or Nanda et al. (2023a), the dagger signals only that the identifier was not re-confirmed in this session. It does not cast doubt on the work's existence or content.
- **No invented identifiers.** No arXiv identifier was supplied that does not appear in the notes. Where the notes give none, the entry carries a URL or a venue only.
- **Titles.** Where the notes recorded only a short name (for example RASP, Tracr, MAIA or SAEBench), the full title of a few canonical works was completed from memory; such entries either already carry a dagger or are well-known works whose identifiers the notes confirm.

### F.3 Conflicts and unresolved discrepancies between the notes

1. **Causal scrubbing of induction heads.** The primary source gives the naive hypothesis 35% of loss recovered and the value-path hypothesis about 90%. The "refined to 86%" figure is secondary only.
2. **Attribution-graph coverage.** One note treats "satisfying insight on roughly a quarter of prompts" as an unverified recollection; another cites a search extract of the primary source. The report says "a minority of prompts". The claim that CLT features match the top-1 neuron about half the time is unverified.
3. **Compact-proof numbers.** Three incompatible sets of accuracy-bound figures circulate (94.1/91.4/88.4; 95.31% cubic and 28.41% subcubic; 99.92/98.45/64.26). Appendix B.5 gives the first set as reported and flags the conflict; the main body gives none.
4. **Certified Circuits.** The notes give different gains (91% and 45%, versus 56% and 80%). Appendix B.5 gives both versions; the main body gives none.
5. **Lin & Liu (2026).** The audit covers 10 or 30 studies, depending on the note.
6. **Makelov et al. (2024).** The arXiv author list is Makelov, Lange and Nanda; the ICLR listing adds Geiger.
7. **Mallen et al. (2023).** The MAD AUROC is 0.95 in the current version and above 0.99 in an earlier one.
8. **Weight-space programming.** The notes give conflicting headline numbers across the MIT blog, press coverage and the Turing replication. Appendix B.2 reports them as conflicting secondary figures; the main body gives none.
9. **Wu et al. (2025a).** The group-operations paper carries different titles on arXiv and at ICLR.
10. **Christiano et al. (2024).** The law-of-iterated-expectations paper has five authors, not the three in an early brief.
11. **Weight-sparse follow-up.** It has two titles ("Individual parameters ... appear interpretable", arXiv 2607.02964; "The parameters ... are interpretable", NeurIPS/ICML 2026 listings), and its venue is unclear.
12. **Manning-Coe et al. (2026).** Venue listed as a NeurIPS 2025 workshop or ICLR 2026.
13. **Bush et al. (2025).** Confidence in the arXiv identifier differs between notes.
14. **Gao et al. (2026).** The count of about 20 tasks is secondary.
15. **Tegmark & Omohundro (2023).** The task brief's identifier differs from 2309.01933, which the notes confirm.
16. **Korznikov et al. (2026).** Feature recovery is reported as 9% or as 7–9%, and a rebuttal contests the paper.
17. **Bushnaq et al. (2026).** The claim that VPD beats an SVD-plus-OMP baseline is unreviewed.
18. **MIPS.** One summary disputes the journal publication of Michaud et al. (2024).
19. **Hanna, Pezzelle & Belinkov (2024).** Details are recalled only.
20. **Sutter et al. (2025).** The random-language-model IOI result is recalled, not confirmed.
21. **Dead Salmons.** The NeurIPS 2026 oral listing is not otherwise confirmed.
22. **ARC.** The date of "Competing with sampling" is uncertain. The "White-Box Estimation Challenge" is unconfirmed.
23. **Amodei (2025).** The "3 of 4 teams" red–blue exercise is press-only and may be the same exercise as Marks et al. (2025b).
24. **Anthropic's December 2026 update.** The "6–18 months" framing and the "Mythos 5.2" motivation are secondary.
25. **Secondary figures.**
    - Rhyme planning in about half of poems, and the sleeper-probe AUROC of 99.3%: secondary.
    - Universal neurons at 1–5%: recalled.
    - The Sonnet 4.5 misalignment rise from 0% to 8% when an evaluation-awareness vector is subtracted, and the Mythos 29% evaluation-awareness rate: secondary.
26. **Gurnee et al. (2026).** The line-breaking paper is dated October 2025 (web) or January 2026 (arXiv).
27. **C-RASP undecidability.** The result (arXiv 2602.16473) is secondary, and its title was not retrieved.
28. **Spec2Weights.** Indexer dates are inconsistent.
29. **Hänni et al. (2024).** The venue is unverified, and the U-AND scaling numbers are recalled.
30. **Barez et al. (2026).** The 2026 survey is attributed to "Barez & Wu" in one note and "Barez et al." in another.
31. **Cruz (2025).** One note stresses context-dependence of chess look-ahead; another stresses look-ahead "up to seven moves".
32. **ARIA.** The £18m figure and the name of the successor programme director are third-party claims.
33. **Circuits in superposition.** A blog post on circuits in superposition, mentioned in a brief, was not located.

### F.4 Main-body claims that rest on abstract-level 2026 evidence

The main body words these as "reports" or "claims" and avoids their exact numbers:

- D-RASP decompilation (Huang et al., 2026);
- VPD on a 67M-parameter model (Bushnaq et al., 2026);
- counting manifolds (Gurnee et al., 2026);
- $L^4$ computation in superposition (Ferreira da Silva & Heimersheim, 2026);
- SAE random baselines (Korznikov et al., 2026);
- objective inflation (Tanyel & Ayvaz, 2026);
- random-network explanations (Méloux et al., 2026);
- crosscoder proofs (Manning-Coe et al., 2026);
- cumulant propagation (Robinson, Hilton & Christiano, 2026);
- certified circuits (Hadad, Katz & Bassan, 2026; Anani et al., 2026);
- replacement-model reachability (Ladner & Althoff, 2026);
- AuditBench (Sheshadri et al., 2026);
- the Model Organism Lottery (Szablewski et al., 2026);
- LLM weight-space programming (Goworek et al., 2026);
- Anthropic's priorities update (Lindsey, 2026);
- ARIA's pivot (ARIA, 2026).

The well-established results the argument rests on are causal abstraction, triviality, identifiability, RASP theory, compact proofs, the toy decompilations and the 2024–2025 safety evidence.

### F.5 Known coverage gaps

The following were not covered or could not be resolved:

- **Unsurveyed traditions.**
  - Formal-XAI work on abductive explanations and verification-based attribution, beyond the hybrids in B.5.
  - Hand-decompilations of sorting and other toy algorithms beyond those listed.
  - Program-synthesis-from-behaviour baselines.
- **Missing numbers.** Quantitative results were not retrieved for several 2026 papers: D-RASP per-task rates, VPD faithfulness, and line-breaking intervention effect sizes.
- **Primary sources not seen.** Anthropic's December 2026 update and several system-card sections were seen only through snippets.
- **Two results sought but not found.**
  - Any mechanistic-interpretability analysis of a vision classifier recovering an explicit program, which the car-versus-animal framing would need.
  - Any application of MDL to the choice of alignment map in causal abstraction.

## G. References

Entries are in alphabetical order. Author lists follow the notes; "et al." is used where the notes did not record the full list. A dagger (†) marks a low-confidence entry (criteria in F.2). Works cited by short title are listed under their first word. URLs are given where the notes record no arXiv identifier.

- Adler & Shavit (2024). On the complexity of neural computation in superposition. Preprint (venue not confirmed). arXiv:2409.15318.
- Adolfi, Vilas & Wareham (2025). The computational complexity of circuit discovery for inner interpretability. *ICLR 2025*. arXiv:2410.08025. †
- Adriaensen & Maene (2024). Extracting finite state machines from transformers (v2: Extracting Moore machines from transformers using queries and counterexamples). *ICML 2024 Mechanistic Interpretability Workshop*. arXiv:2410.06045.
- Akyürek et al. (2023). What learning algorithm is in-context learning? *ICLR 2023*. arXiv:2211.15661. †
- Ameisen et al. (2025). Circuit tracing: Revealing computational graphs in language models. *Transformer Circuits Thread* (Anthropic). https://transformer-circuits.pub/2025/attribution-graphs/methods.html
- Amodei (2025). The urgency of interpretability. Essay. https://darioamodei.com/post/the-urgency-of-interpretability
- Anani, Lorenz, Schiele, Fritz & Fischer (2026). Certified circuits: Stability guarantees for mechanistic circuits. *ICML 2026* (PMLR 306). arXiv:2602.22968.
- Andrews, Diederich & Tickle (1995). Survey of rule-extraction techniques for trained neural networks (title as recorded in notes). *Knowledge-Based Systems* 8(6). https://doi.org/10.1016/0950-7051(96)81920-4 †
- Andric (2025). BlockCert: Certified blockwise extraction of transformer mechanisms. Preprint. arXiv:2511.17645.
- Anthropic (2024a). Simple probes can catch sleeper agents. Anthropic research note. https://anthropic.com/research/probes-catch-sleeper-agents
- Anthropic (2024b). Three sketches of ASL-4 safety case components. Anthropic Alignment Science blog. https://alignment.anthropic.com/2024/safety-cases/
- Anthropic (2025a). Building and evaluating alignment auditing agents. Anthropic Alignment Science blog. https://alignment.anthropic.com/2025/automated-auditing
- Anthropic (2025b). Claude Sonnet 4.5 system card. https://assets.anthropic.com/m/12f214efcc2f457a/original/Claude-Sonnet-4-5-System-Card.pdf
- Anthropic (2025c). Claude Opus 4.5 system card. https://www-cdn.anthropic.com/bf10f64990cfda0ba858290be7b8cc6317685f47.pdf †
- Anthropic (2026a). Claude Opus 4.6 system card. https://www-cdn.anthropic.com/0dd865075ad3132672ee0ab40b05a53f14cf5288.pdf †
- Anthropic (2026b). Claude Mythos Preview system card. https://www-cdn.anthropic.com/08ab9158070959f88f296514c21b7facce6f52bc.pdf †
- Anthropic (2026c). Claude Fable 5 and Claude Mythos 5 system card. https://www-cdn.anthropic.com/2f9323abbcc4abe219577539efe19a623c9ca2bd/Claude%20Fable%205%20%26%20Claude%20Mythos%205%20System%20Card.pdf †
- Anthropic (2026d). Natural language autoencoders. *Transformer Circuits Thread*. https://transformer-circuits.pub/2026/nla/
- ARC (2025). ARC progress update: Competing with sampling. ARC blog / LessWrong (date approximate). †
- ARIA (2026). Safeguarded AI programme: funding and programme updates. https://aria.org.uk/opportunity-spaces/trust-everything-everywhere/safeguarded-ai/funding †
- Arghal et al. (2026). A behavioural and representational evaluation of goal-directedness in language model agents. *ICML 2026*. arXiv:2602.08964.
- Ayache, Eyraud & Goudian (2018). Explaining black boxes on sequential data using weighted automata. *ICGI 2018*. arXiv:1810.05741. †
- Ayonrinde & Jaburi (2025a). A mathematical philosophy of explanations in mechanistic interpretability: The strange science part I.i. *AIES 2025*. arXiv:2505.00808.
- Ayonrinde & Jaburi (2025b). Evaluating explanations: An explanatory virtues framework for mechanistic interpretability: The strange science part I.ii. *NeurIPS 2025 Mechanistic Interpretability Workshop*. arXiv:2505.01372.
- Ayonrinde, Pearce & Sharkey (2024). Interpretability as compression: Reconsidering SAE explanations of neural activations with MDL-SAEs. Preprint. arXiv:2410.11179.
- Bailey et al. (2026). Obfuscated activations bypass LLM latent-space defenses. *ICLR 2026*. arXiv:2412.09565.
- Balcells et al. (2026). Large language models develop belief state geometry in-context. Preprint. arXiv:2609.17376.
- Barez et al. (2026). Understanding AI from the inside: The state of mechanistic interpretability for AI safety. Preprint (authorship recorded as "Barez & Wu" in one note). arXiv:2611.08438. †
- Beckers, Eberhardt & Halpern (2019). Approximate causal abstraction. *UAI 2019* (PMLR 115). arXiv:1906.11583.
- Beckers & Halpern (2019). Abstracting causal models. *AAAI 2019*. https://www.cs.cornell.edu/home/halpern/papers/abstraction.pdf
- Behrens et al. (2024). Understanding counting in small transformers: The interplay between attention and feed-forward layers. Preprint. arXiv:2407.11542. †
- Bhagat et al. (2025). Compressed computation is (probably) not computation in superposition. LessWrong / FAR.AI. https://www.lesswrong.com/posts/ZxFchCFJFcgysYsT9/compressed-computation-is-probably-not-computation-in †
- Bhattacharjee et al. (2026). Spec2Weights (full title not retrieved). Preprint. arXiv:2611.34711. †
- Bhattamishra et al. (2023). Simplicity bias in transformers and their ability to learn sparse Boolean functions. *ACL 2023*. arXiv:2211.12316. †
- Braun et al. (2024). Identifying functionally important features with end-to-end sparse dictionary learning. *NeurIPS 2024*. arXiv:2405.12241. †
- Braun, Bushnaq, Heimersheim, Mendel & Sharkey (2025). Interpretability in parameter space: Minimizing mechanistic description length with attribution-based parameter decomposition. Preprint. arXiv:2501.14926.
- Bricken et al. (2023). Towards monosemanticity: Decomposing language models with dictionary learning. *Transformer Circuits Thread*. https://transformer-circuits.pub/2023/monosemantic-features/index.html
- Brinkmann et al. (2024). A mechanistic analysis of a transformer trained on a symbolic multi-step reasoning task. *Findings of ACL 2024*. arXiv:2402.11917. †
- Bush, Chung, Anwar, Garriga-Alonso & Krueger (2025). Interpreting emergent planning in model-free reinforcement learning. *ICLR 2025*. arXiv:2504.01871. †
- Bushnaq et al. (2024a). Using degeneracy in the loss landscape for mechanistic interpretability. Preprint. arXiv:2405.10927.
- Bushnaq et al. (2024b). The local interaction basis: Identifying computationally-relevant and sparsely interacting features in neural networks. Preprint. arXiv:2405.10928. †
- Bushnaq, Braun & Sharkey (2025). Stochastic parameter decomposition. Preprint. arXiv:2506.20790.
- Bushnaq, Braun, Clive-Griffin, Bussmann, Hu, Ivanitskiy, Linsefors & Sharkey (2026). Interpreting language model parameters. Preprint (Goodfire and MATS). arXiv:2610.20748.
- Bussmann, Nabeshima, Karvonen & Nanda (2025). Learning multi-level features with Matryoshka sparse autoencoders. Preprint. arXiv:2503.17547. †
- Cammarata (2026). Neural networks are already clean. Essay (LessWrong linkpost). https://www.lesswrong.com/posts/x4kvabkF2Jk8GLZp8/linkpost-neural-networks-are-already-clean-by †
- *Can an LLM actually reason about weights?* (2026). Can an LLM actually reason and program about neural network's weights or is it just memorization on steroids? Preprint. arXiv:2611.08070. †
- Casper et al. (2023). Red teaming deep neural networks with feature synthesis tools. *NeurIPS 2023*. arXiv:2302.10894.
- Casper et al. (2024). Black-box access is insufficient for rigorous AI audits. *FAccT 2024*. arXiv:2401.14446.
- *Causal abstraction in model interpretability: A compact survey* (2024). Preprint. arXiv:2410.20161.
- *Certified mechanistic edits* (2026). Certified mechanistic edits: Behavioral guarantees for skill removal and preservation. Preprint (authors not recorded). arXiv:2610.03502. †
- Chalmers (1996). Does a rock implement every finite-state automaton? *Synthese* 108(3):309–333.
- Chan, Garriga-Alonso, Goldowsky-Dill, Greenblatt, Nitishinskaya, Radhakrishnan, Shlegeris & Thomas (2022). Causal scrubbing: A method for rigorously testing interpretability hypotheses. Alignment Forum (Redwood Research). https://www.alignmentforum.org/posts/JvZhhzycHu2Yd57RN/causal-scrubbing-a-method-for-rigorously-testing †
- Chanin et al. (2025). A is for absorption: Studying feature splitting and absorption in sparse autoencoders. *NeurIPS 2025*. arXiv:2409.14507.
- Christiano (2022). Mechanistic anomaly detection and ELK. Alignment Forum. https://www.alignmentforum.org/posts/vwt3wKXWaCvqZyF74/mechanistic-anomaly-detection-and-elk
- Christiano, Hilton, Lecomte & Xu (2025). Backdoor defense, learnability and obfuscation. *ITCS 2025* (LIPIcs 325). arXiv:2409.03077.
- Christiano, Hilton, Lincoln, Neyman & Xu (2024). Towards a law of iterated expectations for heuristic estimators. Preprint. arXiv:2410.01290.
- Christiano, Neyman & Xu (2022). Formalizing the presumption of independence. Preprint. arXiv:2211.06738.
- Chughtai, Chan & Nanda (2023). A toy model of universality: Reverse engineering how networks learn group operations. *ICML 2023*. arXiv:2302.03025. †
- Clift, Murfet & Wallbridge (2021). Geometry of program synthesis. Preprint. arXiv:2103.16080.
- *CLTs incentivized to learn unfaithful circuits* (2025). Cross-layer transcoders are incentivized to learn unfaithful circuits. LessWrong. https://www.lesswrong.com/posts/6CS2NDmoLCFcEJMor/cross-layer-transcoders-are-incentivized-to-learn-unfaithful †
- Conmy, Mavor-Parker, Lynch, Heimersheim & Garriga-Alonso (2023). Towards automated circuit discovery for mechanistic interpretability. *NeurIPS 2023*. arXiv:2304.14997.
- Cranmer et al. (2020). Discovering symbolic models from deep learning with inductive biases. *NeurIPS 2020*. arXiv:2006.11287. †
- Cruz (2025). Understanding the learned look-ahead behavior of chess neural networks. Preprint. arXiv:2505.21552.
- Csordás et al. (2024). Recurrent neural networks learn to store and generate sequences using non-linear representations. Preprint. arXiv:2408.10920. †
- Cunningham, Ewart, Riggs, Huben & Sharkey (2024). Sparse autoencoders find highly interpretable features in language models. *ICLR 2024*. arXiv:2309.08600. †
- Dalrymple, Skalse, Bengio, Russell, Tegmark, Seshia, Omohundro, Szegedy, et al. (2024). Towards guaranteed safe AI: A framework for ensuring robust and reliable AI systems. Preprint. arXiv:2405.06624.
- Delétang et al. (2023). Neural networks and the Chomsky hierarchy. *ICLR 2023*. arXiv:2207.02098. †
- *Detecting and characterizing planning in language models* (2025). Preprint. arXiv:2508.18098.
- Dickson (2024). Limitations on formal verification for AI safety. LessWrong / Alignment Forum. https://www.lesswrong.com/posts/B2bg677TaS4cmDPzL/limitations-on-formal-verification-for-ai-safety
- *Dissecting jet-tagger* (2026). Dissecting jet-tagger through mechanistic interpretability. Preprint. arXiv:2605.09881. †
- Dunbar & Aaronson (2025). Wide neural networks as a baseline for the computational no-coincidence conjecture. Preprint. arXiv:2510.06527.
- Dunefsky, Chlenski & Nanda (2024). Transcoders find interpretable LLM feature circuits. *NeurIPS 2024*. arXiv:2406.11944.
- EleutherAI (n.d.). Mechanistic anomaly detection research updates 1 and 2. EleutherAI blog. https://blog.eleuther.ai/mad_research_update/ and https://blog.eleuther.ai/mad_research_update_2/ †
- Elhage et al. (2021). A mathematical framework for transformer circuits. *Transformer Circuits Thread*. https://transformer-circuits.pub/2021/framework/index.html †
- Elhage et al. (2022). Toy models of superposition. *Transformer Circuits Thread*. arXiv:2209.10652. †
- Engels, Michaud, Liao, Gurnee & Tegmark (2025a). Not all language model features are one-dimensionally linear. *ICLR 2025*. arXiv:2405.14860.
- Engels, Riggs & Tegmark (2025b). Decomposing the dark matter of sparse autoencoders. *TMLR 2025*. arXiv:2410.14670.
- Englberger & Dhami (2025). Causal abstractions, categorically unified. Preprint. arXiv:2510.05033.
- Farnik, Lawson, Houghton & Aitchison (2025). Jacobian sparse autoencoders: Sparsify computations, not just activations. *ICML 2025* (PMLR 267). arXiv:2502.18147.
- Feng & Steinhardt (2024). How do language models bind entities in context? *ICLR 2024*. arXiv:2310.17191. †
- Ferreira da Silva & Heimersheim (2026). Compressed computation under $L^4$ loss is likely computation in superposition. *NeurIPS 2026*. arXiv:2607.04800.
- Friedman, Lampinen et al. (2024). Interpretability illusions in the generalization of simplified models. https://www.semanticscholar.org/paper/e2bc390cf21dc319ea5aa9a7c3a223911dbf2012 †
- Friedman, Wettig & Chen (2023). Learning transformer programs. *NeurIPS 2023*. arXiv:2306.01128.
- Gao (2025). An ambitious vision for interpretability. LessWrong. https://www.lesswrong.com/posts/Hy6PX43HGgmfiTaKu/an-ambitious-vision-for-interpretability
- Gao et al. (2025). Scaling and evaluating sparse autoencoders. *ICLR 2025*. arXiv:2406.04093. †
- Gao, Rajaram, Coxon, Govande, Baker & Mossing (2026). Weight-sparse transformers have interpretable circuits. *ICML 2026* (PMLR 306). arXiv:2511.13653.
- Geiger, Harding & Icard (2026). How causal abstraction underpins computational explanation. *Philosophy and the Mind Sciences* 7. arXiv:2508.11214.
- Geiger, Ibeling, Zur, et al. (2025). Causal abstraction: A theoretical foundation for mechanistic interpretability. *JMLR* 26(83):1–64. arXiv:2301.04709.
- Geiger, Lu, Icard & Potts (2021). Causal abstractions of neural networks. *NeurIPS 2021*. arXiv:2106.02997.
- Geiger, Wu, Lu, Rozner, Kreiss, Icard, Goodman & Potts (2022). Inducing causal structure for interpretable neural networks. *ICML 2022*. arXiv:2112.00826. †
- Geiger, Wu, Potts, Icard & Goodman (2024). Finding alignments between interpretable causal variables and distributed neural representations. *CLeaR 2024* (PMLR 236). arXiv:2303.02536.
- Giannou et al. (2023). Looped transformers as programmable computers. *ICML 2023*. arXiv:2301.13196. †
- Goldowsky-Dill et al. (2025). Detecting strategic deception using linear probes. *ICML 2025*. arXiv:2502.03407.
- Goodfire (2026). Our Series B. Goodfire blog. https://www.goodfire.ai/blog/our-series-b
- Google DeepMind (2025). Gemma Scope 2: Helping the AI safety community deepen understanding of complex language model behavior. Google DeepMind blog. https://deepmind.google/models/gemma/gemma-scope/
- Gould, Ong, Ogden & Conmy (2024). Successor heads. *ICLR 2024*. arXiv:2312.09230. †
- Goworek, Hickey, Nanni & O'Reilly (2026). Frontier LLMs compile programs into weights and read input layers. Preprint (Alan Turing Institute). arXiv:2611.21449. †
- Gromov (2023). Grokking modular arithmetic. Preprint. arXiv:2301.02679. †
- Gross, Agrawal, Kwa, Ong, Yip, Gibson, Noubir & Chan (2024). Compact proofs of model performance via mechanistic interpretability. *NeurIPS 2024*. arXiv:2406.11779.
- Gupta, Arcuschin, Kwa & Garriga-Alonso (2024). InterpBench: Semi-synthetic transformers for evaluating mechanistic interpretability techniques. *NeurIPS 2024 Datasets and Benchmarks*. arXiv:2407.14494.
- Gurnee et al. (2024). Universal neurons in GPT2 language models. Preprint. arXiv:2401.12181. †
- Gurnee, Ameisen, Kauvar, Tarng, Pearce, Olah & Batson (2026). When models manipulate manifolds: The geometry of a counting task. *Transformer Circuits Thread*; arXiv:2601.04480.
- Hadad, Katz & Bassan (2026). Formal mechanistic interpretability: Automated circuit discovery with provable guarantees. *ICLR 2026*. arXiv:2602.16823.
- Hahn (2020). Theoretical limitations of self-attention in neural sequence models. *TACL*. arXiv:1906.06755. †
- Hahn & Rofin (2024). Why are sensitive functions hard for transformers? *ACL 2024*. arXiv:2402.09963.
- Hanna & Ameisen (2026). Latent planning emerges with scale. *ICLR 2026*. arXiv:2604.12493.
- Hanna, Liu & Variengien (2023). How does GPT-2 compute greater-than? *NeurIPS 2023*. arXiv:2305.00586.
- Hanna, Pezzelle & Belinkov (2024). Have faith in faithfulness: Going beyond circuit overlap when finding model mechanisms. *COLM 2024*. arXiv:2403.17806. †
- Hänni, Mendel, Vaintrob & Chan (2024). Mathematical models of computation in superposition. Preprint (workshop venue unverified). arXiv:2408.05451.
- Harding (2023). Operationalising representation in natural language processing. Preprint. arXiv:2306.08193. †
- Hatfield-Dodds (2024). Formal verification is overrated. FAR.AI talk. https://www.far.ai/events/sessions/zac-hatfield-dodds-formal-verification-is-overrated
- Heap, Lawson, Farnik & Aitchison (2025). Sparse autoencoders can interpret randomly initialized transformers. Preprint. arXiv:2501.17727.
- Heimersheim & Janiak (2023). A circuit for Python docstrings in a 4-layer attention-only transformer. Alignment Forum. https://www.alignmentforum.org/posts/u6KXXmKFbXfWzoAXn/a-circuit-for-python-docstrings-in-a-4-layer-attention-only †
- Heimersheim & Nanda (2024). How to use and interpret activation patching. Preprint. arXiv:2404.15255. †
- Hendrycks & Hiscott (2025). The misguided quest for mechanistic AI interpretability. *AI Frontiers*. https://www.ai-frontiers.org/articles/the-misguided-quest-for-mechanistic-ai-interpretability
- Hilton (2024a). Formal verification, heuristic explanations and surprise accounting. ARC blog. https://www.alignment.org/blog/formal-verification-heuristic-explanations-and-surprise-accounting/
- Hilton (2024b). A bird's eye view of ARC's research. ARC blog. https://alignment.org/blog/a-birds-eye-view-of-arcs-research
- Hilton (2026). Mechanistic estimation for wide random MLPs. ARC blog. https://www.alignment.org/blog/mechanistic-estimation-for-wide-random-mlps/
- Hindupur et al. (2025). Projecting assumptions: The duality between sparse autoencoders and concept geometry. Preprint. arXiv:2503.01822. †
- Hu, Jiang, Xie, Murty & Varma (2026). Mechanistic interpretability needs a logic of inference. *NeurIPS 2026 Interp4Discovery Workshop*. arXiv:2611.14483.
- Huang et al. (2025). A formal framework for understanding length generalization in transformers. *ICLR 2025*. arXiv:2410.02140.
- Huang, Bakalova, Bhattamishra, Merrill & Hahn (2026). Discovering interpretable algorithms by decompiling transformers to RASP. *ICML 2026*. arXiv:2602.08857.
- Hubinger (2022). A transparency and interpretability tech tree. Alignment Forum. https://www.alignmentforum.org/posts/nbq2bWLcYmSGup9aF/a-transparency-and-interpretability-tech-tree
- Hubinger et al. (2024). Sleeper agents: Training deceptive LLMs that persist through safety training. Preprint. arXiv:2401.05566.
- Hubinger, van Merwijk, Mikulik, Skalse & Garrabrant (2019). Risks from learned optimization in advanced machine learning systems. Preprint. arXiv:1906.01820.
- *In response to critiques of GSAI* (2025). In response to critiques of Guaranteed Safe AI. LessWrong / Alignment Forum. https://www.lesswrong.com/posts/DZuBHHKao6jsDDreH/in-response-to-critiques-of-guaranteed-safe-ai †
- *Internal planning in language models* (2026). Internal planning in language models: Characterizing horizon and branch awareness. *ICLR 2026*. arXiv:2509.25260.
- Ivanitskiy et al. (2023). Structured world representations in maze-solving transformers. Preprint. arXiv:2312.02566. †
- Ivanov et al. (2026). Spectral superposition: A theory of feature geometry. Preprint. arXiv:2602.02224.
- Jacobsson (2005). Rule extraction from recurrent neural networks: A taxonomy and review. *Neural Computation* 17(6). https://doi.org/10.1162/0899766053630350 †
- Jenner, Kapur, Georgiev, Allen, Emmons & Russell (2024). Evidence of learned look-ahead in a chess-playing neural network. *NeurIPS 2024*. arXiv:2406.00877.
- Jiang, Hahn, Zetzsche & Lin (2026). Softmax transformers are Turing-complete. *ICLR 2026*. arXiv:2511.20038.
- Johnston, Chakraborty & Belrose (2025). Mechanistic anomaly detection for "quirky" language models. Preprint. arXiv:2504.08812.
- Jonas & Kording (2017). Could a neuroscientist understand a microprocessor? *PLoS Computational Biology* 13(1): e1005268. https://doi.org/10.1371/journal.pcbi.1005268 †
- Kamath et al. (2025). Tracing attention computation through feature interactions. *Transformer Circuits Thread*. https://transformer-circuits.pub/2025/attention-qk/index.html †
- Kantamneni & Tegmark (2025). Language models use trigonometry to do addition. Preprint. arXiv:2502.00873. †
- Kantamneni, Engels, Rajamanoharan, Tegmark & Nanda (2025). Are sparse autoencoders useful? A case study in sparse probing. *ICML 2025*. arXiv:2502.16681.
- Karvonen (2024). Emergent world models and latent variable estimation in chess-playing language models. Preprint. arXiv:2403.15498. †
- Karvonen et al. (2025). SAEBench. *ICML 2025*. arXiv:2503.09532. †
- Karvonen et al. (2026). Activation oracles. *ICML 2026*. arXiv:2512.15674.
- Kenton, Kumar, Farquhar, Richens, MacDermott & Everitt (2023). Discovering agents. *Artificial Intelligence* 322:103963. arXiv:2208.08345.
- Khan, Kohli, Yao, Sun & Yao (2026). Can language model agents be helpful circuit explainers in mechanistic interpretability? *Findings of EMNLP 2026*. arXiv:2606.24026.
- Korznikov et al. (2026). Sanity checks for sparse autoencoders: Do SAEs beat random baselines? Preprint (listed at ICML and NeurIPS 2026). arXiv:2602.14111.
- Ladner & Althoff (2026). The misery of mechanistic interpretability: A formal perspective. Preprint. arXiv:2609.15533. †
- Leask et al. (2025). Sparse autoencoders do not find canonical units of analysis. *ICLR 2025*. arXiv:2502.04878. †
- Li et al. (2023). Emergent world representations: Exploring a sequence model trained on a synthetic task. *ICLR 2023*. arXiv:2210.13382. †
- Lieberum et al. (2023). Does circuit analysis interpretability scale? Evidence from multiple choice capabilities in Chinchilla. Preprint. arXiv:2307.09458. †
- Lin & Liu (2026). Position: Mechanistic interpretability must disclose identification assumptions for causal claims. Preprint (NeurIPS 2026 position-track submission). arXiv:2605.08012.
- Lindner, Kramár, Farquhar, Rahtz, McGrath & Mikulik (2023). Tracr: Compiled transformers as a laboratory for interpretability. *NeurIPS 2023*. arXiv:2301.05062.
- Lindsey (2026). Interpretability team priorities update. Anthropic, 3 December 2026 (seen only via snippets and secondary coverage). †
- Lindsey et al. (2025). On the biology of a large language model. *Transformer Circuits Thread*. https://transformer-circuits.pub/2025/attribution-graphs/biology.html
- Lindsey, Templeton, Marcus, Conerly, Batson & Olah (2024). Sparse crosscoders for cross-layer features and model diffing. *Transformer Circuits Thread*. https://transformer-circuits.pub/drafts/crosscoders/index.html
- Liu, Ash, Goel, Krishnamurthy & Zhang (2023). Transformers learn shortcuts to automata. *ICLR 2023*. arXiv:2210.10749.
- Liu et al. (2025). KAN: Kolmogorov–Arnold networks. *ICLR 2025*. arXiv:2404.19756. †
- Lorenz & Tull (2026). Causal and compositional abstraction. Preprint. arXiv:2602.16612.
- MacDermott et al. (2024). Measuring goal-directedness. *NeurIPS 2024*. arXiv:2412.04758.
- Maheswaranathan, Williams, Golub, Ganguli & Sussillo (2019a). Reverse engineering recurrent networks for sentiment classification reveals line attractor dynamics. *NeurIPS 2019*. arXiv:1906.10720. †
- Maheswaranathan, Williams, Golub, Ganguli & Sussillo (2019b). Universality and individuality in neural dynamics across large populations of recurrent networks. *NeurIPS 2019*. arXiv:1907.08549. †
- Makelov, Lange & Nanda (2024; the ICLR listing adds Geiger). Is this the subspace you are looking for? An interpretability illusion for subspace activation patching. *ICLR 2024*. arXiv:2311.17030.
- Mallen et al. (2023). Eliciting latent knowledge from quirky language models. Preprint. arXiv:2312.01037.
- Manning-Coe, Read, Soligo, Clive-Griffin, Yip, Agrawal & Gross (2026). Interactions between crosscoder features: A compact proofs perspective. Preprint (venue conflicting in notes). arXiv:2606.09940. †
- *Many transcoder features are neurons in disguise* (2026). Comparing sparsified MLPs and transcoders: Many transcoder features are neurons in disguise. *NeurIPS 2026*. arXiv:2610.24521.
- Marks, Rager, Michaud, Belinkov, Bau & Mueller (2025a). Sparse feature circuits: Discovering and editing interpretable causal graphs in language models. *ICLR 2025*. arXiv:2403.19647. †
- Marks, Treutlein et al. (2025b). Auditing language models for hidden objectives. Preprint (Anthropic). arXiv:2503.10965.
- Massidda, Geiger, Icard & Bacciu (2023). Causal abstraction with soft interventions. *CLeaR 2023* (PMLR 213). arXiv:2211.12270.
- Matolcsi (2025). Obstacles in ARC's agenda. LessWrong sequence. https://www.lesswrong.com/s/uYMw689vDFmgPEHrS
- McDougall, Conmy, Rushing, McGrath & Nanda (2024). Copy suppression: Comprehensively understanding an attention head. *BlackboxNLP 2024*. arXiv:2310.04625.
- McGrath et al. (2022). Acquisition of chess knowledge in AlphaZero. *PNAS*. arXiv:2111.09259. †
- Méloux, Dirupo, Portet & Peyrard (2026). The dead salmons of AI interpretability. *NeurIPS 2026* (listed as oral). arXiv:2512.18792.
- Méloux, Maniu, Portet & Peyrard (2025). Everything, everywhere, all at once: Is mechanistic interpretability identifiable? *ICLR 2025*. arXiv:2502.20914.
- Merrill & Sabharwal (2023). The parallelism tradeoff: Limitations of log-precision transformers. *TACL*. arXiv:2207.00729.
- Merrill & Sabharwal (2024). The expressive power of transformers with chain of thought. *ICLR 2024*. arXiv:2310.07923. †
- Merullo, Eickhoff & Pavlick (2024). Circuit component reuse across tasks in transformer language models. *ICLR 2024*. arXiv:2310.08744. †
- Michaud, Gorton & McGrath (2025). Understanding sparse autoencoder scaling in the presence of feature manifolds. Preprint (Goodfire). arXiv:2509.02565.
- Michaud, Liao, Lad, Liu, Mudide, Loughridge, Guo, Kheirkhah, Vukelić & Tegmark (2024). Opening the AI black box: Program synthesis via mechanistic interpretability. Preprint (journal version reported). arXiv:2402.05110.
- Miller, Chughtai & Saunders (2024). Transformer circuit faithfulness metrics are not robust. Preprint. arXiv:2407.08734.
- Minder, Dumas, Juang, Chughtai & Nanda (2025). Overcoming sparsity artifacts in crosscoders to interpret chat-tuning. *NeurIPS 2025*. arXiv:2504.02922.
- Mini, Grietzer, Sharma, Meek, MacDiarmid & Turner (2023). Understanding and controlling a maze-solving policy network. Preprint. arXiv:2310.08043. †
- Mueller et al. (2024). The quest for the right mediator: A history, survey, and theoretical grounding of causal interpretability. Preprint. arXiv:2408.01416. †
- Mueller et al. (2025). MIB: A mechanistic interpretability benchmark. *ICML 2025*. arXiv:2504.13151.
- Murfet & Troiani (2025). Programs as singularities. Preprint. arXiv:2504.08075.
- Nainani et al. (2024). Adaptive circuit behavior and generalization in mechanistic interpretability. Preprint. arXiv:2411.16105. †
- Nanda (2022). A longlist of theories of impact for interpretability. Alignment Forum. https://alignmentforum.org/posts/uK6sQCNMw8WKzJeCQ/a-longlist-of-theories-of-impact-for-interpretability
- Nanda (2025). Interpretability will not reliably find deceptive AI. Alignment Forum. https://www.alignmentforum.org/posts/PwnadG4BFjaER3MGf/interpretability-will-not-reliably-find-deceptive-ai
- Nanda, Chan, Lieberum, Smith & Steinhardt (2023a). Progress measures for grokking via mechanistic interpretability. *ICLR 2023*. arXiv:2301.05217. †
- Nanda, Rajamanoharan, Kramár & Shah (2023b). Fact finding: Attempting to reverse-engineer factual recall on the neuron level. Alignment Forum. https://www.alignmentforum.org/posts/iGuwZTHWb6DFY3sKB/fact-finding-attempting-to-reverse-engineer-factual-recall †
- Nanda et al. (2025a). A pragmatic vision for interpretability. Alignment Forum / LessWrong (Google DeepMind mechanistic interpretability team, 1 December 2025). †
- Nanda et al. (2025b). How can interpretability researchers help AGI go well? Alignment Forum. https://alignmentforum.org/posts/MnkeepcGirnJn736j/how-can-interpretability-researchers-help-agi-go-well
- Nanda, Lee & Wattenberg (2023). Emergent linear representations in world models of self-supervised sequence models. *BlackboxNLP 2023*. arXiv:2309.00941. †
- Newgas (2025). Compressed computation: Dense circuits in a toy model of the universal-AND problem. Preprint. arXiv:2507.09816.
- Neyman (2025). A computational no-coincidence principle. ARC blog. https://www.alignment.org/blog/a-computational-no-coincidence-principle/
- Nikankin, Reusch, Mueller & Belinkov (2025). Arithmetic without algorithms: Language models solve math with a bag of heuristics. *ICLR 2025*. arXiv:2410.21272.
- Okudono, Waga, Sekiyama & Hasuo (2020). Weighted automata extraction from recurrent neural networks via regression on state spaces. *AAAI 2020*. arXiv:1904.02931. †
- Olah (2023). Interpretability dreams. *Transformer Circuits Thread*. https://transformer-circuits.pub/2023/interpretability-dreams
- Olsson et al. (2022). In-context learning and induction heads. *Transformer Circuits Thread*. arXiv:2209.11895.
- Omlin & Giles (1996). Extraction of rules from discrete-time recurrent neural networks. *Neural Networks* 9(1). https://doi.org/10.1016/0893-6080(95)00086-0 †
- *OthelloGPT learned a bag of heuristics* (2024). LessWrong (MATS 6.0). https://www.lesswrong.com/posts/gcpNuEZnxAPayaKBY/othellogpt-learned-a-bag-of-heuristics-1
- *Parameters in weight-sparse transformers* (2026). Individual parameters in weight-sparse transformers appear interpretable (also listed as "The parameters in weight-sparse transformers are interpretable"). NeurIPS / ICML 2026 listings. arXiv:2607.02964. †
- Park, Choe & Veitch (2024). The linear representation hypothesis and the geometry of large language models. *ICML 2024*. arXiv:2311.03658. †
- Paulo & Belrose (2026). Sparse autoencoders trained on the same data learn different features. *ICLR 2026*. arXiv:2501.16615.
- Paulo, Shabalin & Belrose (2025). Transcoders beat sparse autoencoders for interpretability. Preprint. arXiv:2501.18823.
- Pearce, Dooms, Rigg, Oramas & Sharkey (2025). Bilinear MLPs enable weight-based mechanistic interpretability. *ICLR 2025*. arXiv:2410.08417.
- Piccinini (2015). *Physical computation: A mechanistic account*. Oxford University Press. †
- Piotrowski et al. (2025). Constrained belief updates explain geometric structures in transformer representations. *ICML 2025*. arXiv:2502.01954.
- Pîslar, Magliacane & Geiger (2025). Combining causal models for more accurate abstractions of neural networks. *CLeaR 2025*. arXiv:2503.11429. †
- Prakash, Shaham, Haklay, Belinkov & Bau (2024). Fine-tuning enhances existing mechanisms: A case study on entity tracking. *ICLR 2024*. arXiv:2402.14811. †
- Prakash et al. (2025). Language models use lookbacks to track beliefs. Preprint. arXiv:2505.14685. †
- Putnam (1988). *Representation and reality*. MIT Press. †
- Quirke & Barez (2024). Understanding addition in transformers. *ICLR 2024*. arXiv:2310.13121.
- Quirke, Neo & Barez (2024). Understanding addition and subtraction in transformers. Preprint. arXiv:2402.02619.
- Rajcic & Søgaard (2025). Goal-directedness is in the eye of the beholder. Preprint. arXiv:2508.13247.
- Rischel & Weichwald (2021). Compositional abstraction error and a category of causal models. *UAI 2021* (PMLR 161). https://proceedings.mlr.press/v161/rischel21a.html
- Robinson, Hilton & Christiano (2026). Estimating the expected output of wide random MLPs more efficiently than sampling. Preprint. arXiv:2605.05179.
- Rubenstein, Weichwald, Bongers, Mooij, Janzing, Grosse-Wentrup & Schölkopf (2017). Causal consistency of structural equation models. *UAI 2017*. arXiv:1707.00819. †
- *Scalable end-to-end interpretability* (2025). LessWrong (author not identified). https://www.lesswrong.com/posts/qkhwh4AdG7kXgELCD/scalable-end-to-end-interpretability †
- Scherlis, Sachan, Jermyn, Benton & Shlegeris (2022). Polysemanticity and capacity in neural networks. Preprint. arXiv:2210.01892. †
- Searle (1990). Is the brain a digital computer? Presidential address, American Philosophical Association. †
- Segerie (2023). Against almost every theory of impact of interpretability. Alignment Forum. https://alignmentforum.org/posts/LNA8mubrByG7SFacm/against-almost-every-theory-of-impact-of-interpretability-1
- Shah et al. (2025). An approach to technical AGI safety and security. Google DeepMind. arXiv:2504.01849.
- Shaham et al. (2024). A multimodal automated interpretability agent (MAIA). *ICML 2024*. arXiv:2404.14394. †
- Shai, Marzen, Teixeira, Gietelink Oldenziel & Riechers (2024). Transformers represent belief state geometry in their residual stream. *NeurIPS 2024*. arXiv:2405.15943.
- Shai, Riechers et al. (2026). Transformers learn factored representations. *ICML 2026* (PMLR 306). arXiv:2602.02385.
- Sharkey, Chughtai et al. (2025). Open problems in mechanistic interpretability. Preprint. arXiv:2501.16496.
- Shaw, Cohan, Eisenstein, Lee, Berant & Toutanova (2025). ALTA: Compiler-based analysis of transformers. *TMLR 2025*. arXiv:2410.18077. †
- Sheshadri et al. (2026). AuditBench. Preprint. arXiv:2602.22755.
- Shi et al. (2024). Hypothesis testing the circuit hypothesis in LLMs. *NeurIPS 2024*. arXiv:2410.13032.
- Smith, Rajamanoharan, Conmy, McDougall, Lieberum, Kramár, Shah & Nanda (2025). Negative results for SAEs on downstream tasks and deprioritising SAE research (GDM mechanistic interpretability team progress update 2). LessWrong / Alignment Forum. https://www.lesswrong.com/posts/4uXCAJNuPKtKBsi28/negative-results-for-saes-on-downstream-tasks
- Spies et al. (2024). Transformers use causal world models in maze-solving tasks. Preprint. arXiv:2412.11867. †
- Sprevak (2018). Triviality arguments about computational implementation. In *The Routledge Handbook of the Computational Mind*. Routledge. †
- Stander, Yu, Fan & Biderman (2024). Grokking group multiplication with cosets. *ICML 2024*. arXiv:2312.06581.
- Strobl, Merrill, Weiss, Chiang & Angluin (2024). What formal languages can transformers express? A survey. *TACL*. arXiv:2311.00208. †
- Sun & Toneva (2026). Tracking equivalent mechanistic interpretations across neural networks. *ICLR 2026*. arXiv:2603.30002.
- Sussillo & Barak (2013). Opening the black box: Low-dimensional dynamics in high-dimensional recurrent neural networks. *Neural Computation* 25(3). https://doi.org/10.1162/NECO_a_00409 †
- Sutter, Minder, Hofmann & Pimentel (2025). The non-linear representation dilemma: Is causal abstraction enough for mechanistic interpretability? *NeurIPS 2025* (spotlight). arXiv:2507.08802.
- Syed, Rager & Conmy (2023). Attribution patching outperforms automated circuit discovery. Preprint. arXiv:2310.10348. †
- Szablewski, Konar-Steenberg, Fornasiere, Menon & Heimersheim (2026). The model organism lottery. Preprint. arXiv:2607.01033.
- Takehi, Teoh, Zhang & Khattab (2026). Sparks of weight-space programming. MIT CSAIL blog, 2 November 2026 (known from secondary coverage). †
- Tanyel & Ayvaz (2026). Whose effect is it? How objectives inflate learned subspace interventions. Preprint. arXiv:2611.05033.
- Taufeeque, Quirke, Li, Cundy, Tucker, Gleave & Garriga-Alonso (2024). Planning in a recurrent neural network that plays Sokoban. Preprint. arXiv:2407.15421.
- Taufeeque, Tucker, Gleave & Garriga-Alonso (2026). Path channels and plan extension kernels: A mechanistic description of planning in a Sokoban RNN. *ICLR 2026*. arXiv:2506.10138.
- Tegmark & Omohundro (2023). Provably safe systems: The only path to controllable AGI. Preprint. arXiv:2309.01933.
- Templeton et al. (2024). Scaling monosemanticity: Extracting interpretable features from Claude 3 Sonnet. *Transformer Circuits Thread*. https://transformer-circuits.pub/2024/scaling-monosemanticity/index.html
- *The pragmatic interpretability trap* (2026). LessWrong. https://www.lesswrong.com/posts/hjPTHrPRB59iBy6jt/the-pragmatic-interpretability-trap
- *The story is not the science* (2026). Preprint (known from secondary coverage). arXiv:2602.18458. †
- Thurnherr & Riesen (2024). Neural decompiling of Tracr transformers. Springer LNCS chapter (likely ANNPR 2024). arXiv:2410.00061.
- Thurnherr & Scheurer (2024). TracrBench. *ICML 2024 Mechanistic Interpretability Workshop*. arXiv:2409.13714.
- Tigges et al. (2024). LLM circuit analyses are consistent across training and scale. Preprint. arXiv:2407.10827. †
- Tull, Lorenz, Clark, Khan & Coecke (2024). Towards compositional interpretability for XAI. Preprint. arXiv:2406.17583.
- UK AISI et al. (2025). Auditing games for sandbagging. Preprint. arXiv:2512.07810.
- Vilas, Adolfi, Poeppel & Roig (2024). Position: An inner interpretability framework for AI inspired by lessons from cognitive neuroscience. *ICML 2024* (PMLR 235). arXiv:2406.01352.
- *VNN-COMP 2025 report* (2025). Report of the 2025 International Verification of Neural Networks Competition. Preprint. arXiv:2512.19007.
- von Oswald et al. (2023a). Transformers learn in-context by gradient descent. *ICML 2023*. arXiv:2212.07677. †
- von Oswald et al. (2023b). Uncovering mesa-optimization algorithms in transformers. Preprint. arXiv:2309.05858. †
- Wang, Variengien, Conmy, Shlegeris & Steinhardt (2023). Interpretability in the wild: A circuit for indirect object identification in GPT-2 small. *ICLR 2023*. arXiv:2211.00593. †
- Weiss, Goldberg & Yahav (2018). Extracting automata from recurrent neural networks using queries and counterexamples. *ICML 2018*. arXiv:1711.09576.
- Weiss, Goldberg & Yahav (2021). Thinking like transformers (RASP). *ICML 2021*. arXiv:2106.06981.
- Wen, Li, Liu & Risteski (2023). Transformers are uninterpretable with myopic methods: A case study with bounded Dyck grammars. *NeurIPS 2023*. arXiv:2312.01429.
- Wentworth (2022). How to go from interpretability to alignment: Just retarget the search. Alignment Forum (date not verified). https://alignmentforum.org/posts/w4aeAFzSAguvqA5qu/how-to-go-from-interpretability-to-alignment-just-retarget †
- *When models don't manipulate manifolds* (2026). When models don't manipulate manifolds: The geometry of a comparison task. Preprint. arXiv:2609.37680. †
- *Where's the plan?* (2026). Where's the plan? Locating latent planning in language models with lightweight mechanistic interventions. Workshop paper. arXiv:2605.07984.
- Williams, Oldenburg et al. (2025). Mechanistic interpretability needs philosophy. Preprint. arXiv:2506.18852.
- Winer (2026). A Mike's-eye view of ARC's research. ARC blog. https://www.alignment.org/blog/a-mikes-eye-view-of-arcs-research/
- Wu & Hilton (2025). Estimating the probabilities of rare outputs in language models. *ICLR 2025*. arXiv:2410.13211.
- Wu et al. (2025a). Unifying and verifying mechanistic interpretations: A case study with group operations (title differs between arXiv and ICLR). *ICLR 2025*. arXiv:2410.07476. †
- Wu et al. (2025b). AxBench. *ICML 2025*. arXiv:2501.17148. †
- Wu, Geiger, Huang, Arora, Icard, Potts & Goodman (2024). A reply to Makelov et al. (2023)'s "interpretability illusion" arguments. Preprint. arXiv:2401.12631. †
- Wu, Geiger, Icard, Potts & Goodman (2023). Interpretability at scale: Identifying causal mechanisms in Alpaca. *NeurIPS 2023*. arXiv:2305.08809. †
- Xu & Rivera (2024). Towards measuring goal-directedness in AI systems. Preprint. arXiv:2410.04683.
- Yang, Cadilhac & Chiang (2025). Knee-deep in C-RASP. *NeurIPS 2025*. arXiv:2506.16055.
- Yang & Chiang (2024). Counting like transformers. *COLM 2024* (venue from memory). arXiv:2404.04393. †
- Yang, Chiang & Angluin (2024). Masked hard-attention transformers recognize exactly the star-free languages. *NeurIPS 2024*. arXiv:2310.13897.
- Yip, Gross et al. (2024). Modular addition without black-boxes: Compressing explanations of MLPs that compute numerical integration. Preprint. arXiv:2412.03773. †
- Zhang & Nanda (2024). Towards best practices of activation patching. *ICLR 2024*. arXiv:2309.16042. †
- Zhang, Wei & Sun (2024). Automata extraction from transformers. Preprint. arXiv:2406.05564.
- Zhong, Liu, Tegmark & Andreas (2023). The clock and the pizza: Two stories in mechanistic explanation of neural networks. *NeurIPS 2023*. arXiv:2306.17844. †
- Zhou, Bradley, Littwin, Razin, Saremi, Susskind, Bengio & Nakkiran (2024a). What algorithms can transformers learn? A study in length generalization (RASP-L). *ICLR 2024*. arXiv:2310.16028.
- Zhou et al. (2024b). Pre-trained large language models use Fourier features to compute addition. *NeurIPS 2024*. arXiv:2406.03445. †
- Zou et al. (2023). Representation engineering: A top-down approach to AI transparency. Preprint. arXiv:2310.01405.
