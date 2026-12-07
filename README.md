# Interpretability

## Formalizing ambitious interpretability: from activations to programs

A literature review (December 2026) of the most ambitious version of mechanistic
interpretability: reverse-engineering the *programs* a network has learned, by mapping
activations and weights to an explicit program (variables, states, transitions) that can be
read, formally verified, and checked for misaligned behaviour.

- **PDF:** [`reports/Formalizing ambitious interpretability.pdf`](reports/Formalizing%20ambitious%20interpretability.pdf)
- **Source (Markdown):** [`reports/Formalizing ambitious interpretability.md`](reports/Formalizing%20ambitious%20interpretability.md)

### Structure

The main body (pages 1–5) holds the key results and the open questions:

1. The goal stated formally: a commuting square plus a compression budget
2. "Implements" is only meaningful relative to constrained maps and interventions
   (causal abstraction, causal scrubbing, the triviality theorem and its Putnam/Chalmers ancestry, identifiability)
3. Target languages and decompilation (RASP family, Tracr, D-RASP, automata extraction, belief states)
4. Superposition and finding the program's primitives (SAEs/CLTs, APD/SPD/VPD, weight-sparse models)
5. What can be reverse-engineered today (tractability table)
6. From explanations to guarantees (compact proofs, ARC heuristic arguments, certified circuits)
7. Safety: detecting misaligned programs, and the 2025–26 ambitious-vs-pragmatic debate
8. The twelve most important open questions

The appendices hold the details:

- **A.** Formal definitions
- **B.** Detailed literature by area
- **C.** Catalogue of reverse-engineered learned algorithms
- **D.** Safety use cases and evidence
- **E.** Timeline
- **F.** Verification status and methodology
- **G.** References

### Verification caveat

arxiv.org and several lab websites were blocked during the research. Citations were therefore
checked against search-engine listings (arXiv abstract pages, proceedings, OpenReview), not
read in full text. In the references, low-confidence entries are marked † (secondary-only,
title or abstract only, or arXiv ID not confirmed); Appendix F explains the marking. Main-body
claims that rest on abstract-level 2026 evidence are worded as "reports" and listed in
Appendix F.4. Before citing any † entry or 2026 number, check it against the primary source.

### Research notes

`research_notes/Formalizing ambitious interpretability/` holds the six underlying note files.
Each item in them is tagged by how it was verified:

1. Foundations: causal abstraction, implementation theory, identifiability
2. Program representations and extraction
3. Reverse-engineered case studies
4. Superposition and decomposition
5. Proofs, verification and heuristic arguments
6. Safety applications and strategy

### Building the PDF

Requires pandoc ≥ 3 and LuaLaTeX (TeX Live with `texlive-luatex`, `texlive-latex-extra`,
`fonts-lmodern`, the TeX Gyre fonts and DejaVu fonts):

```bash
build/build.sh
```
