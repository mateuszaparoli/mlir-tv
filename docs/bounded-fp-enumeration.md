## 1. Objective and Scope

### 1.1 Objective

This project investigates an alternative SMT encoding for small floating-point reductions in MLIR-TV.

The proposed approach explicitly enumerates the possible binary parenthesizations of an ordered sequence of floating-point operands and translates each resulting expression into SMT using IEEE-754 floating-point arithmetic.

Unlike an encoding that assumes mathematical associativity, this approach preserves the rounding behavior of each individual floating-point addition.

The main objective is to integrate this bounded encoding into MLIR-TV and experimentally evaluate its verification capabilities, computational cost, and limitations compared to the existing reduction encodings.

### 1.2 Initial Scope

The initial implementation considers:

- Floating-point addition operations (`arith.addf`) with type `f32`.
- Reductions containing three or four operands.
- Binary association trees that preserve the original operand order.
- IEEE-754 floating-point addition with roundNearestTiesToEven (RNE).
- Concrete SMT floating-point expressions.
- Reductions represented using `linalg.generic` in MLIR.
- Experimental analysis of reductions marked with `fastmath<reassoc>`.

The treatment of reduction initialization values will be defined explicitly before integration with `linalg.generic`.

### 1.3 Semantic Assumptions

The proposed encoding enumerates alternative evaluation orders permitted by the selected tree model. It does not assume that floating-point addition is associative.

The set of enumerated numerical results is an experimental model and must not automatically be interpreted as the complete semantics of LLVM/MLIR `reassoc`.

In particular, the presence of `reassoc` permits certain compiler transformations but does not imply numerical equivalence between different association trees.

Therefore, the correctness of each SMT query must be interpreted according to the specific property being verified.

### 1.4 Expected Outcome

The expected outcome is a bounded SMT encoding integrated into MLIR-TV, together with reproducible experiments comparing it against the existing encoding strategies.

The project does not assume that enumeration will improve verification performance or coverage. Instead, it aims to determine experimentally when the approach is useful and what limitations arise from explicitly representing multiple floating-point associations.
