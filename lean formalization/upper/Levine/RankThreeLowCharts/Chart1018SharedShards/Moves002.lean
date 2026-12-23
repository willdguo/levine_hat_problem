import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104128 : moveTest 104128 = true := by kernel_check_true
private theorem target104128 : target (flat 104128) = 45027 := of_decide_eq_true (by kernel_check_true)

private theorem move104129 : moveTest 104129 = true := by kernel_check_true
private theorem target104129 : target (flat 104129) = 45027 := of_decide_eq_true (by kernel_check_true)

private theorem move104130 : moveTest 104130 = true := by kernel_check_true
private theorem target104130 : target (flat 104130) = 45028 := of_decide_eq_true (by kernel_check_true)

private theorem move104131 : moveTest 104131 = true := by kernel_check_true
private theorem target104131 : target (flat 104131) = 45028 := of_decide_eq_true (by kernel_check_true)

private theorem move104132 : moveTest 104132 = true := by kernel_check_true
private theorem target104132 : target (flat 104132) = 45029 := of_decide_eq_true (by kernel_check_true)

private theorem move104133 : moveTest 104133 = true := by kernel_check_true
private theorem target104133 : target (flat 104133) = 45029 := of_decide_eq_true (by kernel_check_true)

private theorem move104134 : moveTest 104134 = true := by kernel_check_true
private theorem target104134 : target (flat 104134) = 44983 := of_decide_eq_true (by kernel_check_true)

private theorem move104135 : moveTest 104135 = true := by kernel_check_true
private theorem target104135 : target (flat 104135) = 44961 := of_decide_eq_true (by kernel_check_true)

private theorem move104136 : moveTest 104136 = true := by kernel_check_true
private theorem target104136 : target (flat 104136) = 44993 := of_decide_eq_true (by kernel_check_true)

private theorem move104137 : moveTest 104137 = true := by kernel_check_true
private theorem target104137 : target (flat 104137) = 44984 := of_decide_eq_true (by kernel_check_true)

private theorem move104138 : moveTest 104138 = true := by kernel_check_true
private theorem target104138 : target (flat 104138) = 44988 := of_decide_eq_true (by kernel_check_true)

private theorem move104139 : moveTest 104139 = true := by kernel_check_true
private theorem target104139 : target (flat 104139) = 44995 := of_decide_eq_true (by kernel_check_true)

private theorem move104140 : moveTest 104140 = true := by kernel_check_true
private theorem target104140 : target (flat 104140) = 44998 := of_decide_eq_true (by kernel_check_true)

private theorem move104141 : moveTest 104141 = true := by kernel_check_true
private theorem target104141 : target (flat 104141) = 44999 := of_decide_eq_true (by kernel_check_true)

private theorem move104142 : moveTest 104142 = true := by kernel_check_true
private theorem target104142 : target (flat 104142) = 45011 := of_decide_eq_true (by kernel_check_true)

private theorem move104143 : moveTest 104143 = true := by kernel_check_true
private theorem target104143 : target (flat 104143) = 44979 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 104128 ≤ a) (hi : a < 104144) :
    CheckedAddress a := by
  have choice : a = 104128 ∨ a = 104129 ∨ a = 104130 ∨ a = 104131 ∨ a = 104132 ∨ a = 104133 ∨ a = 104134 ∨ a = 104135 ∨ a = 104136 ∨ a = 104137 ∨ a = 104138 ∨ a = 104139 ∨ a = 104140 ∨ a = 104141 ∨ a = 104142 ∨ a = 104143 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104128]
    exact ⟨move104128, price45027⟩
  · unfold CheckedAddress
    rw [target104129]
    exact ⟨move104129, price45027⟩
  · unfold CheckedAddress
    rw [target104130]
    exact ⟨move104130, price45028⟩
  · unfold CheckedAddress
    rw [target104131]
    exact ⟨move104131, price45028⟩
  · unfold CheckedAddress
    rw [target104132]
    exact ⟨move104132, price45029⟩
  · unfold CheckedAddress
    rw [target104133]
    exact ⟨move104133, price45029⟩
  · unfold CheckedAddress
    rw [target104134]
    exact ⟨move104134, price44983⟩
  · unfold CheckedAddress
    rw [target104135]
    exact ⟨move104135, price44961⟩
  · unfold CheckedAddress
    rw [target104136]
    exact ⟨move104136, price44993⟩
  · unfold CheckedAddress
    rw [target104137]
    exact ⟨move104137, price44984⟩
  · unfold CheckedAddress
    rw [target104138]
    exact ⟨move104138, price44988⟩
  · unfold CheckedAddress
    rw [target104139]
    exact ⟨move104139, price44995⟩
  · unfold CheckedAddress
    rw [target104140]
    exact ⟨move104140, price44998⟩
  · unfold CheckedAddress
    rw [target104141]
    exact ⟨move104141, price44999⟩
  · unfold CheckedAddress
    rw [target104142]
    exact ⟨move104142, price45011⟩
  · unfold CheckedAddress
    rw [target104143]
    exact ⟨move104143, price44979⟩

end Levine.RankThreeLowCharts.Chart1018
