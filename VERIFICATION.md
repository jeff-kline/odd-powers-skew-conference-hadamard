# Verification

Use GNU Make, a POSIX shell, Ruby, a C++20 compiler, PARI/GP and pdfLaTeX. The development replay used Ruby 2.6.10, Apple clang 21, PARI/GP 2.17.4 and pdfTeX 1.40.22. All commands run from the repository root.

- `make verify` partitions the tensor supports for odd exponents through eleven. It constructs powers one, three and five of a diagonally rephased seed of order four and recovers the exact input entries. The C++ verifier checks the complex conference Gram and every entry of the real skew and Gram identities. At real orders 8 and 56 a separate dense dot product agrees with each packed result.
- `make verify-full` repeats the controls, builds ten seeds from published cyclic difference data, constructs fourteen real matrices at the first tower level and the powered order-1460 example, and compares the output to [the full transcript](evidence/density-full.log). All tests use integer arithmetic. A stored phase digit k represents the power i to the k, and a dot represents zero.
- `make paper` builds the paper in two TeX passes. The reading copy and all evidence files are covered by the release manifest.

The order-10 control seed and the Paley block routine come from the v0.2.0 real skew release. The C++ assembler and packed Gram verifier adapt its full-matrix verifier. The third-party seed data are mathematical parameters transcribed from the sources in the paper’s section on orders from explicit seeds. [Predecessor archive](https://doi.org/10.5281/zenodo.24750060)

For an individual odd power, run `ruby evidence/odd-power.rb 3 evidence/seed-10.txt powered.txt`. The output is the full conference matrix, so storage grows quadratically in the powered order. The much larger order 19,219,368 in the paper follows from the theorem.

## Version 0.1.1 candidate

Version 0.1.1 changes the paper's credit for orders 1416 and 2360 and no matrix. On 2026-12-09 `make verify` passed and `make verify-full` printed "All fifteen full real Gram checks MATCH" against [the recorded transcript](evidence/density-full.log). `make paper` builds the reading copy deterministically with SHA-256 `285e486f983de0ce295667edc16e9ce2b074c887a8eef2037e2961fa013b8965`.

## Version 0.1.0 archive

The annotated tag fixes commit `bcd968ed8bcba35d2e8db4fc4ae229a18b3539ab`. Two downloads of the GitHub tag ZIP and the Zenodo deposit were byte-identical. The archive contains all 22 manifest entries. [GitHub release](https://github.com/jeff-kline/odd-powers-skew-conference-hadamard/releases/tag/v0.1.0) · [Zenodo record](https://doi.org/10.5281/zenodo.24759475)

| Archived file | Bytes | SHA-256 |
|---|---:|---|
| `jeff-kline/odd-powers-skew-conference-hadamard-v0.1.0.zip` | 260946 | `a0abdcdc821c95804bbd5397b244e4ee2fc1555e0deb4dc4ee384d9ad049f3bd` |

Zenodo reports MD5 `2e6cf89288ed5c49e1beacb5ac5e3115`. The archived PDF has SHA-256 `d7f9b7ed5cf8d59ae5f69402bd6a618b0d12a15a6e5cd4396a6e04580f40d887`. The default-branch PDF adds the version DOI to the title block. The homepage entry links to the repository and this version’s DOI. [Site commit](https://github.com/jeff-kline/jeff-kline.github.io/commit/b8c50d2f184433b261b84b3d25c25b4a1e755c23) · [Live entry](https://jeff-kline.github.io/#project-odd-powers-skew-conference-hadamard)
