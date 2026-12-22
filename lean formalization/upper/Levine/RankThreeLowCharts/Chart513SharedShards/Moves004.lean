import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80512 : moveTest 80512 = true := by kernel_check_true
private theorem target80512 : target (flat 80512) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80513 : moveTest 80513 = true := by kernel_check_true
private theorem target80513 : target (flat 80513) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80514 : moveTest 80514 = true := by kernel_check_true
private theorem target80514 : target (flat 80514) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80515 : moveTest 80515 = true := by kernel_check_true
private theorem target80515 : target (flat 80515) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80516 : moveTest 80516 = true := by kernel_check_true
private theorem target80516 : target (flat 80516) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80517 : moveTest 80517 = true := by kernel_check_true
private theorem target80517 : target (flat 80517) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80518 : moveTest 80518 = true := by kernel_check_true
private theorem target80518 : target (flat 80518) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80519 : moveTest 80519 = true := by kernel_check_true
private theorem target80519 : target (flat 80519) = 30828 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 80512 ≤ a) (hi : a < 80520) :
    CheckedAddress a := by
  have choice : a = 80512 ∨ a = 80513 ∨ a = 80514 ∨ a = 80515 ∨ a = 80516 ∨ a = 80517 ∨ a = 80518 ∨ a = 80519 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80512]
    exact ⟨move80512, price30821⟩
  · unfold CheckedAddress
    rw [target80513]
    exact ⟨move80513, price30832⟩
  · unfold CheckedAddress
    rw [target80514]
    exact ⟨move80514, price30831⟩
  · unfold CheckedAddress
    rw [target80515]
    exact ⟨move80515, price30826⟩
  · unfold CheckedAddress
    rw [target80516]
    exact ⟨move80516, price30819⟩
  · unfold CheckedAddress
    rw [target80517]
    exact ⟨move80517, price30825⟩
  · unfold CheckedAddress
    rw [target80518]
    exact ⟨move80518, price30822⟩
  · unfold CheckedAddress
    rw [target80519]
    exact ⟨move80519, price30828⟩

end Levine.RankThreeLowCharts.Chart513
