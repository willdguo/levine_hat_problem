import Levine.SearchChecks
import Levine.MixedBookFour
import Levine.SevenProductRouting
import Levine.SevenProductCertificate
import Levine.FiveHatMergedFamily

/-! Only the third five-hat record still needs its average estimate.
The exceptional seven-hat family only needs numerical prices on the
thirty placements that survived the physical overlap search. -/

namespace Levine

open Anchor FiniteGame OldProfile
open scoped Classical

namespace SevenProduct

theorem productPrices_of_ledgers (checked : ∀ k : Fin 30, ∃ L : Ledger, L.Verified k) :
    Classification.ProductPrices (fun k => k=0) := by
  rintro n hn g T hT y z hy hz ⟨_,rfl,ya⟩ ⟨_,rfl,za⟩
  obtain ⟨A⟩ := chart_of_occurs hn g T y ya
  obtain ⟨B⟩ := chart_of_occurs hn g T z za
  obtain ⟨v,member,physical,aligned⟩ := high_survivor A B hT hy hz
  obtain ⟨i,hi⟩ := List.get_of_mem member
  let k : Fin 30 := ⟨i.val,by simpa only [survivor_count] using i.isLt⟩
  have eq : survivor k=v := hi
  rw [←eq] at physical aligned
  obtain ⟨L,hL⟩ := checked k
  exact certificate_of_ledger A B hT k physical aligned L hL

end SevenProduct

namespace Classification

/-- The third record may coexist with either or both of the cycle records. -/
def ThirdFiveHatBound : Prop :=
  ∀ n (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n),
    Maximizes (halfRange hn g) T →
    (∀ y, IsHigh hn g T y → ∃ k : Fin 10, 0<k.val ∧ k.val≤3 ∧
      OccursOnChart hn g T y (coreScreen k).row) →
    (∃ z, IsHigh hn g T z ∧ OccursOnChart hn g T z (coreScreen 1).row) →
    bestValue hn g ≤ 2/5

theorem fiveHatAverages_of_third (third : ThirdFiveHatBound) : FiveHatAverages := by
  intro n hn g T hT large five
  exfalso
  apply large.not_ge
  by_cases special : ∃ z, IsHigh hn g T z ∧ OccursOnChart hn g T z (coreScreen 1).row
  · exact third n hn g T hT five special
  · apply FiveHats.Joint.upper_of_two_cycles hT
    intro y hy
    obtain ⟨k,lo,hi,occ⟩ := five y hy
    have cases : ∀ k : Fin 10,0<k.val → k.val≤3 → k=1 ∨ k=2 ∨ k=3 := by decide
    rcases cases k lo hi with rfl|rfl|rfl
    · exact (special ⟨y,hy,occ⟩).elim
    · exact ⟨false,occ⟩
    · exact ⟨true,occ⟩

end Classification

/-- The remaining hypotheses after the geometric seven-hat
enumeration and the full two-cycle five-hat bound. -/
theorem unrestrictedUpperBound_of_remaining
    (graphs : VisibleCensus.RankedGraphCheck)
    (mixedBooks : ∀ k : Fin 10, 5≤k.val → Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val))
    (seven : ∀ k : Fin 30, ∃ L : SevenProduct.Ledger, L.Verified k)
    (five : Classification.ThirdFiveHatBound) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (VisibleCensus.terminalCoverage_of_ranked graphs)
      (Mixed.mixedSevenExclusion_of_five_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      (SevenProduct.productPrices_of_ledgers seven) (Classification.fiveHatAverages_of_third five))))

end Levine
