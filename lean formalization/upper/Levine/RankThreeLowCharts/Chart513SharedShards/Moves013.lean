import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80584 : moveTest 80584 = true := by kernel_check_true
private theorem target80584 : target (flat 80584) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80585 : moveTest 80585 = true := by kernel_check_true
private theorem target80585 : target (flat 80585) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80586 : moveTest 80586 = true := by kernel_check_true
private theorem target80586 : target (flat 80586) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80587 : moveTest 80587 = true := by kernel_check_true
private theorem target80587 : target (flat 80587) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80588 : moveTest 80588 = true := by kernel_check_true
private theorem target80588 : target (flat 80588) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80589 : moveTest 80589 = true := by kernel_check_true
private theorem target80589 : target (flat 80589) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80590 : moveTest 80590 = true := by kernel_check_true
private theorem target80590 : target (flat 80590) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80591 : moveTest 80591 = true := by kernel_check_true
private theorem target80591 : target (flat 80591) = 30827 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 80584 ≤ a) (hi : a < 80592) :
    CheckedAddress a := by
  have choice : a = 80584 ∨ a = 80585 ∨ a = 80586 ∨ a = 80587 ∨ a = 80588 ∨ a = 80589 ∨ a = 80590 ∨ a = 80591 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80584]
    exact ⟨move80584, price30828⟩
  · unfold CheckedAddress
    rw [target80585]
    exact ⟨move80585, price30829⟩
  · unfold CheckedAddress
    rw [target80586]
    exact ⟨move80586, price30821⟩
  · unfold CheckedAddress
    rw [target80587]
    exact ⟨move80587, price30832⟩
  · unfold CheckedAddress
    rw [target80588]
    exact ⟨move80588, price30822⟩
  · unfold CheckedAddress
    rw [target80589]
    exact ⟨move80589, price30829⟩
  · unfold CheckedAddress
    rw [target80590]
    exact ⟨move80590, price30826⟩
  · unfold CheckedAddress
    rw [target80591]
    exact ⟨move80591, price30827⟩

end Levine.RankThreeLowCharts.Chart513
