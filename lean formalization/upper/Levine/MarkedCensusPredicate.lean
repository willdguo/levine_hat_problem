import Levine.CertifiedCensusPredicate
import Levine.RankFourMarked
import Levine.RankThreeSingleTest
import Levine.MarkedCutTests

namespace Levine.MarkedCensus
open SpaceCensus PhysicalChartRanks
open private priceTest from Levine.RankThreeSingleTest

def choice (r k : ℕ) : Bool :=
  if r = 3 then RankThreeMasks.choice k != 0 else if r = 4 then RankFourMarked.selected k else false

def marked (r k : ℕ) : Bool :=
  choice r k && (if r = 3 then priceTest k else RankFourMarked.test k)

def remaining (r k : ℕ) := CertifiedCensus.remaining r k && !marked r k

def Required : Prop := ∀ r, 3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

end Levine.MarkedCensus
