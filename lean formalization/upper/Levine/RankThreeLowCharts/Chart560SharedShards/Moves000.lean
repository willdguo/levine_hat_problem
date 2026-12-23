import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84059 : moveTest 84059 = true := by kernel_check_true
private theorem target84059 : target (flat 84059) = 33154 := of_decide_eq_true (by kernel_check_true)

private theorem move84060 : moveTest 84060 = true := by kernel_check_true
private theorem target84060 : target (flat 84060) = 33179 := of_decide_eq_true (by kernel_check_true)

private theorem move84061 : moveTest 84061 = true := by kernel_check_true
private theorem target84061 : target (flat 84061) = 33180 := of_decide_eq_true (by kernel_check_true)

private theorem move84062 : moveTest 84062 = true := by kernel_check_true
private theorem target84062 : target (flat 84062) = 33225 := of_decide_eq_true (by kernel_check_true)

private theorem move84063 : moveTest 84063 = true := by kernel_check_true
private theorem target84063 : target (flat 84063) = 33226 := of_decide_eq_true (by kernel_check_true)

private theorem move84064 : moveTest 84064 = true := by kernel_check_true
private theorem target84064 : target (flat 84064) = 33176 := of_decide_eq_true (by kernel_check_true)

private theorem move84065 : moveTest 84065 = true := by kernel_check_true
private theorem target84065 : target (flat 84065) = 33184 := of_decide_eq_true (by kernel_check_true)

private theorem move84066 : moveTest 84066 = true := by kernel_check_true
private theorem target84066 : target (flat 84066) = 33178 := of_decide_eq_true (by kernel_check_true)

private theorem move84067 : moveTest 84067 = true := by kernel_check_true
private theorem target84067 : target (flat 84067) = 33188 := of_decide_eq_true (by kernel_check_true)

private theorem move84068 : moveTest 84068 = true := by kernel_check_true
private theorem target84068 : target (flat 84068) = 33147 := of_decide_eq_true (by kernel_check_true)

private theorem move84069 : moveTest 84069 = true := by kernel_check_true
private theorem target84069 : target (flat 84069) = 33161 := of_decide_eq_true (by kernel_check_true)

private theorem move84070 : moveTest 84070 = true := by kernel_check_true
private theorem target84070 : target (flat 84070) = 33155 := of_decide_eq_true (by kernel_check_true)

private theorem move84071 : moveTest 84071 = true := by kernel_check_true
private theorem target84071 : target (flat 84071) = 33158 := of_decide_eq_true (by kernel_check_true)

private theorem move84072 : moveTest 84072 = true := by kernel_check_true
private theorem target84072 : target (flat 84072) = 33153 := of_decide_eq_true (by kernel_check_true)

private theorem move84073 : moveTest 84073 = true := by kernel_check_true
private theorem target84073 : target (flat 84073) = 33157 := of_decide_eq_true (by kernel_check_true)

private theorem move84074 : moveTest 84074 = true := by kernel_check_true
private theorem target84074 : target (flat 84074) = 33156 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 84059 ≤ a) (hi : a < 84075) :
    CheckedAddress a := by
  have choice : a = 84059 ∨ a = 84060 ∨ a = 84061 ∨ a = 84062 ∨ a = 84063 ∨ a = 84064 ∨ a = 84065 ∨ a = 84066 ∨ a = 84067 ∨ a = 84068 ∨ a = 84069 ∨ a = 84070 ∨ a = 84071 ∨ a = 84072 ∨ a = 84073 ∨ a = 84074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84059]
    exact ⟨move84059, price33154⟩
  · unfold CheckedAddress
    rw [target84060]
    exact ⟨move84060, price33179⟩
  · unfold CheckedAddress
    rw [target84061]
    exact ⟨move84061, price33180⟩
  · unfold CheckedAddress
    rw [target84062]
    exact ⟨move84062, price33225⟩
  · unfold CheckedAddress
    rw [target84063]
    exact ⟨move84063, price33226⟩
  · unfold CheckedAddress
    rw [target84064]
    exact ⟨move84064, price33176⟩
  · unfold CheckedAddress
    rw [target84065]
    exact ⟨move84065, price33184⟩
  · unfold CheckedAddress
    rw [target84066]
    exact ⟨move84066, price33178⟩
  · unfold CheckedAddress
    rw [target84067]
    exact ⟨move84067, price33188⟩
  · unfold CheckedAddress
    rw [target84068]
    exact ⟨move84068, price33147⟩
  · unfold CheckedAddress
    rw [target84069]
    exact ⟨move84069, price33161⟩
  · unfold CheckedAddress
    rw [target84070]
    exact ⟨move84070, price33155⟩
  · unfold CheckedAddress
    rw [target84071]
    exact ⟨move84071, price33158⟩
  · unfold CheckedAddress
    rw [target84072]
    exact ⟨move84072, price33153⟩
  · unfold CheckedAddress
    rw [target84073]
    exact ⟨move84073, price33157⟩
  · unfold CheckedAddress
    rw [target84074]
    exact ⟨move84074, price33156⟩

end Levine.RankThreeLowCharts.Chart560
