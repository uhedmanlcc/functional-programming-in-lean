structure Pos where
  succ ::
  pred : Nat

instance : Add Pos where
  add x y := Pos.succ (x.pred + y.pred + 1)

instance : Mul Pos where
  mul x y := Pos.succ ((x.pred + 1) * (y.pred + 1) - 1)

instance : ToString Pos where
  toString x := toString (x.pred + 1)

instance : OfNat Pos (n + 1) where
  ofNat := Pos.succ n

#eval (Pos.succ 3 + Pos.succ 4)
