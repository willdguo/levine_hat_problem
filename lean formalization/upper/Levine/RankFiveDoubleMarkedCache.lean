import Levine.RankFiveDoubleMarkedPacked
import Levine.ChartFieldCached

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalCutMasks
open private lookupCost from Levine.RankFiveMass
open private lower from Levine.RankFiveDoubleMarkedBounds

def cached (k : ℕ) := !selected k ||
  (decide (108 ≤ lookupCost (Archive.basis 5 k) 0) &&
    (tables k).all (fun t =>
      t.2 == DoubleMarkedCharts.price SingleCutMatrix5.matrix (cachedField (r:=5) k) t.1) &&
    DoubleMarkedBounds.packedTest 5 (tables k) (lower k))

theorem cached_eq : cached = accept := by
  funext k
  rw [cached, cachedField_eq, accept, packed]

end Levine.RankFiveDoubleMarked
