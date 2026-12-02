import Levine.BookPairPriceSearch
import Levine.BookPairPriceKey

/-! Each price is read from the numerical ticket whose ordered slots
and endpoints agree with the requested group. Any ordering of the
search is legitimate once all its branches have been checked. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch

set_option maxRecDepth 8192

structure RawTicket where
  terms : List PrefixEdge
  price : ℕ
  ceiling : ℤ

def numericEdge (t : Program.Edge) : PrefixEdge := ⟨t.1,t.2.1,t.2.2⟩

def encodeEdge (t : PrefixEdge) : Program.Edge := (t.slot,t.head,t.tail)

@[simp] theorem numeric_encode (t : PrefixEdge) : numericEdge (encodeEdge t)=t := rfl

@[simp] theorem encode_numeric (t : Program.Edge) : encodeEdge (numericEdge t)=t := rfl

def PriceLedger.ticket (L : PriceLedger) (i : Fin L.ticketCount) : RawTicket :=
  let r := L.numericTicket i.val
  ⟨r.terms.map numericEdge,r.price,r.ceiling⟩

theorem PriceLedger.ticket_numeric (L : PriceLedger) (i : Fin L.ticketCount) :
    (L.ticket i).terms=(L.numericTicket i.val).terms.map numericEdge ∧
    (L.ticket i).price=(L.numericTicket i.val).price ∧
    (L.ticket i).ceiling=(L.numericTicket i.val).ceiling := ⟨rfl,rfl,rfl⟩

def PriceLedger.lookup (L : PriceLedger) (ts : List PrefixEdge) : Option (Fin L.ticketCount) :=
  L.rawLookup (ts.map encodeEdge)

def Program.Block.physical : Program.Block → Levine.BookPair.PriceSearch.Block
  | .single u => .single u
  | .pair u v => .pair u v

def PriceLedger.table (L : PriceLedger) : Table where
  cost ts := L.rawCost (ts.map encodeEdge)
  high := L.rawHigh
  pair := L.rawPair
  plan l := (L.rawBlocks l).map Program.Block.physical
  tail := L.rawTail
  next pre := L.rawNext (pre.map encodeEdge)

/-- The candidate index is checked against the full numerical ticket. -/
theorem PriceLedger.rawLookup_terms {L : PriceLedger} {ts : List Program.Edge} {i : Fin L.ticketCount}
    (hit : L.rawLookup ts=some i) : (L.numericTicket i.val).terms=ts := by
  unfold rawLookup at hit
  cases candidate : L.proposed ts with
  | none => simp [candidate] at hit
  | some j =>
    rw [candidate] at hit
    change (if h : j<L.ticketCount then if L.rawTermsAgree j ts then some ⟨j,h⟩ else none else none)=some i at hit
    split at hit
    · rename_i bounded
      split at hit
      · rename_i same
        have eq : (⟨j,bounded⟩ : Fin L.ticketCount)=i := Option.some.inj hit
        subst i
        exact L.rawTermsAgree_sound j ts same
      · contradiction
    · contradiction

/-- Every cap used by the search is the cap on the same decoded ticket
that was verified numerically. -/
theorem PriceLedger.rows (L : PriceLedger) (D : Diagram)
    (checked : ∀ i,Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) :
    L.table.Rows D := by
  intro ts h hit
  change (L.rawLookup (ts.map encodeEdge)).map (fun i => (L.ticket i).ceiling)=some h at hit
  cases s : L.rawLookup (ts.map encodeEdge) with
  | none => simp [s] at hit
  | some i =>
    simp only [s,Option.map_some,Option.some.injEq] at hit
    have eq : (L.ticket i).terms=ts := by
      change (L.numericTicket i.val).terms.map numericEdge=ts
      rw [rawLookup_terms s,List.map_map]
      simp [Function.comp_def]
    exact ⟨(L.ticket i).price,eq ▸ hit ▸ checked i⟩

end Levine.BookPair.PriceSearch
