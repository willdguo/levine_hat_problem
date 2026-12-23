import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68974 : moveTest 68974 = true := by kernel_check_true
private theorem target68974 : target (flat 68974) = 24337 := of_decide_eq_true (by kernel_check_true)

private theorem move68975 : moveTest 68975 = true := by kernel_check_true
private theorem target68975 : target (flat 68975) = 24332 := of_decide_eq_true (by kernel_check_true)

private theorem move68976 : moveTest 68976 = true := by kernel_check_true
private theorem target68976 : target (flat 68976) = 24316 := of_decide_eq_true (by kernel_check_true)

private theorem move68977 : moveTest 68977 = true := by kernel_check_true
private theorem target68977 : target (flat 68977) = 24315 := of_decide_eq_true (by kernel_check_true)

private theorem move68978 : moveTest 68978 = true := by kernel_check_true
private theorem target68978 : target (flat 68978) = 24328 := of_decide_eq_true (by kernel_check_true)

private theorem move68979 : moveTest 68979 = true := by kernel_check_true
private theorem target68979 : target (flat 68979) = 24304 := of_decide_eq_true (by kernel_check_true)

private theorem move68980 : moveTest 68980 = true := by kernel_check_true
private theorem target68980 : target (flat 68980) = 24310 := of_decide_eq_true (by kernel_check_true)

private theorem move68981 : moveTest 68981 = true := by kernel_check_true
private theorem target68981 : target (flat 68981) = 24310 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 68974 ≤ a) (hi : a < 68982) :
    CheckedAddress a := by
  have choice : a = 68974 ∨ a = 68975 ∨ a = 68976 ∨ a = 68977 ∨ a = 68978 ∨ a = 68979 ∨ a = 68980 ∨ a = 68981 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68974]
    exact ⟨move68974, price24337⟩
  · unfold CheckedAddress
    rw [target68975]
    exact ⟨move68975, price24332⟩
  · unfold CheckedAddress
    rw [target68976]
    exact ⟨move68976, price24316⟩
  · unfold CheckedAddress
    rw [target68977]
    exact ⟨move68977, price24315⟩
  · unfold CheckedAddress
    rw [target68978]
    exact ⟨move68978, price24328⟩
  · unfold CheckedAddress
    rw [target68979]
    exact ⟨move68979, price24304⟩
  · unfold CheckedAddress
    rw [target68980]
    exact ⟨move68980, price24310⟩
  · unfold CheckedAddress
    rw [target68981]
    exact ⟨move68981, price24310⟩

end Levine.RankThreeLowCharts.Chart433
