import Levine.SevenProductEnvelope
import Levine.SevenProductLedger

/-! The numerical test for a single edge splits the visible words
according to their outside bits and checks both possible signs. -/

namespace Levine.SevenProduct.Single
open CutSpace FiniteGame Finset
open scoped BigOperators Classical

abbrev Outside (e : Extra) := Fin (2^e.val)

def fixed (e : Extra) (z : Outside e) (j : Fin (hats e)) : ℤ :=
  if h : j.val<7 then Cache.columnAt 0 ⟨j.val,h⟩
  else if z.val.testBit (j.val-7) then (Cache.unitVec 0:ℤ) else 0

def flag (b : Fin 2) : Bool := b==1
def tone (b : Fin 2) : ℤ := if flag b then -1 else 1

def packed (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) (b : Fin 2) : ℤ :=
  262144*(Cache.unitVec 0:ℤ) + 128*((fixed r.extra z (r.atHat t.source)-
    fixed r.extra z (r.atHat t.target))*tone b)+
    7*(r.price:ℤ)*((Envelope.code k t.slot (flag b):ℤ)-256*(Cache.unitVec 0:ℤ))

def proposed (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) : ℕ :=
  Cache.guess 0 (packed r k t z)

def ceiling (r : Ray) (k : Fin 30) (t : Term) (z : Outside r.extra) : ℤ :=
  (proposed r k t z:ℤ)%4294967295 - 262144*128

def passes (r : Ray) (k : Fin 30) (t : Term) : Bool :=
  decide (2≤r.price ∧ r.price≤128) &&
  (List.finRange (2^r.extra.val)).all (fun z => Cache.check 0 (proposed r k t z) (packed r k t z)) &&
  decide (5*(2^(11-hats r.extra):ℤ)*(∑ z,ceiling r k t z)-1792*(r.price:ℤ)*2048≤r.ceiling)

end Levine.SevenProduct.Single

namespace Levine.SevenProduct

def Ray.fastPasses (r : Ray) (k : Fin 30) : Bool :=
  match r.terms with
  | [t] => Single.passes r k t
  | _ => r.Passes k

def Ticket.fastValid (k : Fin 30) (t : Ticket) : Bool :=
  (hats t.extra == needed t.ray.terms) && t.ray.fastPasses k

end Levine.SevenProduct
