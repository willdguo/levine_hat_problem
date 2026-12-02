import Levine.BookPairPriceLedgerData

/-! Reading one price ticket requires only integer arithmetic. The
triple in each entry is its slot, source hat and target hat. -/

namespace Levine.BookPair.PriceSearch

structure NumericTicket where
  terms : List (Fin 8 × Nat × Nat)
  price : Nat
  ceiling : Int

def PriceLedger.count (L : PriceLedger) : Nat := L.last+1
def PriceLedger.singleWidth (L : PriceLedger) : Nat := L.count*L.count+L.count+1
def PriceLedger.ticketCount (L : PriceLedger) : Nat := 8*L.singleWidth+L.jointCount

private def field (data : Array Nat) (bits packet j : Nat) : Nat :=
  (data[j/packet]! >>> (bits*(j%packet)))%2^bits

def PriceLedger.jointCell (L : PriceLedger) (j : Nat) : Nat :=
  let packet := match L.jointTree with
    | none => L.joints[j/16]!
    | some t => t.get (j/16)
  (packet >>> (128*(j%16)))%2^128

def PriceLedger.numericCell (L : PriceLedger) (j : Nat) : Nat :=
  if j<8*L.singleWidth then field L.singles 36 32 j
  else L.jointCell (j-8*L.singleWidth)

private def decodeCap (z : Nat) : Int := 128*(Int.ofNat (z%16777216)-2097152)

private def PriceLedger.singleTriple (L : PriceLedger) (i : Nat) : Fin 8 × Nat × Nat :=
  let j := i%L.singleWidth
  let head := min (j/L.count) L.count
  let tail := j-head*L.count
  (Fin.ofNat 8 (i/L.singleWidth),head,if tail<head then tail else tail+1)

private def unpack : Nat → Nat → List (Fin 8 × Nat × Nat)
  | 0,_ => []
  | fuel+1,z => if z=1 then [] else
    (Fin.ofNat 8 ((z >>> 8)%8),(z >>> 4)%16,z%16)::unpack fuel (z >>> 11)

def PriceLedger.numericTicket (L : PriceLedger) (j : Nat) : NumericTicket :=
  let z := L.numericCell j
  ⟨if j<8*L.singleWidth then [L.singleTriple j] else unpack 8 (z >>> 35),
    (z >>> 24)%256,decodeCap z⟩

end Levine.BookPair.PriceSearch
