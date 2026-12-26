import Levine.MiddleRankIndex
import Levine.RecoveredPhysicalVerifiedParts.Rank4AfterD20261225_1103SplitArithmetic
import Levine.ChartWalshData.SignedPivot4_413
import Levine.ChartWalshData.SignedPivot4_419
import Levine.ChartWalshData.SignedPivot4_439
import Levine.ChartWalshData.SignedPivot4_458
import Levine.ChartWalshData.SignedPivot4_465

namespace Levine.RecoveredPhysicalVerified.Rank4AfterD20261225_1103
open MiddleRankIndex (Verified)
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
set_option profiler true

/-- A literal-mask certificate independent of the older rank-four registry. -/
def delta : Verified 4 := ⟨Split.deltaMask, by
  intro k h
  rw [← Split.deltaLiteral] at h
  simp only [Nat.testBit_or, Nat.testBit_two_pow, Nat.zero_testBit, Bool.or_eq_true,
    decide_eq_true_eq, Bool.false_eq_true, or_false] at h
  rcases h with h | h | h | h | h
  · rw [← h]
    exact ChartWalshPrice.SignedPivot4_413.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot4_419.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot4_439.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot4_458.checked
  · rw [← h]
    exact ChartWalshPrice.SignedPivot4_465.checked⟩

theorem deltaBits : delta.bits = Split.deltaMask := rfl

end Levine.RecoveredPhysicalVerified.Rank4AfterD20261225_1103
