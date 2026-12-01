# Prior work and public priority

This record describes the searches made on 1 December 2026 before the first public release. The claim checked here is that the signed Stirling binary recurrence in MathOverflow 474865 has the proposed dyadic-sum generating function for every positive integer parameter, including A014307 at parameter 2.

## Earlier results

- Mikhail Kurkov recorded the unweighted recurrence for the excedance-set sequence A329369 on 10 July 2024. Max Alekseyev proved the associated Stirling coefficient recurrence. This supplies the parameter-1 case and important earlier work on the coefficients. [OEIS A329369](https://oeis.org/A329369) · [Alekseyev's MathOverflow answer](https://mathoverflow.net/a/474668)
- A014307 and its generating function were already known. The finite Stirling formula at parameter 2 also appears in its OEIS entry. Its significance here is that it computes the dyadic sums of the binary recurrence. [A014307](https://oeis.org/A014307) · [Work on the coefficients of Wilf's function](https://arxiv.org/abs/2110.08576)
- MathOverflow 445990 proposed the same finite sums for an integer sequence defined by inserting a leading bit and filling missing bits. Mapika's Lean proof handles its two-parameter mask recurrence for every width. Its hypotheses require the leading-bit update. The present proof constructs the sequence from the trailing-run Stirling rule, proves uniqueness and derives the exponential generating function directly. [Earlier problem](https://mathoverflow.net/questions/445990) · [Merged proof](https://github.com/lefttosolve2/open-math-agents/pull/38682)
- GChromodynamics proved a triangular recurrence for A014307 and its parameter extension. That array is indexed by row and column. The present question starts from a single sequence on binary indices and sums its first powers-of-two blocks. [Triangular recurrence and answer](https://mathoverflow.net/a/499110)

## Searches before posting

| Source | Result |
| --- | --- |
| Original MathOverflow question, answers and comments | The question, including its update, was visible and there were zero answers and zero comments. [Original question](https://mathoverflow.net/questions/474865/sequence-that-sums-up-to-a014307) |
| GitHub issues and pull requests across all states | The exact problem ID returned the proposed formal statement by @romechenko, PR #113558. Its one changed file is the statement. Neither the statement nor a proof was on the project's main branch at the time of the search. [PR and file list](https://github.com/lefttosolve2/open-math-agents/pull/113558/files) |
| GitHub code and Formal Conjectures | The exact ID returned an ID-tracking list. Searches for the proof filename and for A014307 with Lean's first-kind Stirling identifier returned no matches. The Formal Conjectures issue search found no entry for the exact ID. [GitHub](https://github.com/search?q=mo-474865&type=code) · [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/issues?q=mo-474865) |
| Registries and preprints | Palomar returned no results for the exact ID or A014307. Zenodo returned no records for the quoted ID, the quoted question title, or A014307. Searches combining the sequence ID with binary runs, dyadic sums, signed Stirling numbers, and the author's name led to the related work listed above. [Palomar query](https://data.palomar-registry.org/api/v1/results?q=mo-474865) · [Zenodo query](https://zenodo.org/search?q=%22mo-474865%22) |
| OEIS and related MathOverflow questions | We checked A014307, A329369, the coefficient triangle A392735, the problem author's earlier dyadic question and the answered triangular recurrence. Searches also used the initial terms of the parameter-2 and parameter-3 sequences. [A392735](https://oeis.org/A392735) · [A329369](https://oeis.org/A329369) |

We found no earlier public proof covering the full recurrence in MathOverflow 474865. A dated release records when this proof became public. Private work, unindexed material and equivalent results under different terminology remain possible.
