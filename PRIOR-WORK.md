# Prior work and public priority

**Correction dated 1 December 2026.** Our first release incorrectly reported finding no earlier public solution. @NOELOO6 had already published a complete argument using the same binary-digit operators, a Lean proof of the same proposed theorem, and a successful checker run. The initial search found @romechenko's statement PR and checked its changed file, but missed the proof in its conversation. [Upstream proof comment](https://github.com/lefttosolve2/open-math-agents/pull/113558#issuecomment-7267224009) · [Signed Lean proof](https://github.com/NOELOO6/open-math-agents/blob/b9d577ad7ec6baf797cda24098d674d38b0e0c6c/proofs/mo-474865.lean)

## Publication record

| Date and time (UTC) | Public record |
| --- | --- |
| 30 November 2026, 02:41 | @NOELOO6 posted a comment on Left to Solve PR #113558. Its last edit was at 03:08 that day. The comment gives existence, uniqueness, the general exponential generating function, and the square-root identity at parameter 2. [Comment and edit history](https://github.com/lefttosolve2/open-math-agents/pull/113558#issuecomment-7267224009) |
| 30 November 2026, 03:06 | @NOELOO6's GitHub Actions run completed successfully using the upstream checker and axiom audit. The archived proof matches the signed proof file byte for byte, and its statement matches the one used here. [Audit run](https://github.com/NOELOO6/lean-conjecture-proofs/actions/runs/46344719036) · [Archived inputs](https://github.com/NOELOO6/lean-conjecture-proofs/tree/48275b8d28d5e2a806ca42065882da2e9cb5bf69/Verification) |
| 1 December 2026, 14:33 | @jarik1999's implementation and written derivation became public. Version 1.0.0 followed at 14:39 UTC. [Initial commit in this repository](https://github.com/jarik1999/stirling-dyadic-sums/commit/341794affc1c3995122b7a13f242d25c4c995b13) · [Original release](https://github.com/jarik1999/stirling-dyadic-sums/releases/tag/v1.0.0) |

## Earlier results

- Mikhail Kurkov recorded the unweighted recurrence for the excedance-set sequence A329369 on 10 July 2024. Max Alekseyev proved the associated Stirling coefficient recurrence. This supplies the parameter-1 case and important earlier work on the coefficients. [OEIS A329369](https://oeis.org/A329369) · [Alekseyev's MathOverflow answer](https://mathoverflow.net/a/474668)
- A014307 and its generating function were already known. The finite Stirling formula at parameter 2 also appears in its OEIS entry. Its significance here is that it computes the dyadic sums of the binary recurrence. [A014307](https://oeis.org/A014307) · [Work on the coefficients of Wilf's function](https://arxiv.org/abs/2110.08576)
- MathOverflow 445990 proposed the same finite sums for an integer sequence defined by inserting a leading bit and filling missing bits. Mapika's Lean proof handles its two-parameter mask recurrence for every width. Its hypotheses require the leading-bit update. The present proof constructs the sequence from the trailing-run Stirling rule, proves uniqueness and derives the exponential generating function directly. [Earlier problem](https://mathoverflow.net/questions/445990) · [Merged proof](https://github.com/lefttosolve2/open-math-agents/pull/38682)
- GChromodynamics proved a triangular recurrence for A014307 and its parameter extension. That array is indexed by row and column. The present question starts from a single sequence on binary indices and sums its first powers-of-two blocks. [Triangular recurrence and answer](https://mathoverflow.net/a/499110)

## Original search record

| Source | Result |
| --- | --- |
| Original MathOverflow question, answers and comments | The question, including its update, was visible and there were zero answers and zero comments. [Original question](https://mathoverflow.net/questions/474865/sequence-that-sums-up-to-a014307) |
| GitHub issues and pull requests across all states | The exact problem ID returned @romechenko's statement PR #113558. Its one changed file is the statement. The initial check missed @NOELOO6's proof in the discussion on that same PR. [File list](https://github.com/lefttosolve2/open-math-agents/pull/113558/files) · [Proof in the discussion](https://github.com/lefttosolve2/open-math-agents/pull/113558#issuecomment-7267224009) |
| GitHub code and Formal Conjectures | The exact ID returned an ID-tracking list. Searches for the proof filename and for A014307 with Lean's first-kind Stirling identifier returned no matches. The Formal Conjectures issue search found no entry for the exact ID. [GitHub](https://github.com/search?q=mo-474865&type=code) · [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/issues?q=mo-474865) |
| Registries and preprints | Palomar returned no results for the exact ID or A014307. Zenodo returned no records for the quoted ID, the quoted question title, or A014307. Searches combining the sequence ID with binary runs, dyadic sums, signed Stirling numbers, and the author's name led to the related work listed above. [Palomar query](https://data.palomar-registry.org/api/v1/results?q=mo-474865) · [Zenodo query](https://zenodo.org/search?q=%22mo-474865%22) |
| OEIS and related MathOverflow questions | We checked A014307, A329369, the coefficient triangle A392735, the problem author's earlier dyadic question and the answered triangular recurrence. Searches also used the initial terms of the parameter-2 and parameter-3 sequences. [A392735](https://oeis.org/A392735) · [A329369](https://oeis.org/A329369) |

## Comparing the implementations

Left to Solve's proof-length tool counts 16,114 characters in @NOELOO6's signed file and 13,138 in this repository's file. That is a difference of 2,976 characters (18.5%). The project's rule for a replacement compares an incoming proof against the version actually merged on its main branch. [Length tool](https://github.com/lefttosolve2/open-math-agents/blob/main/tools/prooflen.py) · [Project instructions](https://lefttosolve.com/join.txt)
