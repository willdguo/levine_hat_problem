import Levine.UpperPhysicalCuts
import Levine.SmallCutCriteria
import Levine.WeightedStarCriteria

/-! A high physical diagram must survive the short-cut test and the weighted
vertex-star inequality. Both tests allow the rule to depend on the full hat
word. The remaining hypothesis asks about diagrams on the surviving rows. -/
namespace Levine.IncidenceCensus

open SpaceCensus PhysicalChartRanks

def shortCut (r k : ℕ) : Bool :=
  (r==4 || r==6) && SmallCutTests.selected r k && SmallCutTests.test r k

def weightedStar (r k : ℕ) : Bool :=
  (r==3 || r==4) && WeightedStarData.selected r k && WeightedStarTests.test r k

def remaining (r k : ℕ) : Bool := PhysicalCuts.remaining r k && !shortCut r k && !weightedStar r k

def Required : Prop := ∀ r, 2 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

theorem physical (rest : Required) : PhysicalCuts.Required := by
  intro r lo hi k survives
  cases hs : shortCut r k.val with
  | true =>
    simp only [shortCut,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at hs
    exact SmallCutCharts.checked_of_test hs.1.1 k hs.1.2 hs.2
  | false =>
    cases hw : weightedStar r k.val with
    | true =>
      simp only [weightedStar,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at hw
      exact WeightedStarCharts.checked_of_test hw.1.1 k hw.1.2 hw.2
    | false => exact rest r lo hi k (by simp [remaining,survives,hs,hw])

end Levine.IncidenceCensus

namespace Levine

theorem unrestrictedUpperBound_of_incidence_census_and_book_pairs (graphs : IncidenceCensus.Required)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physical_cuts_and_book_pairs (IncidenceCensus.physical graphs) books

end Levine
