import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84075 : moveTest 84075 = true := by kernel_check_true
private theorem target84075 : target (flat 84075) = 33181 := of_decide_eq_true (by kernel_check_true)

private theorem move84076 : moveTest 84076 = true := by kernel_check_true
private theorem target84076 : target (flat 84076) = 33204 := of_decide_eq_true (by kernel_check_true)

private theorem move84077 : moveTest 84077 = true := by kernel_check_true
private theorem target84077 : target (flat 84077) = 33182 := of_decide_eq_true (by kernel_check_true)

private theorem move84078 : moveTest 84078 = true := by kernel_check_true
private theorem target84078 : target (flat 84078) = 33205 := of_decide_eq_true (by kernel_check_true)

private theorem move84079 : moveTest 84079 = true := by kernel_check_true
private theorem target84079 : target (flat 84079) = 33227 := of_decide_eq_true (by kernel_check_true)

private theorem move84080 : moveTest 84080 = true := by kernel_check_true
private theorem target84080 : target (flat 84080) = 33159 := of_decide_eq_true (by kernel_check_true)

private theorem move84081 : moveTest 84081 = true := by kernel_check_true
private theorem target84081 : target (flat 84081) = 33162 := of_decide_eq_true (by kernel_check_true)

private theorem move84082 : moveTest 84082 = true := by kernel_check_true
private theorem target84082 : target (flat 84082) = 33149 := of_decide_eq_true (by kernel_check_true)

private theorem move84083 : moveTest 84083 = true := by kernel_check_true
private theorem target84083 : target (flat 84083) = 33192 := of_decide_eq_true (by kernel_check_true)

private theorem move84084 : moveTest 84084 = true := by kernel_check_true
private theorem target84084 : target (flat 84084) = 33196 := of_decide_eq_true (by kernel_check_true)

private theorem move84085 : moveTest 84085 = true := by kernel_check_true
private theorem target84085 : target (flat 84085) = 33191 := of_decide_eq_true (by kernel_check_true)

private theorem move84086 : moveTest 84086 = true := by kernel_check_true
private theorem target84086 : target (flat 84086) = 33195 := of_decide_eq_true (by kernel_check_true)

private theorem move84087 : moveTest 84087 = true := by kernel_check_true
private theorem target84087 : target (flat 84087) = 33212 := of_decide_eq_true (by kernel_check_true)

private theorem move84088 : moveTest 84088 = true := by kernel_check_true
private theorem target84088 : target (flat 84088) = 33193 := of_decide_eq_true (by kernel_check_true)

private theorem move84089 : moveTest 84089 = true := by kernel_check_true
private theorem target84089 : target (flat 84089) = 33185 := of_decide_eq_true (by kernel_check_true)

private theorem move84090 : moveTest 84090 = true := by kernel_check_true
private theorem target84090 : target (flat 84090) = 33189 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 84075 ≤ a) (hi : a < 84091) :
    CheckedAddress a := by
  have choice : a = 84075 ∨ a = 84076 ∨ a = 84077 ∨ a = 84078 ∨ a = 84079 ∨ a = 84080 ∨ a = 84081 ∨ a = 84082 ∨ a = 84083 ∨ a = 84084 ∨ a = 84085 ∨ a = 84086 ∨ a = 84087 ∨ a = 84088 ∨ a = 84089 ∨ a = 84090 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84075]
    exact ⟨move84075, price33181⟩
  · unfold CheckedAddress
    rw [target84076]
    exact ⟨move84076, price33204⟩
  · unfold CheckedAddress
    rw [target84077]
    exact ⟨move84077, price33182⟩
  · unfold CheckedAddress
    rw [target84078]
    exact ⟨move84078, price33205⟩
  · unfold CheckedAddress
    rw [target84079]
    exact ⟨move84079, price33227⟩
  · unfold CheckedAddress
    rw [target84080]
    exact ⟨move84080, price33159⟩
  · unfold CheckedAddress
    rw [target84081]
    exact ⟨move84081, price33162⟩
  · unfold CheckedAddress
    rw [target84082]
    exact ⟨move84082, price33149⟩
  · unfold CheckedAddress
    rw [target84083]
    exact ⟨move84083, price33192⟩
  · unfold CheckedAddress
    rw [target84084]
    exact ⟨move84084, price33196⟩
  · unfold CheckedAddress
    rw [target84085]
    exact ⟨move84085, price33191⟩
  · unfold CheckedAddress
    rw [target84086]
    exact ⟨move84086, price33195⟩
  · unfold CheckedAddress
    rw [target84087]
    exact ⟨move84087, price33212⟩
  · unfold CheckedAddress
    rw [target84088]
    exact ⟨move84088, price33193⟩
  · unfold CheckedAddress
    rw [target84089]
    exact ⟨move84089, price33185⟩
  · unfold CheckedAddress
    rw [target84090]
    exact ⟨move84090, price33189⟩

end Levine.RankThreeLowCharts.Chart560
