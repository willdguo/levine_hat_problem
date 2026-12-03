import Levine.BookPairSiblingMachine
import Levine.BookPairPriceProgram

/-! For a fixed book prefix, the tag of a complete row changes by a
multiple of the new pair of endpoints. The finite proofs below name
the ledger positions covered by each such calculation. -/
namespace Levine.BookPair.Sibling
open PriceSearch

structure KeyShape where
  front : List Projected.Edge
  back : List Projected.Edge
  base : Nat
  scale : Nat

def KeyShape.valid (s : KeyShape) (g : Group) (n : Nat) :=
  Program.bounded 7 (s.front++s.back) && decide ((s.front++s.back).Perm g.terms ∧
    Projected.width n (s.front++s.back)=g.dim ∧
    s.base=Program.tag (s.front++(g.slot,0,0)::s.back) ∧ s.scale=2048^s.front.length)

def extended (g : Group) (e : Nat) : Group :=
  ⟨g.terms,g.slot,g.price,g.dim+e,(Projected.extend 2 g.dim (g.caps:Int) e).toNat⟩

def KeyShape.accept (s : KeyShape) (g : Group) (L : PriceLedger) (idx h k : Nat) : Bool :=
  let dim := max g.dim (max (h+1) (k+1))
  let z := L.numericCell idx
  decide (8*L.singleWidth≤ idx ∧ dim≤16) && ((z >>> 35)==s.base+s.scale*(16*h+k)) &&
    ((z >>> 24)%256==g.price) &&
    fits dim g.price (128*(Int.ofNat (z%16777216)-2097152)) (after (extended g (dim-g.dim)) h k)

def keyMarks : List Nat → Nat
  | [] => 0
  | i::us => (1 <<< i) ||| keyMarks us

inductive LedgerCover (L : PriceLedger) (n : Nat) (a : Fin 3) (base : Int) (lo : Nat) : Nat → Prop
  | group (g : Group) (s : KeyShape) (rows : List Nat) (valid : g.valid n a base=true)
      (shape : s.valid g n=true)
      (tests : rows.all (fun z => s.accept g L ((lo+z/256)%L.ticketCount) ((z/16)%16) (z%16))=true) :
      LedgerCover L n a base lo (keyMarks (rows.map (·/256)))
  | direct (ids : List Nat)
      (tests : ids.all (fun i => Projected.ticket n a base (L.numericTicket ((lo+i)%L.ticketCount)))=true) :
      LedgerCover L n a base lo (keyMarks ids)
  | unite {a0 b0 : Nat} (ha : LedgerCover L n a base lo a0) (hb : LedgerCover L n a base lo b0) :
      LedgerCover L n a base lo (a0 ||| b0)

end Levine.BookPair.Sibling
