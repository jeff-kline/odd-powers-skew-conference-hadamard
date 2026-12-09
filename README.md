# Odd powers of skew-symmetric quaternary conference matrices

Jeffery Kline

**Status: version 0.1.1 candidate.** It corrects the credit for orders 1416 and 2360. Version 0.1.0 was admitted December 2, 2026 (UTC). [Version 0.1.0 release](https://github.com/jeff-kline/odd-powers-skew-conference-hadamard/releases/tag/v0.1.0) · [Version 0.1.0 DOI](https://doi.org/10.5281/zenodo.24759475) · [All versions](https://doi.org/10.5281/zenodo.24759474)

Independent expert peer review remains outstanding. [Release record](ADMISSION.md) · [Paper](paper/main.pdf) · [TeX source](paper/main.tex) · [Earlier real skew construction](https://doi.org/10.5281/zenodo.24750060)

> **Correction (2026-12-09).** Version 0.1.0 presented skew Hadamard matrices of orders 1416 and 2360 among its nine results. Both had been constructed a week earlier, on 2026-11-25, by V. Russo and T. Vincent, by a different method. We are correcting the record: credit for those two orders belongs to them. The other seven orders, the theorem and the verification are unaffected. See [CORRECTIONS.md](CORRECTIONS.md).

Let $U$ be a skew-symmetric quaternary conference matrix of order $m+1$. For every positive odd integer $e$, we use [an earlier quaternary power formula](https://doi.org/10.5281/zenodo.24517277) to construct a matrix of the same type and order $m^e+1$ containing $U$ as a principal submatrix. The real skew substitution of [Theorem 1](https://doi.org/10.5281/zenodo.24750060) then gives Hadamard matrices of skew type at orders $2(m^e+1)$ and $(m^e+1)(q+1)$ for every prime power $q\equiv3\pmod4$. Iterating with the same substitution gives a nested family of real skew Hadamard matrices. At $e=1$, seven explicit seeds give orders $8v$ for nine odd integers $v$ for which [Cati and Pasechnik’s Table 5](https://arxiv.org/pdf/2411.18897v2#page=19) lists $16v$. [Russo and Vincent](https://hadamards.com) constructed two of these orders, 1416 and 2360, earlier and by a different method.

## What is new

We identify the rows and columns that recover a prescribed seed at each odd power and use seven seeds from published cyclic difference data to obtain the nine orders below. Two of them, 1416 and 2360 (marked \*), were constructed earlier by [Russo and Vincent](https://github.com/vxvware/goethals-seidel-challenge/commit/af58868855a289bb3b42c219153326589a2a0214) by a different method; ours were found independently. Each row uses its seed directly at exponent one. The paper gives the seed order and field size for each construction. The verifier checks the signs, skew identity and full Gram matrix. [Paper, Table 1](paper/main.pdf) · [Verification transcript](evidence/density-full.log)

| Real skew order $N=8v$ | Odd part $v$ | Prime factorization of $v$ |
|---:|---:|---:|
| 1416\* | 177 | $3 \times 59$ |
| 2360\* | 295 | $5 \times 59$ |
| 4120 | 515 | $5 \times 103$ |
| 5032 | 629 | $17 \times 37$ |
| 5576 | 697 | $17 \times 41$ |
| 5768 | 721 | $7 \times 103$ |
| 5848 | 731 | $17 \times 43$ |
| 6280 | 785 | $5 \times 157$ |
| 7240 | 905 | $5 \times 181$ |

The construction also recovers Wallis’s published order $3304=8 \times 413$, with $413=7 \times 59$.

Three additional seed widths serve as comparisons. Widths 61 and 131 recover orders 2440, 5240 and 7336 from the preceding release. The composite width 217 gives order 5208. The verifier checks these four matrices as well. [Earlier real skew construction](https://doi.org/10.5281/zenodo.24750060)

The nine entries are comparisons with the printed table. Possible earlier constructions at 1416 and 5768 are examined in the priority review. **Correction (2026-12-09):** version 0.1.0 presented orders 1416 and 2360 among its results without knowing that Russo and Vincent had constructed both on 2026-11-25, a week earlier, by a different method. We are correcting the record: credit for those two orders belongs to them. See [CORRECTIONS.md](CORRECTIONS.md). [Cati and Pasechnik, Table 5](https://arxiv.org/pdf/2411.18897v2#page=19) · [Prior-work comparison](audit/PRIOR-ART.md)

## Extending a prescribed matrix

For any skew quaternary conference seed of order $m+1$ and any positive odd exponent $e$, Theorem 1 gives a seed of order $m^e+1$ containing the original entries on specified rows and columns. These properties follow from the earlier quaternary power formula. At fixed prime power $q\equiv3\pmod4$, the real matrix of order $(m^e+1)(q+1)$ contains the starting real matrix entry for entry. For example, keeping the order-12 blocks and cubing the order-118 seed's core extends the displayed order 1416 to 19,219,368. The large example follows from the proof. The verifier checks a smaller powered example in full at order 1460. [Earlier power formula, §2](https://doi.org/10.5281/zenodo.24517277) · [Proof and examples](paper/main.pdf)

## Paper and verification

Run `make paper` with pdfLaTeX. Run `make verify` with Ruby 2.5 or later, a C++20 compiler and a POSIX shell for small controls. Run `make verify-full` with PARI/GP as well to reconstruct all ten seeds, compare the fifteen full Gram results with the recorded transcript and check a powered nonreal seed. [Reading copy](paper/main.pdf) · [Full Gram transcript](evidence/density-full.log)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. The paper and code are available under GPL-3.0-only. [License](LICENSE)

For citation use Jeffery Kline, *Odd powers of skew-symmetric quaternary conference matrices*, v0.1.1. [Citation metadata](CITATION.cff) · [Verification](VERIFICATION.md) · [Release record](ADMISSION.md) · [Correction policy](CORRECTIONS.md)
