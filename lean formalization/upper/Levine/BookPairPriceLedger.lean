import Levine.BookPairPriceSearch
import Levine.BookPairNumericTicket
import Levine.BookPairHashLookup

/-! A ledger stores all singleton tickets by endpoint index. Longer
ordered prefixes are keyed by their slot and endpoint labels. A lookup
checks that the decoded list equals the requested list. The same row
then supplies its price and its numerical support proof. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch

set_option maxRecDepth 8192

structure RawTicket where
  terms : List PrefixEdge
  price : ℕ
  ceiling : ℤ

private def field (data : Array ℕ) (bits packet j : ℕ) : ℕ :=
  ((data[j/packet]!) >>> (bits*(j%packet)))%2^bits

private def tag : List PrefixEdge → ℕ
  | [] => 1
  | h::ts => 2048*tag ts+256*h.slot.val+16*h.head+h.tail

def numericEdge (t : Fin 8 × ℕ × ℕ) : PrefixEdge := ⟨t.1,t.2.1,t.2.2⟩

def PriceLedger.ticket (L : PriceLedger) (i : Fin L.ticketCount) : RawTicket :=
  let r := L.numericTicket i.val
  ⟨r.terms.map numericEdge,r.price,r.ceiling⟩

theorem PriceLedger.ticket_numeric (L : PriceLedger) (i : Fin L.ticketCount) :
    (L.ticket i).terms=(L.numericTicket i.val).terms.map numericEdge ∧
    (L.ticket i).price=(L.numericTicket i.val).price ∧
    (L.ticket i).ceiling=(L.numericTicket i.val).ceiling := ⟨rfl,rfl,rfl⟩

private def PriceLedger.findJoint (L : PriceLedger) (key : ℕ) :
    ℕ → ℕ → ℕ → Option (Fin L.ticketCount)
  | 0,_,_ => none
  | fuel+1,low,high =>
    let mid := (low+high)/2
    if ok : mid<L.jointCount then
      let z := L.jointCell mid >>> 35
      if z=key then some ⟨8*L.singleWidth+mid,by dsimp [ticketCount];omega⟩
      else if z<key then L.findJoint key fuel (mid+1) high else L.findJoint key fuel low mid
    else none

private def PriceLedger.candidate (L : PriceLedger) (ts : List PrefixEdge) : Option (Fin L.ticketCount) :=
  match ts with
  | [] => none
  | [t] =>
    let idx := t.slot.val*L.singleWidth+t.head*L.count+(if t.tail<t.head then t.tail else t.tail-1)
    if h : idx<8*L.singleWidth then some ⟨idx,h.trans_le (by dsimp [ticketCount];omega)⟩ else none
  | _ =>
    if L.hashReady then do
      let row ← L.hashJoint (tag ts)
      if h : row<L.jointCount then some ⟨8*L.singleWidth+row,by dsimp [ticketCount];omega⟩ else none
    else L.findJoint (tag ts) 24 0 L.jointCount

def PriceLedger.lookup (L : PriceLedger) (ts : List PrefixEdge) : Option (Fin L.ticketCount) :=
  (L.candidate ts).filter fun i => (L.ticket i).terms==ts

private def PriceLedger.bound (L : PriceLedger) (j : ℕ) : ℤ :=
  128*((field L.bounds 32 32 j:ℤ)-33554432)

private def mask (ts : List Square) : ℕ := ts.foldl (fun z u => z ||| (1 <<< u.val)) 0

private def blocks : ℕ → ℕ → List Block
  | 0,_ => []
  | fuel+1,z =>
    let a := z%128
    if a=0 then [] else
      (if a≤8 then Block.single (Fin.ofNat 8 (a-1))
        else Block.pair (Fin.ofNat 8 ((a-9)/8)) (Fin.ofNat 8 (a-9)))::blocks fuel (z >>> 7)

def PriceLedger.table (L : PriceLedger) : Table where
  cost ts := (L.lookup ts).map fun i => (L.ticket i).ceiling
  high u := L.bound u.val
  pair u v := L.bound (8+8*u.val+v.val)
  plan l := blocks 8 (field L.suffixes 88 16 (mask l) >>> 32)
  tail l := 128*((field L.suffixes 88 16 (mask l)%4294967296:ℕ)-((33554432:ℕ):ℤ))
  next pre :=
    match pre with
    | [] => L.rootSlot
    | _ =>
      match L.candidate pre with
      | none => 0
      | some i => Fin.ofNat 8 ((L.numericCell i.val) >>> 32)

/-- Every cap used by the search is the cap on the same decoded ticket
that was verified numerically. -/
theorem PriceLedger.rows (L : PriceLedger) (D : Diagram)
    (checked : ∀ i,Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) :
    L.table.Rows D := by
  intro ts h hit
  change (L.lookup ts).map (fun i => (L.ticket i).ceiling)=some h at hit
  cases s : L.lookup ts with
  | none => simp [s] at hit
  | some i =>
    simp only [s,Option.map_some,Option.some.injEq] at hit
    have eq := beq_iff_eq.mp (Option.filter_eq_some_iff.mp s).2
    exact ⟨(L.ticket i).price,eq ▸ hit ▸ checked i⟩

end Levine.BookPair.PriceSearch
