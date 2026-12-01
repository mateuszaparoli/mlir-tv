(set-logic QF_FP)

; Inputs
(declare-fun cond () Bool)
(declare-fun x () (_ FloatingPoint 8 24))
(declare-fun y () (_ FloatingPoint 8 24))
(declare-fun b () (_ FloatingPoint 8 24))
(declare-fun c () (_ FloatingPoint 8 24))

; Source leaf
(define-fun u () (_ FloatingPoint 8 24) (ite cond x y))

; Target leaf
(define-fun u_prime () (_ FloatingPoint 8 24) (ite (not cond) y x))

; Source reassociation tree
(define-fun src () (_ FloatingPoint 8 24) (fp.add RNE (fp.add RNE u b) c))

; Target reassociation tree
(define-fun tgt () (_ FloatingPoint 8 24) (fp.add RNE u_prime (fp.add RNE b c)))

; Query 1: Can corresponding leaves differ?
(push 1)
(assert (not (= u u_prime)))
(check-sat)
(pop 1)

; Query 2: Can complete trees differ?
(push 1)
(assert (not (= src tgt)))
(check-sat)
(get-value (src tgt))
(pop 1)
