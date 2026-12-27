# DanLan cross-machine validation

Date: 2026-12-26
FTLC version: 0.4.25
Spacklandia recipe revision: 12b9072

## Objective

Same recipe.
Different microarchitectures.
Independent concretizations.
Independent builds.

## Evidence ledger

| Host | Target | Bootstrap compiler | FTLC hash | Installation | Release SHA-256 | Functional tests |
|---|---|---|---|---|---|---|
| isomer | alderlake | GCC 16.2.0 | fi75b24 | PASS | MATCH | Pending |
| isotope | ivybridge | Pending | Pending | Pending | Pending | Pending |
| isotone | Pending | Pending | Pending | Pending | Pending | Pending |
| isodiapher | Pending | Pending | Pending | Exploratory | Pending | Pending |

## Isomer

- Operating system: Ubuntu 26.04
- Installation elapsed time: 153 seconds
- Binary size: 27 MiB (rounded)
- Stage 2 and Stage 3 convergence: PASS
- Official release SHA-256 agreement: PASS

SHA-256:

    e25c9f0607bf5edcc5347b7ca9f64c051edff881c563bbd8755e0c52fa835160

Evidence:

- results/spack-install-fresh.log
- results/spack-install-fresh-isomer.log

## Methodology

Use the same package recipe across participating hosts.
Allow independent concretization.
Record compiler provenance and architecture.
Compare executable fingerprints with applicable official releases.
Perform identical functional tests.

macOS reconnaissance is exploratory and is not a
prerequisite for the initial Spack submission.
