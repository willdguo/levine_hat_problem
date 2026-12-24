import Levine.MarkedCensusPredicate
import Levine.SmallCutTests
import Levine.WeightedStarData.Complete
import Levine.RankFourMarkedData.All

namespace Levine.RankFourCompactBase
open SpaceCensus

def base (k : ℕ) : Bool :=
  PhysicalCuts.remaining 4 k && !SmallCutTests.selected 4 k &&
    !WeightedStarData.selected 4 k && !RankFourMarked.selected k

theorem base_eq (k : Fin (Archive.count 4)) :
    MarkedCensus.remaining 4 k.val = base k.val := by
  simp [base, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, SmallCutTests.rows4 k.val (Nat.zero_le _) k.isLt,
    WeightedStarTests.four k.val (Nat.zero_le _) k.isLt,
    RankFourMarked.markedAll k.val (Nat.zero_le _) k.isLt]

end Levine.RankFourCompactBase
