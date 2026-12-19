import Levine.RankFiveDoubleMarkedBounds
import Levine.DoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus PhysicalCutMasks
open private lookupCost from Levine.RankFiveMass
open private lower from Levine.RankFiveDoubleMarkedBounds

def packed (k : ℕ) :=
  decide (108 ≤ lookupCost (Archive.basis 5 k) 0) &&
    (tables k).all (fun t => t.2 == DoubleMarkedCharts.price SingleCutMatrix5.matrix (field (r:=5) k) t.1) &&
    DoubleMarkedBounds.packedTest 5 (tables k) (lower k)

theorem quick_of_packed {k : ℕ} (h : packed k = true) : quickTest k = true := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp h
  exact Bool.and_eq_true_iff.mpr ⟨a, DoubleMarkedBounds.test_of_packed b⟩

def accept (k : ℕ) := !selected k || packed k

theorem quick_of_accept {k : ℕ} (h : accept k = true) (sel : selected k = true) :
    quickTest k = true := by
  apply quick_of_packed
  simpa [accept, sel] using h

end Levine.RankFiveDoubleMarked
