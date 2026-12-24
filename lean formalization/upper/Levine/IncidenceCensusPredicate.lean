import Levine.PhysicalCutsPredicate
import Levine.SmallCutCriteria
import Levine.WeightedStarCriteria

namespace Levine.IncidenceCensus
open SpaceCensus PhysicalChartRanks

def shortCut (r k : ℕ) : Bool :=
  (r==4 || r==6) && SmallCutTests.selected r k && SmallCutTests.test r k

def weightedStar (r k : ℕ) : Bool :=
  (r==3 || r==4) && WeightedStarData.selected r k && WeightedStarTests.test r k

def remaining (r k : ℕ) : Bool := PhysicalCuts.remaining r k && !shortCut r k && !weightedStar r k

def Required : Prop := ∀ r, 2 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

end Levine.IncidenceCensus
