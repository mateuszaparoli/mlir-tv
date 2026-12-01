(set-logic QF_FP)

; Three f32 operands
(define-fun a () (_ FloatingPoint 8 24)
  ((_ to_fp 8 24) #x4c000000))

(define-fun b () (_ FloatingPoint 8 24)
  ((_ to_fp 8 24) #xcc000000))

(define-fun c () (_ FloatingPoint 8 24)
  ((_ to_fp 8 24) #x3f800000))

; Source: (a + b) + c
(define-fun src () (_ FloatingPoint 8 24)
  (fp.add RNE (fp.add RNE a b) c))

; Target: a + (b + c)
(define-fun tgt () (_ FloatingPoint 8 24)
  (fp.add RNE a (fp.add RNE b c)))

; Local reassociation permissions
(define-fun reassoc1 () Bool true)
(define-fun reassoc2 () Bool true)

; Rule R1: condition C1
(define-fun allowed () Bool
  (and reassoc1 reassoc2))

; Both permission and numerical difference
(assert (and allowed (not (= src tgt))))

(check-sat)
(get-value (src tgt allowed))
