import Levine.MiddleRankIndex
import Levine.Dec27HistoricalDeltaD5

namespace Levine.Dec27HistoricalRankFiveAssembly
open SpaceCensus PhysicalChartRanks MiddleRankIndex
open Levine.Dec27HistoricalMaskArithmetic Levine.Dec27HistoricalDeltaD5
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 8192

def extraMask : Nat := 0x40000000000000000000000000000000080000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000010000004000000000000000040000000000000000002000000000000000000000000000000000000000000000200000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000080800000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000

theorem extraRows : extraMask = rowsMask [112, 455, 463, 769, 1204, 1255, 2070, 2109, 2293, 2370, 2438, 2464, 2508, 2925, 2995, 3126] := by decide +kernel

theorem covers : d5Earlier5 &&& (recovered5 ||| extraMask) = d5Earlier5 := by decide +kernel

theorem fromIndices (recovered extra : Verified 5)
    (hr : recovered.bits = recovered5) (he : extra.bits = extraMask)
    (k : Fin (Archive.count 5)) (h : d5Earlier5.testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  have hh : (d5Earlier5 &&& (Verified.union recovered extra).bits).testBit k.val = true := by
    change (d5Earlier5 &&& (recovered.bits ||| extra.bits)).testBit k.val = true
    rw [hr, he, covers]
    exact h
  rw [Nat.testBit_and] at hh
  intro m
  exact (Verified.union recovered extra).sound k (Bool.and_eq_true_iff.mp hh).2

end Levine.Dec27HistoricalRankFiveAssembly
