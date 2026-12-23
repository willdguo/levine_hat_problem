import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34202 : moveTest 34202 = true := by kernel_check_true
private theorem target34202 : target (flat 34202) = 10874 := of_decide_eq_true (by kernel_check_true)

private theorem move34203 : moveTest 34203 = true := by kernel_check_true
private theorem target34203 : target (flat 34203) = 10925 := of_decide_eq_true (by kernel_check_true)

private theorem move34204 : moveTest 34204 = true := by kernel_check_true
private theorem target34204 : target (flat 34204) = 10903 := of_decide_eq_true (by kernel_check_true)

private theorem move34205 : moveTest 34205 = true := by kernel_check_true
private theorem target34205 : target (flat 34205) = 10903 := of_decide_eq_true (by kernel_check_true)

private theorem move34206 : moveTest 34206 = true := by kernel_check_true
private theorem target34206 : target (flat 34206) = 10845 := of_decide_eq_true (by kernel_check_true)

private theorem move34207 : moveTest 34207 = true := by kernel_check_true
private theorem target34207 : target (flat 34207) = 10849 := of_decide_eq_true (by kernel_check_true)

private theorem move34208 : moveTest 34208 = true := by kernel_check_true
private theorem target34208 : target (flat 34208) = 10849 := of_decide_eq_true (by kernel_check_true)

private theorem move34209 : moveTest 34209 = true := by kernel_check_true
private theorem target34209 : target (flat 34209) = 10870 := of_decide_eq_true (by kernel_check_true)

private theorem move34210 : moveTest 34210 = true := by kernel_check_true
private theorem target34210 : target (flat 34210) = 10857 := of_decide_eq_true (by kernel_check_true)

private theorem move34211 : moveTest 34211 = true := by kernel_check_true
private theorem target34211 : target (flat 34211) = 10876 := of_decide_eq_true (by kernel_check_true)

private theorem move34212 : moveTest 34212 = true := by kernel_check_true
private theorem target34212 : target (flat 34212) = 10857 := of_decide_eq_true (by kernel_check_true)

private theorem move34213 : moveTest 34213 = true := by kernel_check_true
private theorem target34213 : target (flat 34213) = 10876 := of_decide_eq_true (by kernel_check_true)

private theorem move34214 : moveTest 34214 = true := by kernel_check_true
private theorem target34214 : target (flat 34214) = 10875 := of_decide_eq_true (by kernel_check_true)

private theorem move34215 : moveTest 34215 = true := by kernel_check_true
private theorem target34215 : target (flat 34215) = 10875 := of_decide_eq_true (by kernel_check_true)

private theorem move34216 : moveTest 34216 = true := by kernel_check_true
private theorem target34216 : target (flat 34216) = 10926 := of_decide_eq_true (by kernel_check_true)

private theorem move34217 : moveTest 34217 = true := by kernel_check_true
private theorem target34217 : target (flat 34217) = 10926 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 34202 ≤ a) (hi : a < 34218) :
    CheckedAddress a := by
  have choice : a = 34202 ∨ a = 34203 ∨ a = 34204 ∨ a = 34205 ∨ a = 34206 ∨ a = 34207 ∨ a = 34208 ∨ a = 34209 ∨ a = 34210 ∨ a = 34211 ∨ a = 34212 ∨ a = 34213 ∨ a = 34214 ∨ a = 34215 ∨ a = 34216 ∨ a = 34217 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34202]
    exact ⟨move34202, price10874⟩
  · unfold CheckedAddress
    rw [target34203]
    exact ⟨move34203, price10925⟩
  · unfold CheckedAddress
    rw [target34204]
    exact ⟨move34204, price10903⟩
  · unfold CheckedAddress
    rw [target34205]
    exact ⟨move34205, price10903⟩
  · unfold CheckedAddress
    rw [target34206]
    exact ⟨move34206, price10845⟩
  · unfold CheckedAddress
    rw [target34207]
    exact ⟨move34207, price10849⟩
  · unfold CheckedAddress
    rw [target34208]
    exact ⟨move34208, price10849⟩
  · unfold CheckedAddress
    rw [target34209]
    exact ⟨move34209, price10870⟩
  · unfold CheckedAddress
    rw [target34210]
    exact ⟨move34210, price10857⟩
  · unfold CheckedAddress
    rw [target34211]
    exact ⟨move34211, price10876⟩
  · unfold CheckedAddress
    rw [target34212]
    exact ⟨move34212, price10857⟩
  · unfold CheckedAddress
    rw [target34213]
    exact ⟨move34213, price10876⟩
  · unfold CheckedAddress
    rw [target34214]
    exact ⟨move34214, price10875⟩
  · unfold CheckedAddress
    rw [target34215]
    exact ⟨move34215, price10875⟩
  · unfold CheckedAddress
    rw [target34216]
    exact ⟨move34216, price10926⟩
  · unfold CheckedAddress
    rw [target34217]
    exact ⟨move34217, price10926⟩

end Levine.RankThreeLowCharts.Chart103
