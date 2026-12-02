import Levine.BookPairPriceCoverage

/-! Some layouts use a fixed partition of the eight slots. For such a
layout only the one- and two-slot bounds in that partition are needed. -/

namespace Levine.BookPair.PriceSearch

open SevenProduct

def Table.direct (T : Table) (D : Diagram) : Bool :=
  let all := List.finRange 8
  let plan := T.plan all
  decide ((plan.map T.blockCost).sum≤target) && T.singles D && decide ((plan.flatMap Block.slots).Perm all) &&
    plan.all (fun b => match b with | .single _ => true | .pair u v => T.pairTest D u v)

theorem Table.priced_direct {T : Table} {D : Diagram} (rows : T.Rows D) (root : T.direct D=true) : D.Priced := by
  simp only [direct,Bool.and_eq_true,decide_eq_true_eq] at root
  obtain ⟨⟨⟨total,single⟩,slots⟩,pairs⟩ := root
  intro n c ed different
  have assemble (bs : List Block)
      (good : bs.all (fun b => match b with | .single _ => true | .pair u v => T.pairTest D u v)=true) :
      Pays D c ed (bs.flatMap Block.slots) (bs.map T.blockCost).sum := by
    induction bs with
    | nil => exact pays_empty _ _
    | cons b bs ih =>
      obtain ⟨one,rest⟩ := Bool.and_eq_true_iff.mp good
      cases b with
      | single u => exact (T.single_high rows single c ed different u).append (ih rest)
      | pair u v => exact (T.pair_of_test rows single c ed different u v one).append (ih rest)
  exact (((assemble _ pairs).perm slots).mono total).partition

def PriceLedger.accepted (L : PriceLedger) : Bool := L.table.direct L.model || L.covered

theorem PriceLedger.priced_of_accepted (L : PriceLedger) (D : Diagram) (same : D.last=L.last)
    (tested : L.accepted=true)
    (scores : ∀ i,Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling) : D.Priced := by
  rw [accepted,Bool.or_eq_true] at tested
  rcases tested with root|all
  · obtain ⟨last,axis,left,right⟩ := D
    change last=L.last at same
    subst last
    exact L.table.priced_direct (L.rows _ scores) root
  · exact L.priced D same all scores

end Levine.BookPair.PriceSearch
