# Numerical validation campaign

Date: 2026-12-26

## Mission

Evaluate compilers through reproducible numerical experiments
using established scientific test suites.

E4S is the guide star.
Spack is the infrastructure.
Reproducible numerical experiments are the evidence.

## Authoritative resources

- https://gcc.gnu.org/testing/testing-lapack.html
- https://github.com/tlapack/tlapack
- https://github.com/tlapack/testBLAS
- https://libeigen.gitlab.io/pages/reliability/
- https://www.netlib.org/clapack/
- https://www.netlib.org/lapack/

## Candidate compilers

- FTLC
- GCC
- LLVM Clang
- Intel oneAPI
- NVIDIA HPC SDK
- AOCC

## Experimental observables

- Compilation success
- Compilation wall time
- Compilation CPU time
- Peak resident memory
- Executable size
- Execution time
- Numerical accuracy
- Backward error
- Orthogonality
- IEEE floating-point exception handling

## Methodology

Use identical source revisions and deterministic test inputs.
Record compiler versions, flags, hardware and operating systems.
Preserve raw results.
Distinguish compilation failures from numerical failures.
Use independent numerical references.

Compiler compatibility must be established experimentally.

## Scope

This campaign is independent of the initial FTLC Spack submission.

Establish a foothold. Expand through evidence.
