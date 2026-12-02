# Odd powers of skew-symmetric quaternary conference matrices

Jeffery Kline

**Status: version 0.1.0 in preparation.** [Paper](paper/main.pdf) · [TeX source](paper/main.tex) · [Earlier real skew construction](https://doi.org/10.5281/zenodo.24750060)

[An earlier paper (§2)](https://doi.org/10.5281/zenodo.24517277) extended Turyn's power construction to arbitrary quaternary conference matrices. For a skew-symmetric seed of order $m+1$ and every positive odd integer $e$, the resulting matrix of order $m^e+1$ is skew-symmetric and contains the original seed as a principal submatrix. Each level gives a real skew Hadamard matrix of order $(m^e+1)(q+1)$ for every prime power $q\equiv3\pmod4$. At $e=1$, explicit seeds give real skew Hadamard matrices at nine orders below 10,000 for which Cati and Pasechnik's Table 5 records twice the order.

## What is new

Turyn gave the cyclic tensor formula for real conference matrices. Ozeki asked about arbitrary powers for complex inputs. Glazyrin treated Hermitian cores. Kline’s November 24 paper proved the power lemma for arbitrary quaternary cores at every exponent, using the cyclic sum for odd powers and repeated squaring for the even part. The two odd-power properties below follow from that formula. [Earlier quaternary power lemma, §2](https://doi.org/10.5281/zenodo.24517277)

- At each odd power, a skew border and diagonal unit factors give a skew-symmetric matrix. Specified rows and the same columns recover the original entries, including signs and phases. Iterating this observation and keeping the real substitution fixed gives nested real skew Hadamard matrices.
- At exponent one, the explicit seeds give the nine real skew Hadamard orders below. Each has the form $N=8v$, where $v$ is the odd part used in Cati and Pasechnik’s Table 5.

| Real skew order $N=8v$ | Odd part $v$ | Prime factorization of $v$ |
|---:|---:|---:|
| 1416 | 177 | $3 \times 59$ |
| 2360 | 295 | $5 \times 59$ |
| 4120 | 515 | $5 \times 103$ |
| 5032 | 629 | $17 \times 37$ |
| 5576 | 697 | $17 \times 41$ |
| 5768 | 721 | $7 \times 103$ |
| 5848 | 731 | $17 \times 43$ |
| 6280 | 785 | $5 \times 157$ |
| 7240 | 905 | $5 \times 181$ |

The construction also recovers Wallis’s published order $3304=8 \times 413$, with $413=7 \times 59$.

The two preservation properties follow from the November formula. Priority for their explicit statement and for the nine individual skew orders remains open. [Prior-work comparison](audit/PRIOR-ART.md)

## Earlier work

The December predecessor used quartic-character field extensions to obtain nested matrices. That paper also used explicit cyclic seeds of orders 26 and 46. The odd-power construction gives principal extensions for these and other prescribed skew seeds. The proof and the table have different dependencies. [Earlier real skew construction](https://doi.org/10.5281/zenodo.24750060) · [Input sources and priority](audit/PRIOR-ART.md)

| Result | Evidence |
|---|---|
| Odd powers and principal copies | Proved in Theorem 1. The executable controls compare the embedded entries exactly. |
| Real skew orders at each level | The general field transfer uses the predecessor's theorem. The paper proves the order-two substitution directly. |
| Ten explicit conference seeds and the real order examples | Exact integer checks of signs, phases, transposition and Gram matrices. |

## Paper and verification

Run `make paper` with pdfLaTeX. Run `make verify` with Ruby 2.5 or later, a C++20 compiler and a POSIX shell for small controls. Run `make verify-full` with PARI/GP as well to reconstruct all ten seeds, compare the fifteen full Gram results with the recorded transcript and check a powered nonreal seed. [Reading copy](paper/main.pdf) · [Full Gram transcript](evidence/density-full.log)

Jeffery Kline directed the work and used AI in deriving, checking and writing it. The paper and code are available under GPL-3.0-only. [License](LICENSE)

For citation use Jeffery Kline, *Odd powers of skew-symmetric quaternary conference matrices*, v0.1.0. [Citation metadata](CITATION.cff) · [Verification](VERIFICATION.md) · [Release record](ADMISSION.md) · [Correction policy](CORRECTIONS.md)
