# Bounded SMT Enumeration of Floating-Point Reduction Associations in MLIR-TV

This is the artifact of the work:\\
"Bounded SMT Enumeration of Floating-Point Reduction Associations in MLIR-TV"
by Mateus Faria Zaparoli Monteiro.
It was made for the DCC831: Theory and Practice of SMT Solvers class\\
by the professor Haniel Barbosa, Computer Science Department, UFMG.
\\
This work was done on top of [MLIR-TV](https://github.com/aqjune/mlir-tv) repository.

## Requirements

- Fedora 44 (test environment)
- LLVM/MLIR commit 7eb326441356f9e9aafa6d9f982c3c19ac6cad22
- Z3 4.16.0 including development libs
- CMake 4.3.0, Ninja 1.13.2 and a C++ compiler.
- cvc5 is not required to reproduce the report results.

## Building LLVM/MLIR

To build the project you will need first to build the [llvm-project](https://github.com/llvm/llvm-project)
```
git clone https://github.com/llvm/llvm-project.git
cd llvm-project
git checkout 7eb326441356f9e9aafa6d9f982c3c19ac6cad22
``` 

Then, to build the project, run:
Note: the llvm-project is a really big project and can take a few hours to build.
```
cmake -S llvm -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$HOME/llvm-install" \
  -DLLVM_ENABLE_PROJECTS=mlir \
  -DLLVM_TARGETS_TO_BUILD=X86 \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_ENABLE_EH=OFF \
  -DLLVM_ENABLE_RTTI=OFF \
  -DBUILD_SHARED_LIBS=OFF \
  -DCMAKE_C_COMPILER=/usr/bin/cc \
  -DCMAKE_CXX_COMPILER=/usr/bin/c++
```
\\
And:
\\
```
cmake --build build -j4
cmake --install build
```
\\
## Building MLIR-TV
After building LLVM/MLIR you will need to enter the root directory of this artifact repository to build MLIR-TV

```
cd /path/to/modified/mlir-tv

export MLIR_ROOT="$HOME/llvm-install"

cmake -S . -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DUSE_Z3=ON \
  -DUSE_cvc5=OFF \
  -DMLIR_ROOT="$MLIR_ROOT" \
  -DLLVM_DIR="$MLIR_ROOT/lib/cmake/llvm" \
  -DMLIR_DIR="$MLIR_ROOT/lib/cmake/mlir"

cmake --build build -j4
```

## Running Experiments

To run the project and the experiments created by this work, simply enter this mlir-tv fork repository root directory and run the command:
```
./scripts/run-experiments.sh
```
The script generates the results in results/experiments.csv and the logs in results/logs/. Please note that running the script will overwrite the actual results that the report was based will be replaced.


## Benchmark
The benchmark for this work was the set of hand-written MLIR test-cases written to evaluate the bounded floating-point reassociation extension that this artifact brings. All the tests created for this work are placed in tests/associativity/ and each experiment compares a source and a target program. The exact source-target pairs used in evaluation are specified in scripts/run-experiments.sh\\
