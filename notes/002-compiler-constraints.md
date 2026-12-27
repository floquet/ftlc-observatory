# FTLC compiler constraint reconnaissance

Date: 2026-12-26
Host: isomer
Platform: linux-ubuntu26.04-alderlake
FTLC: 0.4.25

## Objective

Express the documented GCC 14+ bootstrap requirement using
established Spack idioms.

## Verified baseline

Spacklandia commit: 721ba1a
FTLC Observatory commit: df8b846
Installed FTLC specification: oogjsik

The installed executable reproduces the official x64 Linux
release SHA-256 exactly.

## Reconnaissance methodology

Search the builtin package repository for established solutions
before introducing new package directives.

    rg -n 'requires\(.*%cxx=gcc@' packages | head -30

No matches.

Broaden the search:

    rg -n '(requires|conflicts)\(.*%.*gcc' packages | head -40

Two particularly useful precedents emerged.

### Pantheon

Source: packages/py_pantheon_gpu/package.py

    depends_on("cxx", type=("build", "run", "test"))
    requires("%cxx=gcc", msg="Pantheon's CPU backend compiles with g++")

A positive requirement selects a particular compiler provider.

### Open3D

Source: packages/open3d/package.py

    conflicts("%cxx=gcc@:4")
    conflicts("%cxx=clang@:6")

Negative constraints exclude unsupported compiler versions.

Builtin package repository revision: c19e3b43df31f50bda355143823fae1dfbde49ae

## FTLC implementation

Original declarations:

    depends_on("cxx", type="build")
    depends_on("gcc@14:", type="build")

Revised declarations:

    depends_on("cxx", type="build")
    requires("%cxx=gcc@14:", msg="FTLC bootstrap requires GCC 14 or newer")

The original declarations required a C++ compiler and GCC
as dependencies, without explicitly requiring GCC to be
the C++ compiler provider.

The revised declarations express that relationship directly.

No bootstrap or installation methods were modified.

## Concretization experiments

### Experiment 1: automatic compiler selection

    spack spec -Il ftlc@0.4.25

Result:

    [+] oogjsik ftlc@0.4.25 %cxx=gcc@16.2.0

Spack reused the existing installation.

The result establishes compatibility with the revised
constraint, but does not independently exercise fresh
concretization.

### Experiment 2: unsupported GCC version

    spack spec -Il ftlc@0.4.25 %cxx=gcc@13

Result:

    Error: failed to concretize
    Cannot satisfy 'gcc@13'
    No additional error causes discovered

The requested configuration was rejected.

The diagnostic does not establish whether the rejection
was caused specifically by the new package requirement
or by compiler availability.

### Experiment 3: fresh concretization

    spack spec --fresh -Il ftlc@0.4.25 %cxx=gcc@16.2.0

Result:

    -   fi75b24 ftlc@0.4.25 %cxx=gcc@16.2.0
    [+] qvyh772 gcc@16.2.0
    -   nyxpnnc gcc-runtime@16.2.0

Fresh concretization succeeded with the revised recipe.

The resulting FTLC specification is not yet installed.

No compilation or installation was performed during
these three experiments.

## Spack idioms assimilated

- depends_on("cxx"): declare a language dependency.
- requires(): express a positive concretization constraint.
- conflicts(): exclude unsupported configurations.
- %cxx=gcc@14:: constrain the C++ compiler provider.
- spack spec -Il: inspect the concrete dependency graph.
- spack spec --fresh: disable reuse during concretization.
- [+]: an installed specification.
- [e]: an external specification.
- A dash: a specification not currently installed.

## Submission strategy

Initially support the documented GCC bootstrap procedure.

Investigate Clang, Intel oneAPI and additional platforms
through subsequent independent experiments and pull requests.

Documented support is not the same as technical necessity.

## Methodology

Find an established idiom.
Understand it.
Apply it.
Verify it.
Commit it.

Establish a foothold. Expand through evidence.

Crawl before walking.

## Experiment 4: fresh automatic compiler selection

    spack spec --fresh -Il ftlc@0.4.25

Result:

    -   7wmzqbk ftlc@0.4.25 %cxx=gcc@16.0.1
    [e] 5ehc5vo gcc@16.0.1

The concretizer independently selected an external GCC
compiler satisfying the declared requirement.

Fresh automatic compiler selection succeeded.

Neither fresh FTLC specification has been built yet.

Declare requirements, not implementation decisions.
