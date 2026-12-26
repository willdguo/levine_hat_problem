import Levine.MiddleRankIndex
import Levine.RecoveredPhysicalVerifiedParts.Rank5AfterD20261225_1103SplitArithmetic
import Levine.ChartWalshData.SignedPivot5_668
import Levine.ChartWalshData.SignedPivot5_695
import Levine.ChartWalshData.SignedPivot5_697
import Levine.ChartWalshData.SignedPivot5_757
import Levine.ChartWalshData.SignedPivot5_782
import Levine.ChartWalshData.SignedPivot5_787
import Levine.ChartWalshData.SignedPivot5_894

namespace Levine.RecoveredPhysicalVerified.Rank5AfterD20261225_1103
open MiddleRankIndex (Verified)
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option profiler true

/-- A literal-mask certificate independent of the older rank-five registry. -/
def delta : Verified 5 := ⟨Split.deltaMask, by
  intro k h
  rw [← Split.deltaLiteral] at h
  simp only [Nat.testBit_or, Nat.testBit_two_pow, Nat.zero_testBit, Bool.or_eq_true,
    decide_eq_true_eq, Bool.false_eq_true, or_false] at h
  rcases h with h | h | h | h | h | h | h
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_668.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_695.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_697.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_757.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_782.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_787.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot5_894.checked⟩

theorem deltaBits : delta.bits = Split.deltaMask := rfl

end Levine.RecoveredPhysicalVerified.Rank5AfterD20261225_1103
