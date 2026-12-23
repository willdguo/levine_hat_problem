import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67438 : moveTest 67438 = true := by kernel_check_true
private theorem target67438 : target (flat 67438) = 23880 := of_decide_eq_true (by kernel_check_true)

private theorem move67439 : moveTest 67439 = true := by kernel_check_true
private theorem target67439 : target (flat 67439) = 23859 := of_decide_eq_true (by kernel_check_true)

private theorem move67440 : moveTest 67440 = true := by kernel_check_true
private theorem target67440 : target (flat 67440) = 23864 := of_decide_eq_true (by kernel_check_true)

private theorem move67441 : moveTest 67441 = true := by kernel_check_true
private theorem target67441 : target (flat 67441) = 23876 := of_decide_eq_true (by kernel_check_true)

private theorem move67442 : moveTest 67442 = true := by kernel_check_true
private theorem target67442 : target (flat 67442) = 23876 := of_decide_eq_true (by kernel_check_true)

private theorem move67443 : moveTest 67443 = true := by kernel_check_true
private theorem target67443 : target (flat 67443) = 23834 := of_decide_eq_true (by kernel_check_true)

private theorem move67444 : moveTest 67444 = true := by kernel_check_true
private theorem target67444 : target (flat 67444) = 23893 := of_decide_eq_true (by kernel_check_true)

private theorem move67445 : moveTest 67445 = true := by kernel_check_true
private theorem target67445 : target (flat 67445) = 23893 := of_decide_eq_true (by kernel_check_true)

private theorem move67446 : moveTest 67446 = true := by kernel_check_true
private theorem target67446 : target (flat 67446) = 23896 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 67438 ≤ a) (hi : a < 67447) :
    CheckedAddress a := by
  have choice : a = 67438 ∨ a = 67439 ∨ a = 67440 ∨ a = 67441 ∨ a = 67442 ∨ a = 67443 ∨ a = 67444 ∨ a = 67445 ∨ a = 67446 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67438]
    exact ⟨move67438, price23880⟩
  · unfold CheckedAddress
    rw [target67439]
    exact ⟨move67439, price23859⟩
  · unfold CheckedAddress
    rw [target67440]
    exact ⟨move67440, price23864⟩
  · unfold CheckedAddress
    rw [target67441]
    exact ⟨move67441, price23876⟩
  · unfold CheckedAddress
    rw [target67442]
    exact ⟨move67442, price23876⟩
  · unfold CheckedAddress
    rw [target67443]
    exact ⟨move67443, price23834⟩
  · unfold CheckedAddress
    rw [target67444]
    exact ⟨move67444, price23893⟩
  · unfold CheckedAddress
    rw [target67445]
    exact ⟨move67445, price23893⟩
  · unfold CheckedAddress
    rw [target67446]
    exact ⟨move67446, price23896⟩

end Levine.RankThreeLowCharts.Chart406
