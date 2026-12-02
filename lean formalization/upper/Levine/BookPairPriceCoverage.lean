import Levine.BookPairPriceLedger

/-! The combinatorial search uses the number of book hats. Once its
coverage has been checked, the numerical obligations are exactly the
tickets in the same ledger. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct Books.EdgeSearch

def PriceLedger.model (L : PriceLedger) : Diagram := ⟨L.last,0,⟨0,0⟩,⟨0,0⟩⟩

def PriceLedger.covered (L : PriceLedger) : Bool :=
  L.table.singles L.model && L.table.pairs L.model && L.table.tails &&
    L.table.check L.model 8 L.count [] (List.finRange 8) 0

private theorem check_congr (T : Table) (D E : Diagram) (same : D.last=E.last) (fuel m : ℕ)
    (pre : List PrefixEdge) (todo : List Square) (paid : ℤ) :
    T.check D fuel m pre todo paid=T.check E fuel m pre todo paid := by
  induction fuel generalizing m pre todo paid with
  | zero => rfl
  | succ fuel ih => simp only [Table.check,Diagram.count,same,ih]

theorem PriceLedger.priced (L : PriceLedger) (D : Diagram) (same : D.last=L.last)
    (coverage : L.covered=true)
    (scores : ∀ i,Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) : D.Priced := by
  simp only [covered,Bool.and_eq_true] at coverage
  obtain ⟨last,axis,left,right⟩ := D
  change last=L.last at same
  subst last
  apply Table.priced (T:=L.table)
  refine ⟨L.rows _ scores,coverage.1.1.1,coverage.1.1.2,coverage.1.2,?_⟩
  exact (check_congr L.table ⟨L.last,axis,left,right⟩ L.model rfl 8 L.count [] (List.finRange 8) 0).trans coverage.2

end Levine.BookPair.PriceSearch
