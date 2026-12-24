import Levine.MarkedCensusPredicate

namespace Levine.RankFiveCompactBase
open SpaceCensus

def base (k : ℕ) : Bool := PhysicalCuts.remaining 5 k

theorem base_eq (k : Fin (Archive.count 5)) :
    MarkedCensus.remaining 5 k.val = base k.val := by
  simp [base, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar]

end Levine.RankFiveCompactBase
