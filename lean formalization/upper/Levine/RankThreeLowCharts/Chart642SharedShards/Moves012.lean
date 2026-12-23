import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88945 : moveTest 88945 = true := by kernel_check_true
private theorem target88945 : target (flat 88945) = 36231 := of_decide_eq_true (by kernel_check_true)

private theorem move88946 : moveTest 88946 = true := by kernel_check_true
private theorem target88946 : target (flat 88946) = 36247 := of_decide_eq_true (by kernel_check_true)

private theorem move88947 : moveTest 88947 = true := by kernel_check_true
private theorem target88947 : target (flat 88947) = 36242 := of_decide_eq_true (by kernel_check_true)

private theorem move88948 : moveTest 88948 = true := by kernel_check_true
private theorem target88948 : target (flat 88948) = 36245 := of_decide_eq_true (by kernel_check_true)

private theorem move88949 : moveTest 88949 = true := by kernel_check_true
private theorem target88949 : target (flat 88949) = 36271 := of_decide_eq_true (by kernel_check_true)

private theorem move88950 : moveTest 88950 = true := by kernel_check_true
private theorem target88950 : target (flat 88950) = 36272 := of_decide_eq_true (by kernel_check_true)

private theorem move88951 : moveTest 88951 = true := by kernel_check_true
private theorem target88951 : target (flat 88951) = 36268 := of_decide_eq_true (by kernel_check_true)

private theorem move88952 : moveTest 88952 = true := by kernel_check_true
private theorem target88952 : target (flat 88952) = 36247 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 88945 ≤ a) (hi : a < 88953) :
    CheckedAddress a := by
  have choice : a = 88945 ∨ a = 88946 ∨ a = 88947 ∨ a = 88948 ∨ a = 88949 ∨ a = 88950 ∨ a = 88951 ∨ a = 88952 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88945]
    exact ⟨move88945, price36231⟩
  · unfold CheckedAddress
    rw [target88946]
    exact ⟨move88946, price36247⟩
  · unfold CheckedAddress
    rw [target88947]
    exact ⟨move88947, price36242⟩
  · unfold CheckedAddress
    rw [target88948]
    exact ⟨move88948, price36245⟩
  · unfold CheckedAddress
    rw [target88949]
    exact ⟨move88949, price36271⟩
  · unfold CheckedAddress
    rw [target88950]
    exact ⟨move88950, price36272⟩
  · unfold CheckedAddress
    rw [target88951]
    exact ⟨move88951, price36268⟩
  · unfold CheckedAddress
    rw [target88952]
    exact ⟨move88952, price36247⟩

end Levine.RankThreeLowCharts.Chart642
