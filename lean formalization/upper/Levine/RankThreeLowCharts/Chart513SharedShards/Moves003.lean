import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80504 : moveTest 80504 = true := by kernel_check_true
private theorem target80504 : target (flat 80504) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80505 : moveTest 80505 = true := by kernel_check_true
private theorem target80505 : target (flat 80505) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80506 : moveTest 80506 = true := by kernel_check_true
private theorem target80506 : target (flat 80506) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80507 : moveTest 80507 = true := by kernel_check_true
private theorem target80507 : target (flat 80507) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80508 : moveTest 80508 = true := by kernel_check_true
private theorem target80508 : target (flat 80508) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80509 : moveTest 80509 = true := by kernel_check_true
private theorem target80509 : target (flat 80509) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80510 : moveTest 80510 = true := by kernel_check_true
private theorem target80510 : target (flat 80510) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80511 : moveTest 80511 = true := by kernel_check_true
private theorem target80511 : target (flat 80511) = 30823 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 80504 ≤ a) (hi : a < 80512) :
    CheckedAddress a := by
  have choice : a = 80504 ∨ a = 80505 ∨ a = 80506 ∨ a = 80507 ∨ a = 80508 ∨ a = 80509 ∨ a = 80510 ∨ a = 80511 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80504]
    exact ⟨move80504, price30832⟩
  · unfold CheckedAddress
    rw [target80505]
    exact ⟨move80505, price30833⟩
  · unfold CheckedAddress
    rw [target80506]
    exact ⟨move80506, price30826⟩
  · unfold CheckedAddress
    rw [target80507]
    exact ⟨move80507, price30823⟩
  · unfold CheckedAddress
    rw [target80508]
    exact ⟨move80508, price30819⟩
  · unfold CheckedAddress
    rw [target80509]
    exact ⟨move80509, price30833⟩
  · unfold CheckedAddress
    rw [target80510]
    exact ⟨move80510, price30825⟩
  · unfold CheckedAddress
    rw [target80511]
    exact ⟨move80511, price30823⟩

end Levine.RankThreeLowCharts.Chart513
