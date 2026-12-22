import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80568 : moveTest 80568 = true := by kernel_check_true
private theorem target80568 : target (flat 80568) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80569 : moveTest 80569 = true := by kernel_check_true
private theorem target80569 : target (flat 80569) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80570 : moveTest 80570 = true := by kernel_check_true
private theorem target80570 : target (flat 80570) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80571 : moveTest 80571 = true := by kernel_check_true
private theorem target80571 : target (flat 80571) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80572 : moveTest 80572 = true := by kernel_check_true
private theorem target80572 : target (flat 80572) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80573 : moveTest 80573 = true := by kernel_check_true
private theorem target80573 : target (flat 80573) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80574 : moveTest 80574 = true := by kernel_check_true
private theorem target80574 : target (flat 80574) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80575 : moveTest 80575 = true := by kernel_check_true
private theorem target80575 : target (flat 80575) = 30823 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 80568 ≤ a) (hi : a < 80576) :
    CheckedAddress a := by
  have choice : a = 80568 ∨ a = 80569 ∨ a = 80570 ∨ a = 80571 ∨ a = 80572 ∨ a = 80573 ∨ a = 80574 ∨ a = 80575 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80568]
    exact ⟨move80568, price30833⟩
  · unfold CheckedAddress
    rw [target80569]
    exact ⟨move80569, price30831⟩
  · unfold CheckedAddress
    rw [target80570]
    exact ⟨move80570, price30825⟩
  · unfold CheckedAddress
    rw [target80571]
    exact ⟨move80571, price30819⟩
  · unfold CheckedAddress
    rw [target80572]
    exact ⟨move80572, price30833⟩
  · unfold CheckedAddress
    rw [target80573]
    exact ⟨move80573, price30822⟩
  · unfold CheckedAddress
    rw [target80574]
    exact ⟨move80574, price30827⟩
  · unfold CheckedAddress
    rw [target80575]
    exact ⟨move80575, price30823⟩

end Levine.RankThreeLowCharts.Chart513
