structure Even where
  double ::
  half : Nat

instance : Add Even where
  add x y := Even.double (x.half + y.half)

instance : Mul Even where
  mul x y := Even.double (2 * x.half * y.half)

instance : ToString Even where
  toString x := toString (x.half * 2)

-- instance : OfNat Even (n * 2) where
--   ofNat := Even.double n
