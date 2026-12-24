import Levine.ScreenedChartsPredicate
import Levine.RankFiveMass
import Levine.RankSevenRowIndices

namespace Levine.PhysicalCuts
open SpaceCensus PhysicalChartRanks

def seven (k : ℕ) : Bool := RankSeven.Verified.rows.any (fun a => a.val == k)

def remaining (r k : ℕ) : Bool :=
  ScreenedCharts.remaining r k && (r != 5 || !RankFiveMass.heavy k) && (r != 7 || !seven k)

def Required : Prop := ∀ r, 2 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

end Levine.PhysicalCuts
