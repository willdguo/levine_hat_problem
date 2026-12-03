import Levine.BookPairProgress.CurrentCases
import Levine.BookPairProgress.CompletedPlacements
import Levine.BookPairProgress.EndpointGroup2
import Levine.BookPairProgress.EndpointGroup3
import Levine.BookPairProgress.EndpointGroup4
import Levine.BookPairProgress.EndpointGroup5
import Levine.BookPairProgress.Settled.Group0
import Levine.BookPairProgress.Settled.Group1
import Levine.BookPairProgress.Settled.Group2
import Levine.BookPairProgress.Settled.Group3
import Levine.BookPairProgress.Settled.Group4
import Levine.BookPairProgress.Settled.Group5

/-! The two finite certificates have complementary roles. Every simultaneous
placement has a chart in the joint catalogue, and all positive entries of
that catalogue admit a budget for arbitrary physical endpoints. -/
namespace Levine.BookPair.Verified
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def lastRows := EndpointGroup2.rows ++ EndpointGroup3.rows ++ EndpointGroup4.rows ++ EndpointGroup5.rows ++ SettledGroup0.rows ++ SettledGroup1.rows ++ SettledGroup2.rows ++ SettledGroup3.rows ++ SettledGroup4.rows ++ SettledGroup5.rows
private theorem lastPaid : AllPriced lastRows :=
  (((((((((EndpointGroup2.prices.append EndpointGroup3.prices).append EndpointGroup4.prices).append EndpointGroup5.prices).append SettledGroup0.prices).append SettledGroup1.prices).append SettledGroup2.prices).append SettledGroup3.prices).append SettledGroup4.prices).append SettledGroup5.prices)

private theorem finalEntries (j : Fin 8371) (h : j ∈ currentDiagrams) : j ∈ lastRows := by
  exact of_decide_eq_true (List.all_eq_true.mp
    (show currentDiagrams.all (fun k => decide (k ∈ lastRows)) = true by decide +kernel) _ h)

/-- Every normalized regular-book diagram has low baseline or is priced for
all directed arrow choices, including arrows that use fresh hats. -/
theorem all_regular_diagrams (j : Fin 8371) : (catalogue j).Low ∨ (catalogue j).Priced := by
  by_cases h : j ∈ currentDiagrams
  · exact Or.inr (lastPaid.atIndex j (finalEntries j h))
  · exact catalogue_outside_current j h

/-- Uniform price for every pair among the six regular books. -/
theorem regular_distinct_pairs : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val) :=
  distinct_pairs_of_catalogue regular_placement_coverage all_regular_diagrams

end Levine.BookPair.Verified
