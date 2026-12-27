# DanLan cross-machine validation

Date: 2026-12-26
FTLC version: 0.4.25
Final Spacklandia recipe revision: aaa683b

## Objective

Different microarchitectures.
Independent concretizations.
Independent builds.
Identical compiler executables.

## Evidence ledger

| Host | Target | GCC | FTLC hash | Installation | Release SHA-256 | Functional tests |
|---|---|---|---|---|---|---|
| isomer | alderlake | 16.2.0 | fi75b24 | PASS | MATCH | PASS |
| isotone | skylake | 16.2.0 | ltzvzbo | PASS | MATCH | Not performed |
| isotone | skylake | 16.2.0 | qfigbfa | PASS | MATCH | PASS |
| isotope | ivybridge | 16.2.0 | 2ox6yd2 | Hardware failure | N/A | N/A |
| isotope | ivybridge | 16.2.0 | N/A | Correctly prevented | N/A | N/A |

## Binary reproducibility

All three successful Spack installations reproduced the
official FTLC 0.4.25 x64 Linux executable.

SHA-256:

    e25c9f0607bf5edcc5347b7ca9f64c051edff881c563bbd8755e0c52fa835160

## Isomer: Alder Lake

- Bootstrap convergence: PASS
- Installation elapsed time: 153 seconds
- Official release SHA-256: MATCH
- C23 smoke test: PASS
- C++23 smoke test: PASS

Evidence:

- results/spack-install-fresh.log
- results/spack-install-fresh-isomer.log
- results/smoke-test-isomer.log

## Isotone: Skylake

- Initial installation elapsed time: 201 seconds
- Final installation elapsed time: 198 seconds
- Bootstrap convergence: PASS
- Official release SHA-256: MATCH for both installations
- C23 smoke test: PASS
- C++23 smoke test: PASS

Evidence:

- results/spack-spec-isotone.log
- results/spack-install-isotone.log
- results/spack-install-verify-isotone.log
- results/spack-spec-architecture-isotone.log
- results/spack-install-final-isotone.log
- results/spack-install-final-verify-isotone.log
- results/smoke-test-isotone.log

## Isotope: Ivy Bridge

The original recipe permitted concretization and compilation
on unsupported hardware.

Stage 0 completed, but stage 1 failed when an FTLC-generated
utility required AVX2 instructions.

Elapsed time: 708 seconds.

The revised recipe establishes a conservative x86-64-v3
architectural baseline and rejects unsupported hardware
during concretization.

The final diagnostic directs consumers to the authoritative
upstream hardware requirements.

Evidence:

- results/hardware-isotope.log
- results/spack-spec-isotope.log
- results/spack-install-isotope.log
- results/spack-spec-architecture-isotope.log
- results/spack-spec-architecture-diagnostic-isotope.log
- results/spack-spec-architecture-final-isotope.log

## Methodology

- Allow independent concretization.
- Record compiler provenance and architecture.
- Compare executable fingerprints with official releases.
- Perform identical functional tests.
- Preserve unsuccessful experiments as evidence.
- Translate discovered limitations into package constraints.

## Scope and limitations

The recipe evolved during the investigation.
The final revision was validated on Skylake and Ivy Bridge.
The Alder Lake installation preceded the architecture constraint.

Binary reproducibility establishes executable identity,
not comprehensive compiler correctness.

The functional tests establish elementary compilation
and execution, not full language conformance.

Comprehensive numerical validation is a separate investigation.

macOS and other architectures remain outside the scope
of the initial Spack submission.

## Conclusion

FTLC 0.4.25 was independently built through Spack on two
supported Intel microarchitectures, reproducing the
official release executable.

Unsupported Ivy Bridge hardware is now rejected before
compilation, with an informative consumer-facing diagnostic.

The experimental evidence supports upstream package submission.
