# Program Representations and Program-Extraction Methods for Neural Networks

Scope: the "program" side of the activation-to-program map. Covers target languages for decompiling learned computation, compiling programs into weights, training networks to be programs, extracting programs, automata and symbolic expressions from trained nets, and theory on which programs nets can express and actually learn. Literature through December 2026.

Verification conventions (read first):
- arxiv.org, and mirror and summary sites, could not be fetched in this session (DNS blocked). Every item below was checked through web-search result pages (arXiv abstract listings, proceedings pages, OpenReview, ICML/ICLR/NeurIPS virtual pages, ACL Anthology) unless marked **[ID from prior knowledge; not re-verified this session]**. Those items are canonical papers and I am confident in them, but the report writer should spot-check them.
- **[FRONTIER 2025–2026]** marks results from 2025–2026.
- **[SECONDARY]** marks claims known only through blogs or summaries, not the primary text.

---

## Q1. What formal languages exist for transformer "programs", and how are programs compiled into weights as ground truth?

### Takeaway
The RASP family is the de facto "assembly language" for transformers. It has grown from the original RASP (2021) into several dialects, each tied to a precise expressivity class and a compiler or decompiler:
- Tracr-compilable RASP
- RASP-L, a learnability-oriented subset
- B-RASP, exactly masked hard attention, which is the star-free languages
- C-RASP, counting logic for softmax attention with length generalization
- ALTA, which adds loops for Universal Transformers
- D-RASP, a 2026 decompilation target

Compiled models (Tracr, ALTA) give exact ground-truth programs. They are unrealistic, though: sparse, no superposition, and huge residual streams. That gap motivates semi-synthetic benchmarks (InterpBench/SIIT, TracrBench) that keep a known high-level program while making the weights look trained.

