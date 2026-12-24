import Levine.PhysicalChartPredicate
import Levine.RankSixMassSelect
import Levine.PhysicalPlaneArchiveLookup

namespace Levine.ScreenedCharts
open SpaceCensus PhysicalChartRanks

def remaining (r k : ℕ) : Bool :=
  (PhysicalPlaneArchive.normal r k == 0) && (r != 6 || !RankSixMass.heavy k) &&
    (r != 7 || (k != 3 && k != 9))

def Required : Prop := ∀ r, 2≤r → r≤7 → ∀ k : Fin (Archive.count r),
  remaining r k.val=true → Checked (Archive.basis r k.val)

end Levine.ScreenedCharts
