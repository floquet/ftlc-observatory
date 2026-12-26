# FTLC bootstrap environment

Date: 2026-12-26
Host: isomer
Platform: DanLan
FTLC release: 0.4.25
FTLC commit: 9100b97

## Environment reconnaissance

The initial C++ compiler was the Ubuntu system compiler:

    /usr/bin/g++
    GCC 16.0.1 (experimental)

The objective was to bootstrap FTLC using the established
Spack GCC 16.2.0 installation.

## Recovery of environment scripts

Existing environment configuration scripts were located
in the GitLab repository dantopa/code-fortran:

    spack-caf.sh
    spack-caf-sprng.sh

The OpenCoarrays environment was activated using:

    source /home/dantopa/repos-isomer/gitlab/code-fortran/spack-caf.sh

This successfully exposed OpenCoarrays 2.11.0 and the MPI
Fortran compiler associated with Spack GCC 16.2.0.

However, the active g++ remained the Ubuntu system compiler.

## Resolution

Identify the installed compiler:

    spack find -l -p gcc@16.2.0

Explicitly load the identified compiler:

    spack load gcc@16.2.0/qvyh772

## Verification

    command -v g++
    g++ --version

Verified compiler:

    /home/dantopa/spacktivity/genesis/opt/spack/linux-alderlake/gcc-16.2.0-qvyh772z2i7ewrhq6vzsp26kkgfmpje6/bin/g++

    g++ (Spack GCC) 16.2.0

## Lessons learned

- Loading a package does not necessarily expose the compiler
  used to build that package.
- Verify the active compiler independently.
- Use package names, versions, and hashes in Spack commands
  for human readability and reproducibility.
- Reuse established environment scripts rather than
  proliferating configuration files.
- FTLC requires neither OpenCoarrays nor SPRNG for bootstrapping.
  Future bootstrap scripts can load GCC directly.

## Status

Bootstrap compiler verified.
FTLC compilation has not yet commenced.
Upstream FTLC source remains unmodified.
