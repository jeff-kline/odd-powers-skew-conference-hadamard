# Corrections and versions

Version 0.1.0 was released on 2026-12-02 (version DOI [10.5281/zenodo.24759475](https://doi.org/10.5281/zenodo.24759475)). Corrections can be reported through the repository issue tracker. A dated correction will identify the affected theorem, table entry, source or verification command. Substantive changes receive a new version. A superseded or withdrawn version retains its tag and archive, and the living repository identifies the reason and the replacement when available.

## Version 0.1.1 (released 2026-12-09, [doi:10.5281/zenodo.25020455](https://doi.org/10.5281/zenodo.25020455))

Version 0.1.1 carries the correction below into the paper. The abstract and introduction credit Russo and Vincent for orders 1416 and 2360. Table 1 marks both rows with an asterisk, Section 4 gives the dated evidence, and a correction section at the end of the paper states what version 0.1.0 claimed. The README introduction, *What is new* and table match. The name Đoković is now spelled with Đ throughout. No theorem, proof, construction or matrix changed; `make verify` and `make verify-full` reproduce the recorded transcripts.

## 2026-12-09: earlier constructions of orders 1416 and 2360

**Correcting the record.** Version 0.1.0 (2 December 2026) presented skew Hadamard matrices of orders 1416 = 8 × 177 and 2360 = 8 × 295 among nine orders below those printed in Cati and Pasechnik's Table 5, and its README listed them under *What is new*. Both orders had already been constructed a week earlier by V. Russo and T. Vincent. We are correcting the record: credit for these two orders belongs to them, not to this release.

Affects: the README table and *What is new*, and Table 1 of the paper, rows 1416 and 2360. The theorem, the construction and the verification are unchanged.

V. Russo and T. Vincent constructed skew Hadamard matrices of orders 1416 and 2360 before this release. Their commit [af58868](https://github.com/vxvware/goethals-seidel-challenge/commit/af58868855a289bb3b42c219153326589a2a0214) in `vxvware/goethals-seidel-challenge` is dated 2026-11-25. It uses Wallis's bordered array, in the form stated by Momihara and Xiang, with rows constant on multiplier orbits in Z₃₅₃ and Z₁₉ × Z₃₁. Their results are listed at [hadamards.com](https://hadamards.com). The survey of Đoković, Kotsireas, Kumar, Ó Catháin and Seberry, [arXiv:2612.12658](https://arxiv.org/abs/2612.12658), credits both orders to them (reference [71]). The construction here is independent and different. The priority review in [audit/PRIOR-ART.md](audit/PRIOR-ART.md) did not search that repository or site.

The other seven orders of Table 1 (4120, 5032, 5576, 5768, 5848, 6280 and 7240) are credited to this work in the same survey. The tagged archive is unchanged. This note will be carried into the paper in the next version.
