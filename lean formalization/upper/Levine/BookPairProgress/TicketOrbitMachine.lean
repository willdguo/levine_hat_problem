import Levine.BookPairProjectedMachine

/-! Packed references between price tickets. Every comparison retains the
directed order within each arrow and checks its complete price and ceiling. -/
namespace Levine.BookPair.OrbitMachine
open PriceSearch

structure Permutation where
  hats : Nat
  slots : Nat
  reverse : Nat

def field (width code i : Nat) := (code >>> (width*i))%2^width

def Permutation.hat (R : Permutation) (j : Nat) := field 4 R.hats (j%16)
def Permutation.slot (R : Permutation) (u : Fin 8) := Fin.ofNat 8 (field 3 R.slots u.val)

def Permutation.move (R : Permutation) (e : Projected.Edge) : Projected.Edge :=
  let a := R.hat e.2.1
  let b := R.hat e.2.2
  if R.reverse.testBit e.1.val then (R.slot e.1,b,a) else (R.slot e.1,a,b)

def isMatch (n : Nat) (R : Permutation) (t u : NumericTicket) : Bool :=
  decide (Projected.width n t.terms≤16 ∧ Projected.width n u.terms≤16 ∧
    (t.terms.map R.move).Perm u.terms ∧ t.price=u.price ∧ u.ceiling≤t.ceiling)

def claims (n : Nat) (moves : Nat → Permutation) (L : PriceLedger)
    (available lo span packet : Nat) : Bool :=
  (List.range span).all fun j=>
    let z := (packet >>> (32*j))%4294967296
    let idx := z/256
    available.testBit idx &&
      isMatch n (moves (z%256)) (L.numericTicket ((lo+j)%L.ticketCount)) (L.numericTicket (idx%L.ticketCount))

def sparseClaims (n : Nat) (moves : Nat → Permutation) (L : PriceLedger)
    (available lo : Nat) (entries : List Nat) : Bool :=
  entries.all fun z=>
    let idx := (z >>> 8)%16777216
    available.testBit idx &&
      isMatch n (moves (z%256)) (L.numericTicket ((lo+(z >>> 32))%L.ticketCount)) (L.numericTicket (idx%L.ticketCount))

end Levine.BookPair.OrbitMachine
