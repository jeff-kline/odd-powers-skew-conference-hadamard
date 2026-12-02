# Verification

Use GNU Make, a POSIX shell, Ruby, a C++20 compiler, PARI/GP and pdfLaTeX. The development replay used Ruby 2.6.10, Apple clang 21, PARI/GP 2.17.4 and pdfTeX 1.40.22. All commands run from the repository root.

- `make verify` partitions the tensor supports for odd exponents through eleven. It constructs powers one, three and five of a diagonally rephased seed of order four and recovers the exact input entries. The C++ verifier checks the complex conference Gram and every entry of the real skew and Gram identities. At real orders 8 and 56 a separate dense dot product agrees with each packed result.
- `make verify-full` repeats the controls, builds ten seeds from published cyclic difference data, constructs fourteen real matrices at the first tower level and the powered order-1460 example, and compares the output to [the full transcript](evidence/density-full.log). All tests use integer arithmetic. A stored phase digit k represents the power i to the k, and a dot represents zero.
- `make paper` builds the paper in two TeX passes. The reading copy and all evidence files are covered by the release manifest.

The order-10 control seed and the Paley block routine come from the v0.2.0 real skew release. The C++ assembler and packed Gram verifier adapt its full-matrix verifier. The third-party seed data are mathematical parameters transcribed from the sources in the paper’s section on orders from explicit seeds. [Predecessor archive](https://doi.org/10.5281/zenodo.24750060)

For an individual odd power, run `ruby evidence/odd-power.rb 3 evidence/seed-10.txt powered.txt`. The output is the full conference matrix, so storage grows quadratically in the powered order. The much larger order 19,219,368 in the paper follows from the theorem.
