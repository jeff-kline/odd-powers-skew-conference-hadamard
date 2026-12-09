# Release record

Current verdict: ADMITTED

## Version 0.1.1 (admitted 2026-12-09)

Version 0.1.1 was published and admitted on December 9, 2026 (UTC). [GitHub release](https://github.com/jeff-kline/odd-powers-skew-conference-hadamard/releases/tag/v0.1.1) · [Version DOI](https://doi.org/10.5281/zenodo.25020455). The Zenodo deposit is byte-identical to the GitHub tag archive; see [VERIFICATION.md](VERIFICATION.md). The author deferred the update of the site entry to a later date. Independent expert peer review remains outstanding.

Version 0.1.1 corrects the credit for orders 1416 and 2360, which Russo and Vincent constructed on 2026-11-25, a week before version 0.1.0. The author approved the changed prose on 2026-12-09. No theorem, proof, construction or matrix changed.

| Gate | Status | Evidence |
|---|---|---|
| P1, historical credit | PASS for the corrected statement | Russo and Vincent's commit af58868 and the survey arXiv:2612.12658 (reference [71]) credit 1416 and 2360 to them. Rescan 2026-12-09: no commit in `vxvware/goethals-seidel-challenge` and no path in `vatskishan03/Hadamard` names 4120, 5032, 5576, 5768, 5848, 6280 or 7240 (controls: 1416 and 14384 found); the survey credits these seven to this work. |
| A1, claims and evidence | PASS | Abstract, introduction, Table 1, Section 4, the end-of-paper correction, README and CORRECTIONS.md give the same credit. |
| R1, reproduction and archive | PASS | `make verify` and `make verify-full` match the recorded transcripts. The Zenodo ZIP matched the GitHub tag archive byte for byte. The site entry still links version 0.1.0; its update is deferred by the author. [Verification](VERIFICATION.md) |

## Version 0.1.0

Version 0.1.0 was published and admitted on December 2, 2026 (UTC) under Kline’s [research standard](https://jeff-kline.github.io/posts/research-program/index.html). [GitHub release](https://github.com/jeff-kline/odd-powers-skew-conference-hadamard/releases/tag/v0.1.0) · [Version DOI](https://doi.org/10.5281/zenodo.24759475)

The author accepted the access limitation on the Et-Taoui–Makhlouf journal article. Independent expert peer review remains outstanding.

| Gate | Status | Evidence |
|---|---|---|
| P1, historical credit | PASS for the stated table comparison | The November power formula implies skew preservation and principal inclusion. Pender’s displayed construction at 708 is complex. Seberry’s routes to 1416 and 5768 require OD(472;1,118,353) and OD(824;1,103,720), respectively. The review found no construction of either design. Historical priority remains open. [Prior work](audit/PRIOR-ART.md) |
| A1, claims and evidence | PASS | The corrected corollary assumes a prescribed skew conference seed. The proof review checked principal inclusion and both real substitutions. All nine orders at exponent one passed exact checks. The numerical claim compares 8v with the 16v printed in Table 5. [Review ledger](audit/LEDGER.md) |
| R1, reproduction and archive | PASS | A clean checkout reproduced the archived PDF and all fifteen full matrix checks. The Zenodo ZIP matched the GitHub tag archive byte for byte. The site lists the repository and the version DOI. [Verification](VERIFICATION.md) · [Public Work entry](https://jeff-kline.github.io/#project-odd-powers-skew-conference-hadamard) |
