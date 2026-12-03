import Levine.WeightedStarData
import Levine.RankFiveMass
import Levine.Quotient.Archive.Dims3
import Levine.Quotient.Archive.Dims4
namespace Levine.WeightedStarTests
open SpaceCensus SpaceCensus.CensusTable WeightedStarData
open private lookupCost lookup_eq from Levine.RankFiveMass
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def lower (r : ℕ) := if r=3 then 26 else 54

def test (r k : ℕ) := !selected r k ||
  (decide (lower r ≤ lookupCost (Archive.basis r k) 0) &&
    WeightedStarBudget.pays (first r k) (Archive.basis r k) (r+3) 16 &&
    WeightedStarBudget.pays (second r k) (Archive.basis r k) (r+4) 32)

end Levine.WeightedStarTests
