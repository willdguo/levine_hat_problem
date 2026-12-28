import Levine.MiddleRankIndex
import Levine.ChartWalshData.SignedPivot6_61
import Levine.ChartWalshData.SignedPivot6_140
import Levine.ChartWalshData.SignedPivot6_383
import Levine.ChartWalshData.SignedPivot6_408

namespace Levine.RecoveredPhysicalDeltaShards.Rank6FourStandaloneD20261227
open SpaceCensus PhysicalChartRanks MiddleRankIndex ChartWalshPrice

/-- Exactly these four standalone graph proofs, without importing GraphBatch. -/
def index : Verified 6 := Verified.ofList [
  Verified.single (r := 6) (k := 61) SignedPivot6_61.checked,
  Verified.single (r := 6) (k := 140) SignedPivot6_140.checked,
  Verified.single (r := 6) (k := 383) SignedPivot6_383.checked,
  Verified.single (r := 6) (k := 408) SignedPivot6_408.checked]

def mask : Nat := 0x1000000800000000000000000000000000000000000000000000000000000000000100000000000000000002000000000000000

theorem bits_eq : index.bits = mask := by decide +kernel

theorem checked (k : Fin (Archive.count 6)) (h : mask.testBit k.val = true) :
    Checked (Archive.basis 6 k.val) := by
  intro n
  exact index.sound k (by rw [bits_eq]; exact h)

end Levine.RecoveredPhysicalDeltaShards.Rank6FourStandaloneD20261227
