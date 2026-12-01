z3 -in <<'SMT'
(set-logic QF_FP)

(declare-fun cond () Bool)
(declare-fun x () (_ FloatingPoint 8 24))
(declare-fun y () (_ FloatingPoint 8 24))

(define-fun u () (_ FloatingPoint 8 24)
  (ite cond x y))

(define-fun u_prime () (_ FloatingPoint 8 24)
  (ite cond y x))

(assert (not (= u u_prime)))

(check-sat)
(get-model)
SMT
