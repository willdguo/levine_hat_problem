import Levine.PhysicalChartRanks
import Levine.RankSixMass
import Levine.PhysicalPlaneArchive

/-! The surviving quotient rows are the only rows at which the physical
graph classification still needs a proof. A rejected row either admits
no physical graph or supplies a single exterior price for every decoder. -/

namespace Levine.ScreenedCharts

open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus PhysicalChartRanks

set_option maxRecDepth 65536
set_option maxHeartbeats 0

def remaining (r k : ℕ) : Bool :=
  (PhysicalPlaneArchive.normal r k == 0) && (r != 6 || !RankSixMass.heavy k) &&
    (r != 7 || (k != 3 && k != 9))

theorem counts : [2,3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (remaining r)).length)
    = [112,1480,5906,4331,508,34] := by decide +kernel

def Required : Prop := ∀ r, 2≤r → r≤7 → ∀ k : Fin (Archive.count r),
  remaining r k.val=true → Checked (Archive.basis r k.val)

private theorem from_price (b : Basis) (priced : ∀ (n : ℕ) (d : Levine.Catalogue.Diagram n),
    LinearMap.range (projected d.first d.second)=decode b → ∃ w,VisibleCensus.priceCheck d w) : Checked b := by
  intro n i j distinct _ image f high
  let d : Levine.Catalogue.Diagram n := ⟨i,j,distinct⟩
  obtain ⟨w,hw⟩ := priced n d image
  obtain ⟨p,ph⟩ := ArchivePhysical.exists_high_decoder d (Function.Embedding.refl _) f high
  exact (VisibleCensus.price_excludes d w hw p ph).elim

private theorem seven_rows (k : Fin 37) (h : k.val=3 ∨ k.val=9) : k=3 ∨ k=9 := by
  rcases h with h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Fin.ext h)

theorem terminal (rest : Required) : Classification.TerminalCoverage := by
  apply PhysicalChartRanks.terminal
  intro r lo hi k
  by_cases plane : PhysicalPlaneArchive.normal r k.val=0
  · by_cases six : r=6
    · subst r
      cases hm : RankSixMass.heavy k.val with
      | true => exact from_price _ (fun _ d h => ⟨_,RankSixMass.price d k hm h⟩)
      | false => exact rest 6 lo hi k (by simp [remaining,plane,hm])
    · by_cases seven : r=7
      · subst r
        by_cases mass : k.val=3 ∨ k.val=9
        · exact from_price _ (fun _ d h => ⟨_,RankSeven.rows_three_nine d k (seven_rows k mass) h⟩)
        · have left : k.val≠3 := fun h => mass (Or.inl h)
          have right : k.val≠9 := fun h => mass (Or.inr h)
          exact rest 7 lo hi k (by simp [remaining,plane,left,right])
      · exact rest r lo hi k (by simp [remaining,plane,six,seven])
  · intro i j distinct _ image _ _
    exact (PhysicalPlaneArchive.excludes lo hi k plane i j distinct image.le).elim

end Levine.ScreenedCharts

namespace Levine

theorem unrestrictedUpperBound_of_remaining_charts_and_books
    (graphs : ScreenedCharts.Required)
    (mixedBooks : ∀ k∈Mixed.afterEight,Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4≤k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (ScreenedCharts.terminal graphs)
      (Mixed.mixedSevenExclusion_of_two_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