### Cited Findings
**RASP and its compiler**
- **RASP (Weiss, Goldberg, Yahav, ICML 2021, arXiv 2106.06981).**
  - RASP ("Restricted Access Sequence Processing") is a sequence-processing language whose primitives map onto transformer components:
    - elementwise ops map to MLPs
    - `select`/`aggregate` map to attention patterns and averaging
    - `selector_width` counts selected positions
  - The authors write RASP programs for histograms, sorting and Dyck languages, and use them to predict the number of layers and heads a transformer needs. They report that trained transformers given those budgets learn the tasks, with attention patterns resembling the RASP solution. — [arXiv 2106.06981](https://arxiv.org/abs/2106.06981) **[ID from prior knowledge; not re-verified this session]**
- **Tracr (Lindner, Kramár, Farquhar, Rahtz, McGrath, Mikulik; NeurIPS 2023, arXiv 2301.05062).**
  - A compiler from human-readable RASP programs to decoder-only transformer weights, built as a "laboratory for interpretability" with known ground-truth mechanisms. — [arXiv 2301.05062](https://arxiv.org/pdf/2301.05062)
  - Tracr works through an intermediate "craft" representation.
  - It assigns categorical or numerical encodings to residual-stream subspaces.
  - It includes an experiment that compresses compiled models with a learned linear projection to induce superposition. — [arXiv 2301.05062](https://arxiv.org/abs/2301.05062) **[details from prior knowledge; not re-verified this session]**
- **Tracr vs. trained models (InterpBench).** Tracr models differ markedly from naturally trained ones: "most of their weights and activations are zero, none of their features are in superposition." — [InterpBench, arXiv 2407.14494v3](https://arxiv.org/html/2407.14494v3)

**RASP-L (learnability-oriented subset)**
- **RASP-L (Zhou, Bradley, Littwin, Razin, Saremi, Susskind, Bengio, Nakkiran; ICLR 2024, arXiv 2310.16028).**
  - RASP-L is a restricted RASP meant to capture what causal transformers can represent *simply*.
  - The "RASP-Generalization Conjecture": "Transformers tend to learn a length-generalizing solution if there exists a short RASP-L program that works for all input lengths."
  - Evidence: all tested tasks with short RASP-L solutions length-generalized strongly, and vice versa.
  - Using the conjecture gave "the first instance of strong length generalization on parity and addition for Transformer models trained from scratch."
  - The authors report that Abbe et al.'s min-degree-interpolator model mispredicts OOD behavior. — [ICLR 2024 proceedings](https://proceedings.iclr.cc/paper_files/paper/2024/hash/45ed1a72597594c097152ef9cc187762-Abstract-Conference.html); [arXiv 2310.16028](https://arxiv.org/abs/2310.16028v1)

**B-RASP (exact hard-attention dialect)**
- **B-RASP / masked hard attention (Yang, Chiang, Angluin; NeurIPS 2024, arXiv 2310.13897).**
  - Masked hard-attention transformers with strict masking and no position embeddings recognize exactly the star-free languages, equivalently LTL.
  - B-RASP (Boolean RASP) is the intermediate language. "Unlike with RASP, the correspondence is exact": these transformers can be *decompiled* back into B-RASP.
  - Adding rational sinusoidal position embeddings gives exactly the regular languages in AC0. Without strict masking, the class drops to the stutter-invariant star-free languages. — [arXiv 2310.13897](https://arxiv.org/html/2310.13897v4); [NeurIPS 2024](https://proceedings.neurips.cc/paper_files/paper/2024/hash/13d7f172259b11b230cc5da8768abc5f-Abstract.html)

**C-RASP (counting logic for softmax attention)**
- **C-RASP (Yang & Chiang, "Counting Like Transformers," arXiv 2404.04393; COLM 2024 per prior knowledge).**
  - Introduces the temporal counting logic K_t[#] and the RASP variant C-RASP, and proves them equivalent.
  - C-RASP is "the first variant of RASP that provably compiles into future-masked soft attention transformer encoders with no restrictions on the input length."
  - This improves the prior expressivity lower bound FOC[+;MOD] of Chiang et al. 2023. — [arXiv 2404.04393](https://arxiv.org/pdf/2404.04393); venue **[from prior knowledge]**
- **[FRONTIER 2025–2026] Knee-Deep in C-RASP (Yang, Cadilhac, Chiang; NeurIPS 2025, arXiv 2506.16055).**
  - Transformers that round to fixed precision everywhere except inside attention are expressively equivalent to C-RASP, and the equivalence preserves depth.
  - Deeper C-RASP programs are strictly more expressive, which gives a transformer depth hierarchy. This also holds with RoPE/ALiBi.
  - The hierarchy empirically predicts the depth that NoPE transformers need to length-generalize on sequential-dependency tasks. — [NeurIPS 2025](https://papers.nips.cc/paper_files/paper/2025/hash/354a6e7be4f1a35127746b8147a31bfe-Abstract-Conference.html); [arXiv 2506.16055](https://arxiv.org/abs/2506.16055v1)
- **[FRONTIER 2025–2026] Decidability of C-RASP.** A later paper reports that checking whether the language of a given C-RASP program is nonempty is undecidable. That bears directly on formal verification of programs in this target language. — via search summary of [arXiv 2602.16473](https://arxiv.org/html/2602.16473v1) **[SECONDARY: exact paper and claim not opened; verify]**

**ALTA (loops, Universal Transformers)**
- **ALTA (Shaw, Cohan, Eisenstein, Lee, Berant, Toutanova; TMLR 2025, arXiv 2410.18077).**
  - A programming language and compiler from programs to Transformer weights. It extends RASP/Tracr with dynamic control flow (loops) and targets Universal Transformers.
  - Constructive results: length-invariant parity and addition, and a shift-reduce parser that solves SCAN.
  - It uses ALTA execution traces as intermediate supervision to separate expressibility from learnability.
  - It defines whether a program is *minimal* with respect to a training set. A non-minimal program leaves some compiled parameters under-specified by the data.
  - The language, symbolic interpreter and compiler are released. — [TMLR 2025 (mlanthology)](https://mlanthology.org/tmlr/2025/shaw2025tmlr-alta/); [arXiv 2410.18077](https://arxiv.org/abs/2410.18077)

**Semi-synthetic ground truth (InterpBench / SIIT)**
- **InterpBench / SIIT (Gupta, Arcuschin, Kwa, Garriga-Alonso; NeurIPS 2024 Datasets & Benchmarks, arXiv 2407.14494).**
  - 86 semi-synthetic transformers with known circuits: 85 from applying Strict Interchange Intervention Training (SIIT) to Tracr circuits, including 59 from TracrBench, plus one GPT-2-style model with a simplified IOI circuit. v1 had only 17.
  - SIIT extends IIT by also intervening on low-level components that correspond to no high-level node.
  - SIIT models have "weight distributions much closer to the natural than the Tracr transformer," yet implement a known algorithm. Ablations validate that SIIT yields the intended circuits "even when IIT does not." — [arXiv 2407.14494v3](https://arxiv.org/html/2407.14494v3); [NeurIPS 2024](https://proceedings.neurips.cc/paper_files/paper/2024/hash/a8f7d43ae092d9a5295775eb17f3f4f7-Abstract.html)
  - Author list **[from prior knowledge]**.

**TracrBench (LLM-written RASP programs)**
- **TracrBench (Thurnherr & Scheurer; ICML 2024 Mech Interp Workshop, arXiv 2409.13714).**
  - 121 manually written and LLM-generated, human-validated RASP programs with compiled weights.
  - GPT-4-turbo (20-shot, best-of-5) correctly implemented only 57 of 101 test programs. The authors note LLM performance on RASP is poor compared to Python.
  - Earlier decompiler datasets used random programs that "do not correspond to realistic algorithms." — [arXiv 2409.13714](https://arxiv.org/abs/2409.13714)

**Looped transformers as computers**
- **Looped transformers as programmable computers (Giannou et al., ICML 2023, arXiv 2301.13196).** Hand-constructed looped transformers can emulate a basic instruction-set computer, so a fixed transformer acts as a programmable computer. — [arXiv 2301.13196](https://arxiv.org/abs/2301.13196) **[ID from prior knowledge; not re-verified this session]**

**[FRONTIER 2025–2026] LLM-compiled weights ("weight-space programming")**
- In late 2026, MIT CSAIL researchers (Takehi, Teoh, Zhang, Khattab; blog "Sparks of Weight-Space Programming," 2 Nov 2026) introduced "weight-space programming": a general-purpose LLM writes or edits network weights directly from a natural-language specification, with no gradient descent.
  - Reported example: from game rules, source code and an I/O layout, the LLM ("GPT-6 Astra") wrote a 600→32→32→6 tanh MLP Breakout policy scoring about 517, while PPO scored roughly 15–25. Numbers differ across sources.
  - Treat these as **[SECONDARY]** (blog plus X thread; primary text not seen). — [MIT CSAIL on X](https://x.com/MIT_CSAIL/status/2117695502821269899); [DataCamp summary](https://www.datacamp.com/blog/weight-space-programming); [Medium summary](https://medium.com/@ai4medical/weight-space-programming-when-an-llm-reads-and-writes-neural-network-weights-directly-5e88686dd964)
- A replication (Goworek, Hickey, Nanni, O'Reilly; arXiv 2611.21449; Alan Turing Institute) is titled "Frontier LLMs Compile Programs into Weights and Read Input Layers." It contrasts this with Tracr, which compiles "mechanically," and finds open-weight models "not there yet" at writing or reading weights. — [arXiv 2611.21449](https://arxiv.org/html/2611.21449v1); [Turing Institute](https://www.turing.ac.uk/news/publications/replicating-weight-space-programming-writing-and-reading-neural-network-weights)
- **Spec2Weights (Bhattacharjee et al., arXiv 2611.34711).**
  - Asks when an LLM-written small MLP/CNN/RNN/GNN can be *proved exact in float32*.
  - Reports certifying 12 of 15 written networks, using dynamic programming, SMT and induction.
  - **[SECONDARY/uncertain: indexer dates inconsistent; numbers from abstract snippets only]** — [arXiv 2611.34711](https://arxiv.org/pdf/2611.34711)

### Inferences
- For a verification-minded researcher, the languages form a ladder of precision versus realism:
  - B-RASP: exact two-way compile and decompile, but hard attention only
  - C-RASP: exact characterization of a softmax/fixed-precision subclass, with a depth hierarchy
  - RASP/Tracr: compile-only, unrestricted numerics
  - ALTA: adds loops
  - RASP-L: a heuristic learnability prior rather than a semantics

  C-RASP is currently the best-founded candidate "target language" for decompiling trained softmax transformers, since it has an exact equivalence to a realistic-ish model class. That it is undecidable for nonemptiness (if confirmed) means verifying even decompiled programs is not automatically tractable.
- Compiled or semi-synthetic models are mainly useful as *test oracles* for extraction methods. Their realism gap (no superposition) means success on them is necessary but not sufficient evidence for decompiling trained models.
- Weight-space programming (late 2026) creates a new kind of ground truth: networks written by LLMs, which are neither compiled nor gradient-trained. Its value for interpretability is untested, and the evidence so far is mostly secondary.

### Gaps
- No primary-text check of the C-RASP nonemptiness-undecidability paper. The ID 2602.16473 comes only from a search snippet.
- No primary source seen for the MIT "Sparks of Weight-Space Programming" post. The headline numbers (Breakout 517; MATH-500 7.9%→48.1% for Qwen3.5-0.8B after editing about 0.016% of weights) conflict across secondary sources.
- RASP's claim that trained transformers' attention patterns match RASP predictions is from memory, not re-read.

---

## Q2. Decompilers: can we go from weights back to a program (RASP or code)?

### Takeaway
There are three decompilation regimes, in increasing difficulty and realism:
1. Learned decompilers for Tracr-compiled weights: about 30% exact and over 70% functionally equivalent recovery.
2. **[FRONTIER 2026]** Analytic, exact-under-assumptions decompilation of *trained* small transformers into "D-RASP" plus causal pruning (Huang, Bakalova, Bhattamishra, Merrill, Hahn; ICML 2026). This is the first credible "trained transformer → RASP" pipeline.
3. **[FRONTIER late 2026]** Frontier LLM agents reading small networks' weights and writing equivalent Python.

None of these has been shown on a production-scale language model.

### Cited Findings
**Learned decompilers for Tracr-compiled weights**
- **Neural Decompiling of Tracr Transformers (Thurnherr & Riesen, Univ. Bern; arXiv 2410.00061; Springer LNCS chapter, likely ANNPR 2024).**
  - Builds a dataset of random compilable RASP programs and their Tracr weights, then trains a transformer to map weights to RASP.
  - Results: exact reproductions on more than 30% of test objects; more than 70% of produced programs functionally equivalent to ground truth. — [arXiv 2410.00061](https://arxiv.org/abs/2410.00061); [Springer](https://link.springer.com/chapter/10.1007/978-3-031-71602-7_3)
  - Venue name inferred from the Springer ISBN. **[verify]**
- **LessWrong write-up "Decompiling Tracr Transformers – An interpretability experiment."** Reports 73% of weights translated back into equivalent RASP. Likely the same project. — [LessWrong](https://www.lesswrong.com/posts/ktCrb6utgsGLuBtNy/decompiling-tracr-transformers-an-interpretability)
- **"Inverse Tracr" (W. Baker, Cambridge thesis, Langosco as supervisor).** Frames decompilation as *meta-modeling*: a model takes a transformer's parameters as input and predicts the implemented program. It notes that Tracr can't natively compile arbitrarily many programs, which limits training data. — [Inverse Tracr PDF](https://william-baker.github.io/Inverse_Tracr.pdf)
  - The separate Langosco et al. 2024 meta-model work interprets *activations* with fine-tuned LLMs, not weight-to-program. **[SECONDARY]** — [search context via arXiv 2410.02472](https://arxiv.org/pdf/2410.02472v1)

**[FRONTIER 2025–2026] Decompiling trained transformers to D-RASP**
- **"Discovering Interpretable Algorithms by Decompiling Transformers to RASP" (Xinting Huang, Aleksandra Bakalova, Satwik Bhattamishra, William Merrill, Michael Hahn; ICML 2026; arXiv 2602.08857).**
  - Step 1 reparameterizes a GPT-2-style transformer into a D-RASP ("Decompiled RASP") program. The program exactly preserves input-output behavior under a *linearization assumption for LayerNorm*, but it is exponentially large.
  - Step 2 prunes causally unnecessary steps to reach short, readable programs.
  - Main finding, on small transformers trained on algorithmic and formal-language tasks: length-generalizing models often implement simple, discrete RASP algorithms. — [ICML 2026 poster](https://icml.cc/virtual/2026/poster/64112); [alphaXiv 2602.08857](https://www.alphaxiv.org/abs/2602.08857); [Hahn bibtex](https://www.mhahn.info/bibtexbrowser.php?key=huang2026discoveringinterpretablealgorithmsdecompiling&bib=hahn.bib)
  - Per-task success rates were not retrievable. **[see Gaps]**

**[FRONTIER late 2026] LLM agents reading weights into Python**
- In the weight-space-programming replication (arXiv 2611.21449), two AI agents independently translated a Breakout network into Python.
  - Both programs chose the same move as the network in 100% of 49,189 tested game states, and averaged 502.9 points over 1,000 games, "exactly as the network does."
  - The authors find that earlier models could write a strong policy as Python a generation before they could write it as weights.
  - Caveat: the decompiled network was itself *LLM-written*, not gradient-trained. A summary notes it essentially predicts the ball's landing position. — [arXiv 2611.21449](https://arxiv.org/abs/2611.21449)
- A security write-up reports a reverse-engineered "15-line Python program built from standard gates" matching a network on all 4,400 possible frames. **[SECONDARY; network provenance unclear]** — [Cyera Research](https://www.cyera.com/research/sparks-of-weight-space-programming-or-just-exploit-engineering)
- **Skeptical counterpoint (arXiv 2611.08070).** "Can an LLM Actually Reason and Program about Neural Network's Weights or is it just memorization on steroids?" argues that weight-editing reports need careful evaluation if a model cannot reliably recover from weights alone what a network was trained to do. **[SECONDARY]** — [arXiv 2611.08070](https://arxiv.org/pdf/2611.08070)

### Inferences
- Huang et al. 2026 is the closest existing realization of "decompile a trained transformer into a formal program." Its two-stage design (exact but huge translation, then causal pruning) is notable: the *faithfulness* guarantee comes from the exact reparameterization, and the *readability* comes from causal-abstraction-style pruning.
  - The LayerNorm linearization assumption, and the reliance on length-generalizing small models, are its main scope limits.
- Learned decompilers trained on Tracr inherit Tracr's realism gap. Applied to SIIT-trained or naturally trained models, their accuracy would likely drop (not tested in sources found).

### Gaps
- Per-task success rates, model sizes and failure modes of the D-RASP decompiler: the full text was not reachable.
- No evidence found of any decompiler applied to a model larger than small, task-specific transformers, or to a pretrained LM.
- Whether LLM agents can decompile *gradient-trained* (not LLM-written) networks into exact Python is not established in the sources found.

---

## Q3. Training networks to *be* programs (interpretable-by-construction)

### Takeaway
Three approaches constrain training so the result is directly readable:
1. **Discrete program-shaped architectures.** Learning Transformer Programs (2023) and Adaptive Transformer Programs (ICLR 2025) produce Python mechanically.
2. **Causal-structure-inducing objectives.** IIT/SIIT align a trained net to a given program.
3. **[FRONTIER 2025–2026] Extreme weight sparsity.** OpenAI's weight-sparse transformers give roughly 16x smaller circuits on simple Python-code tasks, plus "bridges" to dense models.

All trade capability for readability, and none yet scales to frontier models.

### Cited Findings
- **Learning Transformer Programs (Friedman, Wettig, Chen; NeurIPS 2023 oral; arXiv 2306.01128).**
  - A modified Transformer, constrained so that any parameter setting corresponds to a discrete, human-readable program, is trained with gradient descent and "deterministically mapped to a program in a human-readable programming language, like Python."
  - Tasks: in-context learning, sorting, Dyck, plus NLP tasks (text classification, NER).
  - Programs perform "on par with standard Transformers of comparable size," and the Python can be debugged with standard tools. — [NeurIPS 2023](https://proceedings.neurips.cc/paper_files/paper/2023/hash/995f693b73050f90977ed2828202645c-Abstract.html); [arXiv 2306.01128](https://arxiv.org/abs/2306.01128v2)
- **[FRONTIER 2025–2026] Adaptive Transformer Programs (ICLR 2025).** Builds on Transformer Programs with a "Smooth Transition Mechanism" and "Uncertainty-Aware Attention" to improve conversion into interpretable programs. — [ICLR 2025 paper PDF](https://proceedings.iclr.cc/paper_files/paper/2025/file/9d5609613524ecf4f15af0f7b31abca4-Paper-Conference.pdf)
  - Authors and quantitative results not retrieved. **[verify]**
- **IIT (Geiger et al., ICML 2022, arXiv 2112.00826) and SIIT (InterpBench).** Train networks so that interventions on aligned components match a given high-level causal program, giving models that implement a *specified* program with realistic-looking weights. — [InterpBench arXiv 2407.14494v3](https://arxiv.org/html/2407.14494v3)
  - IIT ID **[from prior knowledge]**.

**[FRONTIER 2025–2026] Weight-sparse transformers (OpenAI)**
- **"Weight-sparse transformers have interpretable circuits" (Gao, Rajaram, Coxon, Govande, Baker, Mossing; arXiv 2511.13653, 17 Nov 2025; ICML 2026, PMLR 306:33483–33513).**
  - Trains transformers in which most weights are zero, with the sparsest about 1 in 1000 nonzero, pretrained on Python code.
  - Prunes the model to isolate per-task circuits for hand-crafted binary-choice tasks.
  - Sparse-model circuits are "roughly 16-fold smaller at any given loss" than dense ones.
  - Higher sparsity improves interpretability but costs capability (a Pareto frontier).
  - Scaling "beyond tens of millions of nonzero parameters while preserving interpretability remains a challenge," and the method produces "de novo" models that are expensive to train and deploy. — [arXiv 2511.13653](https://arxiv.org/abs/2511.13653); [PMLR](https://proceedings.mlr.press/v306/gao26w.html); [OpenAI PDF](https://cdn.openai.com/pdf/41df8f28-d4ef-43e9-aed2-823f9393e470/circuit-sparsity-paper.pdf)
  - Analyzed circuits include closing a string with the matching quote type, bracket-nesting depth (embed open-bracket into detector channels, sum via an attention head, threshold), and variable-type tracking.
  - "Bridges" (linear encoder/decoder maps per sublayer) translate between sparse and dense model activations. The authors call these preliminary. — [arXiv HTML 2511.13653v1](https://arxiv.org/html/2511.13653v1); [LessWrong/AF post](https://www.alignmentforum.org/posts/yQMQXFAK4mfJjHBpN/weight-sparse-transformers-have-interpretable-circuits); mechanism details **[SECONDARY from reviews]**
- **[FRONTIER 2026] "The parameters in weight-sparse transformers are interpretable" (NeurIPS 2026; ICML 2026 workshop listing).** Reports that 17–35% of nonzero weights in sparse transformers are individually interpretable, versus 5–9% in dense models. — [NeurIPS 2026 poster](https://neurips.cc/virtual/2026/poster/150805); [ICML 2026](https://icml.cc/virtual/2026/79445)
  - Authors not retrieved. **[verify]**
- **KANs (Liu et al., arXiv 2404.19756; ICLR 2025).** Kolmogorov-Arnold Networks put learnable univariate activations on edges, so trained networks can be "symbolified" into closed-form formulas. This is a route to symbolic programs for small scientific-regression problems. — [arXiv 2404.19756](https://arxiv.org/abs/2404.19756) **[ID and venue from prior knowledge; not re-verified this session]**

### Inferences
- Gao et al. move the "program" from a separate language into the sparse computational graph itself: a circuit of about tens of nonzero edges *is* the program. Compiling that graph to code would be mechanical, but nobody has reported doing so end to end in the sources found.
- Interpretable-by-construction methods sidestep superposition rather than solving it. Their relevance to decompiling existing dense frontier models depends on bridge methods (Gao et al.'s dense↔sparse bridges), which are preliminary.

### Gaps
- No 2026 result found that scales Transformer Programs or weight-sparse training to frontier-capability LMs.
- Exact task list and count for Gao et al. One secondary source says about 20 tasks; unconfirmed.

---

## Q4. Formal-language theory: what can transformers express and learn, and what shape do learned programs take?

### Takeaway
Fixed-precision or log-precision transformers sit in (uniform) TC0, which makes them shallow, parallel circuits. They therefore cannot exactly run inherently sequential computations (e.g., NC1-complete automata such as S5 word problems) without chain-of-thought (CoT). Empirically and theoretically, trained transformers learn *parallel "shortcut" programs*:
- O(log T)-depth simulations of any automaton, or O(1) depth for solvable ones via Krohn–Rhodes
- these shortcuts are brittle out of distribution

The learnability theory (RASP-L conjecture, Limit Transformers/C-RASP, sensitivity/sharpness) predicts which programs are *actually learned*: short, low-sensitivity, length-uniform programs in RASP-like languages. Decompiled programs should be expected to look like parallel prefix/counting programs, not step-by-step state machines.

### Cited Findings
- **Strobl, Merrill, Weiss, Chiang, Angluin, "What Formal Languages Can Transformers Express? A Survey" (TACL 2024; arXiv 2311.00208).** Unifies expressivity results across attention variants (hard/soft, precision, positional encodings) via circuit-complexity and logic characterizations, including FO/LTL, FOC[+;MOD] and TC0. — [arXiv 2311.00208](https://arxiv.org/abs/2311.00208) **[ID from prior knowledge; not re-verified this session]**
- **Hahn 2020, "Theoretical Limitations of Self-Attention in Neural Sequence Models" (TACL; arXiv 1906.06755).** Hard-attention transformers cannot recognize PARITY or 2-DYCK for unbounded lengths. For soft attention, output sensitivity to single-input changes decays with length. — [arXiv 1906.06755](https://arxiv.org/abs/1906.06755) **[ID from prior knowledge; not re-verified this session]**
- **Merrill & Sabharwal, "The Parallelism Tradeoff: Limitations of Log-Precision Transformers" (TACL 2023; arXiv 2207.00729).**
  - Log-precision transformers are in uniform TC0, so they cannot solve problems outside TC0 (e.g., NC1-complete ones) unless TC0 = NC1.
  - Companion work shows CoT with linear or polynomial steps extends power to regular languages or P (Merrill & Sabharwal, ICLR 2024, arXiv 2310.07923). — [arXiv 2207.00729](https://arxiv.org/abs/2207.00729); [arXiv 2310.07923](https://arxiv.org/abs/2310.07923) **[IDs from prior knowledge; not re-verified this session]**
- **Liu, Ash, Goel, Krishnamurthy, Zhang, "Transformers Learn Shortcuts to Automata" (ICLR 2023 oral; arXiv 2210.10749).**
  - Low-depth transformers can simulate any finite-state automaton by hierarchically reparameterizing its recurrent dynamics: O(log T)-depth, polynomial-size solutions for all automata.
  - O(1)-depth simulators exist for automata whose transformation semigroups have only solvable groups, via Krohn–Rhodes decomposition.
  - Synthetic experiments: standard training finds such shortcuts, but they are brittle out of distribution. — [arXiv 2210.10749](https://arxiv.org/abs/2210.10749); [ICLR 2023](https://iclr.cc/virtual/2023/poster/11118)
- **[FRONTIER 2025–2026] Huang et al., "A Formal Framework for Understanding Length Generalization in Transformers" (ICLR 2025; arXiv 2410.02140).**
  - Defines a "Limit Transformer" aggregating a family of transformers across lengths. Under idealized inference, functions expressible by a Limit Transformer (including C-RASP-definable ones) are guaranteed to length-generalize.
  - Experiments match predicted successes and failures. A later paper notes no quantitative sample-size bounds were given. — [ICLR 2025](https://proceedings.iclr.cc/paper_files/paper/2025/hash/928170bcb050fe64a63fe781b82265aa-Abstract-Conference.html); [arXiv 2410.02140](https://arxiv.org/pdf/2410.02140.pdf); follow-up [Length Generalization Bounds, arXiv 2603.02238](https://arxiv.org/html/2603.02238v1)
- **Hahn & Rofin, "Why are Sensitive Functions Hard for Transformers?" (ACL 2024, Best Paper; arXiv 2402.09963).**
  - Transformers that express highly sensitive functions (e.g., PARITY) are isolated in parameter space, and the corresponding minima are very sharp.
  - Small perturbations yield much lower-sensitivity functions on long inputs.
  - This explains a learned bias toward low-sensitivity programs. — [ACL Anthology 2024.acl-long.800](https://aclanthology.org/2024.acl-long.800); [arXiv 2402.09963](https://arxiv.org/abs/2402.09963v1)
- **[FRONTIER 2025–2026] "Softmax Transformers are Turing-Complete" (Jiang, Hahn, Zetzsche, Lin; ICLR 2026 oral; arXiv 2511.20038).**
  - Length-generalizable softmax CoT transformers are Turing-complete, proved via a CoT extension of C-RASP.
  - Over arbitrary alphabets, causal-masked CoT C-RASP fails, e.g. on palindromes. Adding relative positional encodings restores Turing-completeness. — [arXiv 2511.20038](https://arxiv.org/abs/2511.20038v1); [ICLR 2026](https://proceedings.iclr.cc/paper_files/paper/2026/hash/48c218b01802a712ee8d7243d27fd9cf-Abstract-Conference.html)
- **Learnability/simplicity-bias background.**
  - Delétang et al. 2023, "Neural Networks and the Chomsky Hierarchy" (ICLR 2023, arXiv 2207.02098): transformers fail to generalize on many non-regular tasks without memory augmentation. — [arXiv 2207.02098](https://arxiv.org/abs/2207.02098) **[from prior knowledge]**
  - Bhattamishra et al. 2023 (ACL 2023, arXiv 2211.12316): simplicity bias toward low-sensitivity sparse Boolean functions. — [arXiv 2211.12316](https://arxiv.org/abs/2211.12316) **[from prior knowledge]**
- **[FRONTIER 2026] Interaction with mechanistic extraction.** Huang et al. 2026 (D-RASP decompiler; see Q2), from the same group as the Limit-Transformer theory, empirically confirms that length-generalizing transformers implement simple RASP programs. That supports the theory's prediction about the *form* of learned programs. — [ICML 2026 poster](https://icml.cc/virtual/2026/poster/64112)

### Inferences
- **The form of learned programs.** Theory and experiments together suggest that a transformer's learned "program" for a sequential task is typically:
  - a constant- or log-depth *parallel* algorithm: prefix sums or counts, Krohn–Rhodes-style cascades, select/aggregate lookups
  - not a recurrent state-update loop

  So a states-and-transitions framing has to treat "state" as something reconstructed in parallel at each position (e.g., via counting), *not* carried step to step. The exceptions are CoT/looped architectures and RNNs/SSMs.
- **Expect approximations.** Shortcut programs are frequently correct only within the training length or distribution (Liu et al.), so extracted programs may be "approximately correct on-distribution" rather than the intended algorithm. For verification this matters: a decompiled program must be checked against the *network*, not against the task specification.
- **A natural target language exists.** C-RASP plus its depth hierarchy gives a principled bound on what a decompiler should look for at a given depth.

### Gaps
- Theory mostly covers formal-language recognition with idealized precision. There is little on what programs pretrained LMs learn for natural-language subtasks.
- No source found that quantitatively ties sharpness/sensitivity to *which of several equivalent programs* SGD selects.

---

## Q5. Automata and rule extraction (RNNs → transformers)

### Takeaway
Rule extraction is a 30-year-old field with three generations:
1. **Clustering/quantization of RNN hidden states into DFAs** (Omlin & Giles 1996), reviewed by Andrews et al. 1995 and Jacobsson 2005.
2. **Query-based active learning** (L*-style) with the network as oracle (Weiss et al. 2018), extended to weighted/probabilistic automata (Ayache et al. 2018; Okudono et al. 2020; Weiss et al. 2019).
3. **2024–2025 extensions to transformers** (Adriaensen & Maene; Zhang, Wei & Sun).

Extraction succeeds for small regular languages (tens to hundreds of states). It is a *black-box behavioral* abstraction and doesn't establish that the network's mechanism *is* that automaton.

### Cited Findings
- **Andrews, Diederich & Tickle 1995** (Knowledge-Based Systems 8(6)). Survey and taxonomy of rule extraction: decompositional (unit-level), pedagogical (black-box input-output) and eclectic. — [DOI 10.1016/0950-7051(96)81920-4](https://doi.org/10.1016/0950-7051(96)81920-4) **[from prior knowledge; not re-verified this session]**
- **Omlin & Giles 1996**, "Extraction of rules from discrete-time recurrent neural networks" (Neural Networks 9(1)). Partition the hidden-state space (quantization), build a DFA by breadth-first exploration, then minimize it. Extracted DFAs sometimes generalize better than the source network on longer strings. — [DOI 10.1016/0893-6080(95)00086-0](https://doi.org/10.1016/0893-6080(95)00086-0) **[from prior knowledge; not re-verified this session]**
- **Jacobsson 2005**, "Rule extraction from recurrent neural networks: A taxonomy and review" (Neural Computation 17(6)). Categorizes RNN extraction by state-space quantization, state generation, network abstraction and minimization. Notes the field's lack of scaling and evaluation standards. — [DOI 10.1162/0899766053630350](https://doi.org/10.1162/0899766053630350) **[from prior knowledge; not re-verified this session]**
- **Weiss, Goldberg, Yahav 2018**, "Extracting Automata from Recurrent Neural Networks Using Queries and Counterexamples" (ICML 2018; arXiv 1711.09576).
  - Angluin's L* with the RNN as membership oracle. Equivalence queries are answered by abstraction-refinement of the RNN state space.
  - Extracts DFAs from LSTM/GRU on Tomita-like and other regular languages, and finds counterexamples showing networks that had *not* learned the intended language despite high test accuracy. — [arXiv 1711.09576](https://arxiv.org/abs/1711.09576) **[ID from prior knowledge; not re-verified this session]**
- **Weighted/spectral extraction:**
  - **Ayache, Eyraud & Goudian 2018** ("Explaining black boxes on sequential data using weighted automata," ICGI 2018; arXiv 1810.05741). Spectral learning of WFAs from RNN outputs. — [arXiv 1810.05741](https://arxiv.org/abs/1810.05741) **[ID from prior knowledge; not re-verified this session]**
  - **Okudono, Waga, Sekiyama, Hasuo** (AAAI 2020; arXiv 1904.02931). Extracts a WFA from a real-output RNN using Balle–Mohri WFA learning, an L* extension. Equivalence queries are answered by regression (Gaussian process or kernel ridge) on the RNN state space. Framed as a weighted extension of Weiss et al. — [AAAI](https://ojs.aaai.org/index.php/AAAI/article/view/5977); [arXiv 1904.02931](https://arxiv.org/abs/1904.02931v3)
- **[FRONTIER 2024–2025] Transformers:**
  - **Adriaensen & Maene (KU Leuven), "Extracting Finite State Machines from Transformers"** (ICML 2024 Mech Interp Workshop; arXiv 2410.06045; v2 Sept 2025 retitled "Extracting Moore Machines from Transformers using Queries and Counterexamples"). Extends L* to extract Moore machines from transformers trained on regular languages. When a transformer has generalized, the target machine's states appear as *directions* in the output layer. Gives tighter lower bounds on transformer trainability for regular languages, when finitely many symbols determine state. — [arXiv 2410.06045](https://arxiv.org/abs/2410.06045v1); [mlanthology](https://mlanthology.org/icmlw/2024/adriaensen2024icmlw-extracting)
  - **Zhang, Wei & Sun (Peking Univ.), "Automata Extraction from Transformers"** (arXiv 2406.05564, June 2024). Extracts DFAs from encoder-only transformers by abstracting the transformer into a deterministic continuous-state automaton, then aligning representations with automaton states. — [arXiv 2406.05564](https://arxiv.org/abs/2406.05564v1)

### Inferences
- These methods mostly produce *behavioral* (pedagogical) models. Weiss et al. also use the state-space abstraction as an equivalence oracle, which is mechanistic grounding. Under the causal-abstraction lens, an extracted DFA is a candidate high-level model whose alignment to activations still has to be tested.
- The "states as output-layer directions" observation (Adriaensen & Maene) connects automata extraction to linear-representation and belief-state findings (Q7): the automaton's state is linearly decodable.
- Extraction scales with the *target automaton's* size and the alphabet, not network size. That makes it attractive for verification of narrow behaviors but unsuited to open-ended LM behavior, where no small automaton exists.

### Gaps
- No source found quantifying the largest automaton reliably extracted from a trained transformer. Weiss et al.'s RNN experiments yielded DFAs of up to hundreds or thousands of states for imperfect networks (from memory; unverified).
- No 2026 transformer-automata extraction paper beyond the 2025 Adriaensen & Maene revision was found.

---

## Q6. Program synthesis via interpretability, symbolic distillation and agentic extraction

### Takeaway
- **MIPS (2024).** The most explicit "network → executable code" pipeline on trained models. It solved 32 of 62 small RNN tasks via integer autoencoding into a finite-state machine plus symbolic regression.
- **Symbolic distillation** (Cranmer et al. 2020; KANs) recovers closed-form formulas in scientific settings.
- **[FRONTIER 2026] LLM agents.** Agents now explain localized circuits (HyVE: up to 79% component-tag accuracy on semi-synthetic circuits) and can translate small networks into Python.
- Validation, not hypothesis generation, is the bottleneck everywhere.

### Cited Findings
**MIPS**
- **MIPS: Michaud, Liao, Lad, Liu, Mudide, Loughridge, Guo, Kheirkhah, Vukelić, Tegmark**, "Opening the AI black box: program synthesis via mechanistic interpretability" (arXiv 2402.05110, Feb 2024; journal version "Opening the AI Black Box: Distilling Machine-Learned Algorithms into Code," *Entropy*, Dec 2024).
  - Pipeline: train RNN → simplify network → extract FSM with an integer autoencoder → Boolean or integer symbolic regression.
  - The integer-lattice step handles hidden-state lattices that are affinely deformed and sparsely populated.
  - On 62 algorithmic RNN-learnable tasks, MIPS solved 32, including 13 GPT-4 did not; GPT-4 solved 30. Described as complementary and as "a modest first step" toward fully automated mechanistic interpretability. — [arXiv 2402.05110](https://arxiv.org/pdf/2402.05110); [PMC (Entropy)](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11727218/); [IAIFI summary](https://research.iaifi.org/posts/opening-the-ai-black-box-program-synthesis-via-mechanistic-interpretability)
  - Note: one search-summary claimed no Entropy publication. The PMC/MIT DSpace records indicate one exists (Entropy, Dec 2024).

**Symbolic distillation**
- **Cranmer et al. 2020**, "Discovering Symbolic Models from Deep Learning with Inductive Biases" (NeurIPS 2020; arXiv 2006.11287). Train a GNN with sparsity-inducing inductive biases, then fit symbolic regression to internal message functions. Recovers known force laws and a new dark-matter-halo formula. — [arXiv 2006.11287](https://arxiv.org/abs/2006.11287) **[ID from prior knowledge; not re-verified this session]**

**Automated interpretability agents**
- **MAIA (Shaham et al., ICML 2024; arXiv 2404.14394).** A multimodal LM agent with a tool API for running experiments on vision-model components: feature description, spurious-feature removal, failure identification. It writes *code for experiments*, not programs replicating the model. — [arXiv 2404.14394](https://arxiv.org/abs/2404.14394) **[ID from prior knowledge; not re-verified this session]**
- **[FRONTIER 2026] HyVE (Khan, Kohli, Yao, Sun, Yao), "Can Language Model Agents be Helpful Circuit Explainers in Mechanistic Interpretability?"** (Findings of EMNLP 2026; arXiv 2606.24026).
  - A Hypothesize-Validate-Explain agent that writes Python observation and validation code.
  - Introduces AgenticInterpBench: 84 semi-synthetic transformer circuits with 163 component annotations.
  - Up to 79% component-tag and 83% task accuracy. Includes a case study on three-operand addition in Llama-3-8B.
  - Failures concentrate in validation (incomplete plans, Python/tensor bugs). "Reliable validation remains the key obstacle." — [ACL Anthology](https://aclanthology.org/2026.findings-emnlp.725/); [arXiv 2606.24026](https://arxiv.org/pdf/2606.24026)
- **[FRONTIER 2026] Agent-memorization caveat.** A related paper warns that agents may *recall* published component roles instead of deriving them experimentally, inflating apparent performance. **[SECONDARY]** — [arXiv 2602.18458 "The Story is Not the Science"](https://arxiv.org/pdf/2602.18458)
- **[FRONTIER late 2026] Weight-space programming agents.** Agents translated an (LLM-written) Breakout MLP into Python with 100% action agreement on 49,189 states (see Q2). An "interpretable weight-space programming" variant has an LLM agent build interpretable models by programming weights and features explicitly in code. — [arXiv 2611.21449](https://arxiv.org/abs/2611.21449); [alphaXiv iWSP listing](https://www.alphaxiv.org/abs/2611.interpretable-weight-space-programming) **[SECONDARY; ID format of the iWSP listing is irregular, verify]**
- **TracrBench.** LLMs are weak at writing RASP compared to Python: GPT-4-turbo got 57 of 101 correct. So LLM-agent decompilation into RASP-family languages may lag decompilation into Python. — [arXiv 2409.13714](https://arxiv.org/abs/2409.13714)

### Inferences
- MIPS's success depends on RNN hidden states lying on an (affinely deformed) integer lattice, i.e., discrete, low-dimensional state. That is the regime where a "states and transitions" program literally exists. Tasks needing continuous or superposed state are where it fails (inferred; no failure taxonomy retrieved).
- The 2026 shift is from *humans plus tools* to *agents writing code*. But the field's own evaluations (HyVE, "Story is Not the Science") say generated programs or explanations must be validated causally or behaviorally. This is the same faithfulness problem that causal abstraction formalizes.

### Gaps
- MIPS's per-task failure analysis was not retrieved, since full text was blocked.
- No source found reporting an agent producing executable code equivalent to a circuit inside a pretrained LM (as opposed to explaining it).

---

## Q7. Dynamical systems and computational mechanics: "the program" as states and transitions

### Takeaway
Two mature formalisms treat the learned program as a state machine:
1. **Dynamical-systems reverse engineering** of RNNs. Fixed and slow points plus linearized dynamics form a continuous-state "program": attractors are memory, and input-driven transitions between them are computation. Its topology is universal across architectures.
2. **Computational mechanics.** Transformers trained on HMM-generated data linearly represent *Bayesian belief states* over the data's hidden states (mixed-state presentation of the ε-machine). The "program" is the optimal filter.
   - **[FRONTIER 2025–2026]** Follow-ups show how attention implements this filter, that representations factor across independent latent processes, and that pretrained LLMs build such geometry in context.

The Othello-GPT line is the "world model" version: board state is (linearly) decodable and causally used.

### Cited Findings
**Dynamical-systems reverse engineering of RNNs**
- **Sussillo & Barak 2013**, "Opening the Black Box: Low-Dimensional Dynamics in High-Dimensional Recurrent Neural Networks" (Neural Computation 25(3)). Numerically finds fixed and slow points by minimizing |F(h)−h|², then linearizes around them. Shows how trained RNNs implement tasks such as 3-bit flip-flop memory and sine generation via attractors and saddle-mediated transitions. — [DOI 10.1162/NECO_a_00409](https://doi.org/10.1162/NECO_a_00409) **[from prior knowledge; not re-verified this session]**
- **Maheswaranathan, Williams, Golub, Ganguli, Sussillo 2019**, "Reverse engineering recurrent networks for sentiment classification reveals line attractor dynamics" (NeurIPS 2019; arXiv 1906.10720). Sentiment RNNs (LSTM, GRU, others) integrate evidence along an approximately 1-D line attractor, with input-dependent "kicks." — [arXiv 1906.10720](https://arxiv.org/abs/1906.10720) **[from prior knowledge; not re-verified this session]**
- **Maheswaranathan, Williams, Golub, Ganguli, Sussillo 2019**, "Universality and individuality in neural dynamics across large populations of recurrent networks" (NeurIPS 2019; arXiv 1907.08549). Representational *geometry* varies across architectures, but fixed-point *topology* and linearized dynamics are largely universal across RNNs trained on the same task. — [arXiv 1907.08549](https://arxiv.org/abs/1907.08549) **[from prior knowledge; not re-verified this session]**

**Computational mechanics and belief states**
- **Shai, Marzen, Teixeira, Gietelink Oldenziel, Riechers 2024**, "Transformers represent belief state geometry in their residual stream" (NeurIPS 2024; arXiv 2405.15943, revised Feb 2025). Belief states over a generating HMM's hidden states, including fractal mixed-state-presentation geometry, are linearly embedded in the residual stream. — [arXiv 2405.15943](https://arxiv.org/pdf/2405.15943)
  - Author list and venue **[from prior knowledge]**.
- **[FRONTIER 2025] Piotrowski et al., "Constrained belief updates explain geometric structures in transformer representations"** (ICML 2025; arXiv 2502.01954). A mechanistic account of how attention implements the (parallelizable, constrained) belief-update function. — [arXiv 2502.01954](https://arxiv.org/pdf/2502.01954)
  - Venue per citing papers **[SECONDARY]**.
- **[FRONTIER 2026] Shai, Riechers et al., "Transformers learn factored representations"** (arXiv 2602.02385; ICML 2026, PMLR 306:109734–109764).
  - Compares an exponential product-space belief representation with a linear-size factored one in orthogonal subspaces.
  - Transformers adopt the factored geometry when latent factors are conditionally independent.
  - When they are not, transformers *first* learn a lossy factored representation and later expand dimensionality, which suggests an inductive bias toward factorization. — [arXiv 2602.02385](https://arxiv.org/abs/2602.02385); [PMLR](https://proceedings.mlr.press/v306/shai26a.html)
- **[FRONTIER 2026] Balcells et al., "Large Language Models Develop Belief State Geometry In-Context"** (arXiv 2609.17376). Production-scale LLMs prompted with HMM-generated sequences develop linearly decodable belief-state geometry *in context*, and the subspace is causally relevant. — [arXiv 2609.17376](https://arxiv.org/pdf/2609.17376)
  - Venue (NeurIPS 2026) unconfirmed. **[SECONDARY]**
- **[FRONTIER 2026] Further work:**
  - "Planting a Latent Variable in Natural-Looking Text" (arXiv 2608.26887): small transformers on generated natural-looking text track the latent's belief state. Evidence is correlational. — [arXiv 2608.26887](https://arxiv.org/html/2608.26887)
  - "Beliefs in feedback" (arXiv 2611.02047): factored belief representations of interacting agents. — [arXiv 2611.02047](https://arxiv.org/html/2611.02047)

**World models (Othello-GPT)**
- **Li et al. 2023**, "Emergent World Representations" (ICLR 2023; arXiv 2210.13382). A GPT trained on Othello move sequences has a board-state representation recoverable by *nonlinear* probes, and intervening on it changes predictions. — [arXiv 2210.13382](https://arxiv.org/abs/2210.13382) **[ID from prior knowledge; not re-verified this session]**
- **Nanda, Lee, Wattenberg 2023**, "Emergent Linear Representations in World Models of Self-Supervised Sequence Models" (BlackboxNLP 2023; arXiv 2309.00941). The board is *linearly* represented as "mine/theirs" relative to the current player, and linear interventions steer the model. — [arXiv 2309.00941](https://arxiv.org/abs/2309.00941) **[ID from prior knowledge; not re-verified this session]**

### Inferences
- Belief-state geometry gives the cleanest *formal* definition of "the program's state" for a next-token predictor: the mixed-state presentation of the data's ε-machine. "The program" is then the update map. That map is fixed by the data distribution, not by the network, so it says *what* is computed rather than *how*.
- Piotrowski et al. 2025 supply the "how" for attention. This matches the Q4 picture: transformers implement belief updates in a parallelizable, constrained form, not as a sequential HMM forward pass.
- For RNNs, fixed-point topology is the architecture-invariant "program" (universality), while geometry is implementation detail. That is a concrete instance of the "many implementations, one program" non-uniqueness problem (see Q8).

### Gaps
- No source found that compiles a belief-state or fixed-point analysis into an *executable, verifiable* program artifact, as opposed to a geometric description.
- 2026 Simplex follow-ups beyond those listed may exist. Only search snippets were seen.

---

## Q8. "Program" in parameter space, and non-uniqueness (SLT and equivalence)

### Takeaway
Singular learning theory (SLT) gives a formal bridge: programs, as Turing-machine codes, correspond to *singularities* of a smooth loss landscape. Functionally equivalent programs can sit at geometrically different singularities that the Bayesian posterior distinguishes. That formalizes why "which program did the network learn" is an implementation-level question beyond input-output behavior. **[FRONTIER 2026]** work defines "interpretive equivalence" to compare mechanistic interpretations across networks.

### Cited Findings
- **Clift, Murfet, Wallbridge 2021**, "Geometry of Program Synthesis" (arXiv 2103.16080). Introduces the view that programs are singularities of analytic functions on a continuous relaxation of program space. — [arXiv 2103.16080](https://arxiv.org/abs/2103.16080)
- **[FRONTIER 2025] Murfet & Troiani, "Programs as Singularities"** (arXiv 2504.08075, 10 Apr 2025; cs.LO/cs.LG/math.LO).
  - Embeds discrete Turing-machine codes into a smooth family of noisy codes, with a potential whose critical points are the Turing machines. The potential is the negative log-likelihood of a statistical model.
  - Claim: two algorithms with the same predictive function can be singularities with *different local geometry*, so the Bayesian posterior can discriminate implementations that a purely functional view merges. Connected to SLT's Occam's razor. — [arXiv 2504.08075](https://arxiv.org/abs/2504.08075)
- **[FRONTIER 2026] Sun & Toneva, "Tracking Equivalent Mechanistic Interpretations Across Neural Networks"** (ICLR 2026; arXiv 2603.30002).
  - Defines *interpretive equivalence*: two interpretations are equivalent if all their possible implementations are equivalent.
  - Gives necessary and sufficient conditions in terms of representation similarity, with an estimation algorithm tested on transformers. — [ICLR 2026](https://proceedings.iclr.cc/paper_files/paper/2026/hash/412e7a0143cb33d3a7a9b6abe8d90470-Abstract-Conference.html); [arXiv 2603.30002](https://arxiv.org/abs/2603.30002v1)
- **ALTA's minimality notion.** A non-minimal program leaves compiled parameters under-specified by the training data. This is a compiler-side formalization of how training data underdetermines the implemented program. — [arXiv 2410.18077](https://arxiv.org/abs/2410.18077)
- **Identifiability critique (2025).** "Everything, Everywhere, All at Once: Is Mechanistic Interpretability Identifiable?" (arXiv 2502.20914) appeared in search alongside Sun & Toneva. It addresses non-uniqueness of circuit/algorithm explanations. **[content not retrieved; ID from search listing]** — [arXiv 2502.20914](https://arxiv.org/pdf/2502.20914)

### Inferences
- Murfet & Troiani supply the parameter-space formalism the researcher's "program" concept needs: a learned program is a (degenerate) critical locus, and its local geometry (e.g., learning coefficient) carries implementation information. Measuring that in real networks (Timaeus-style LLC estimation) is a separate empirical program not covered here.
- Non-uniqueness has three layers:
  1. many weight settings implement one program (symmetries, degeneracy)
  2. many programs compute one function (Murfet & Troiani)
  3. many interpretations fit one network (Sun & Toneva; the identifiability critique)

  Any decompiler must fix a canonical form or an equivalence relation, the way D-RASP pruning picks a "minimal" program.

### Gaps
- No source found that empirically recovers a Turing-machine-like program from a trained network via SLT quantities.
- Only titles and abstracts seen for the identifiability paper.

---

## Q9. What is the largest or most complex program actually extracted end to end from a trained model, and what are the obstacles?

### Takeaway
As of December 2026, every *end-to-end* extraction of an executable or formal program from a gradient-trained network involves small, task-specific models:
- MIPS: small RNNs, 32 of 62 tasks
- Weiss et al.: DFAs from RNNs on regular languages
- Huang et al. 2026: small length-generalizing transformers decompiled to D-RASP
- Learning Transformer Programs: constrained transformers, including small NLP classifiers/NER, mapped to Python

The most "complete" executable decompilation reported, Breakout policy to Python with 100% agreement on 49,189 states, is of an *LLM-written*, not gradient-trained, 600→32→32→6 MLP. Gao et al.'s sparse circuits are the largest *pretrained-LM* setting, but they yield per-task circuits, not a full program.

Recurring obstacles:
- superposition and distributed codes
- non-uniqueness and identifiability
- approximate or shortcut algorithms valid only on-distribution
- continuous/analog state (attractors, belief simplices) that resists discrete symbolization
- nonlinearity assumptions (e.g., LayerNorm)
- the combinatorial blow-up of exact translations
- validation cost

### Cited Findings
**Candidates for "largest extraction"**
- MIPS: 32 of 62 RNN tasks solved, using FSM extraction and symbolic regression. — [arXiv 2402.05110](https://arxiv.org/pdf/2402.05110)
- D-RASP decompiler: exact translation is "exponentially large," so causal pruning is essential. Demonstrated on small transformers on algorithmic and formal-language tasks only. — [alphaXiv 2602.08857](https://www.alphaxiv.org/abs/2602.08857); [ICML 2026](https://icml.cc/virtual/2026/poster/64112)
- Learning Transformer Programs: Python programs from trained, constrained transformers on NER and text classification, at the scale of "standard Transformers of comparable size" (small). — [NeurIPS 2023](https://proceedings.neurips.cc/paper_files/paper/2023/hash/995f693b73050f90977ed2828202645c-Abstract.html)
- Breakout decompilation: 100% action agreement on 49,189 states. The network was LLM-written. — [arXiv 2611.21449](https://arxiv.org/abs/2611.21449)
- Weight-sparse LMs: circuits about 16x smaller than dense. Scaling past tens of millions of nonzero parameters with preserved interpretability is unsolved. — [arXiv 2511.13653](https://arxiv.org/abs/2511.13653)

**Obstacles**
- **Superposition and realism gap.** Tracr models have no superposition and mostly zero weights. SIIT was built specifically to close this gap for evaluation. — [arXiv 2407.14494v3](https://arxiv.org/html/2407.14494v3)
- **Shortcut and approximate programs.** Learned automaton simulators are brittle out of distribution. — [arXiv 2210.10749](https://arxiv.org/abs/2210.10749)
- **Learned-vs-intended mismatch.** Automata extraction exposes RNNs that never learned the target language. — [arXiv 1711.09576](https://arxiv.org/abs/1711.09576) **[from prior knowledge]**
- **Non-uniqueness.** Programs with equal functions can differ at the singularity level, and interpretive equivalence needs formal treatment. — [arXiv 2504.08075](https://arxiv.org/abs/2504.08075); [ICLR 2026](https://proceedings.iclr.cc/paper_files/paper/2026/hash/412e7a0143cb33d3a7a9b6abe8d90470-Abstract-Conference.html)
- **Continuous state.** Learned state can be a line attractor or a fractal belief simplex rather than a finite set. — [arXiv 1906.10720](https://arxiv.org/abs/1906.10720) **[from prior knowledge]**; [arXiv 2405.15943](https://arxiv.org/pdf/2405.15943)
- **Verification hardness of the target language.** C-RASP nonemptiness is reportedly undecidable. **[SECONDARY]** — [arXiv 2602.16473](https://arxiv.org/html/2602.16473v1)
- **Formal certification of small networks.** Spec2Weights reportedly certifies 12 of 15 LLM-written small networks exact in float32. This suggests verification is feasible at small scale once a program-like network exists. **[SECONDARY/uncertain]** — [arXiv 2611.34711](https://arxiv.org/pdf/2611.34711)
- **Validation bottleneck for agents.** — [ACL Anthology 2026.findings-emnlp.725](https://aclanthology.org/2026.findings-emnlp.725/)

### Inferences
- The decompilation pipeline with the strongest guarantees (Huang et al. 2026) works because three conditions hold:
  - small, length-generalizing models, which the Q4 theory predicts implement short RASP programs
  - exact algebraic translation under a mild assumption
  - causal pruning

  Scaling it needs (a) handling superposition before translation (other researchers' SAE/SPD scope), and (b) controlling the exponential size of exact translations.
- A plausible 2026–2027 recipe combines four pieces. Each exists in isolation, but no source found demonstrates them together:
  1. weight sparsity or decomposition, to get small circuits
  2. a principled target language (C-RASP/D-RASP) with known expressivity
  3. LLM-agent decompilation into Python or RASP
  4. formal checking of the program against the network, à la Spec2Weights
- The honest bottom line for the literature review: "reverse-engineer the learned program into verifiable code" has been achieved only for toy-scale models and tasks. The theoretical scaffolding (target languages, expressivity, learnability) is far ahead of extraction practice on realistic models.

### Gaps
- No source reports extracting an executable program from any gradient-trained model above roughly tens of millions of parameters, or from a general pretrained LM.
- No head-to-head benchmark found comparing decompilers (learned, analytic, agentic) on the same set of trained (not compiled) models. InterpBench/AgenticInterpBench evaluate circuit *explanation*, not program *recovery*.
- Many late-2026 weight-space-programming claims (Nov 2026 preprints: 2611.xxxxx) are very recent, mostly unreviewed, and known here only through abstracts and secondary summaries.
