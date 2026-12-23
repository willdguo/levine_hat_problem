import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89077 : moveTest 89077 = true := by kernel_check_true
private theorem target89077 : target (flat 89077) = 36307 := of_decide_eq_true (by kernel_check_true)

private theorem move89078 : moveTest 89078 = true := by kernel_check_true
private theorem target89078 : target (flat 89078) = 36362 := of_decide_eq_true (by kernel_check_true)

private theorem move89079 : moveTest 89079 = true := by kernel_check_true
private theorem target89079 : target (flat 89079) = 36328 := of_decide_eq_true (by kernel_check_true)

private theorem move89080 : moveTest 89080 = true := by kernel_check_true
private theorem target89080 : target (flat 89080) = 36352 := of_decide_eq_true (by kernel_check_true)

private theorem move89081 : moveTest 89081 = true := by kernel_check_true
private theorem target89081 : target (flat 89081) = 36343 := of_decide_eq_true (by kernel_check_true)

private theorem move89082 : moveTest 89082 = true := by kernel_check_true
private theorem target89082 : target (flat 89082) = 36306 := of_decide_eq_true (by kernel_check_true)

private theorem move89083 : moveTest 89083 = true := by kernel_check_true
private theorem target89083 : target (flat 89083) = 36331 := of_decide_eq_true (by kernel_check_true)

private theorem move89084 : moveTest 89084 = true := by kernel_check_true
private theorem target89084 : target (flat 89084) = 36334 := of_decide_eq_true (by kernel_check_true)

private theorem move89085 : moveTest 89085 = true := by kernel_check_true
private theorem target89085 : target (flat 89085) = 36319 := of_decide_eq_true (by kernel_check_true)

private theorem move89086 : moveTest 89086 = true := by kernel_check_true
private theorem target89086 : target (flat 89086) = 36305 := of_decide_eq_true (by kernel_check_true)

private theorem move89087 : moveTest 89087 = true := by kernel_check_true
private theorem target89087 : target (flat 89087) = 36322 := of_decide_eq_true (by kernel_check_true)

private theorem move89088 : moveTest 89088 = true := by kernel_check_true
private theorem target89088 : target (flat 89088) = 36321 := of_decide_eq_true (by kernel_check_true)

private theorem move89089 : moveTest 89089 = true := by kernel_check_true
private theorem target89089 : target (flat 89089) = 36310 := of_decide_eq_true (by kernel_check_true)

private theorem move89090 : moveTest 89090 = true := by kernel_check_true
private theorem target89090 : target (flat 89090) = 36313 := of_decide_eq_true (by kernel_check_true)

private theorem move89091 : moveTest 89091 = true := by kernel_check_true
private theorem target89091 : target (flat 89091) = 36371 := of_decide_eq_true (by kernel_check_true)

private theorem move89092 : moveTest 89092 = true := by kernel_check_true
private theorem target89092 : target (flat 89092) = 36372 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 89077 ≤ a) (hi : a < 89093) :
    CheckedAddress a := by
  have choice : a = 89077 ∨ a = 89078 ∨ a = 89079 ∨ a = 89080 ∨ a = 89081 ∨ a = 89082 ∨ a = 89083 ∨ a = 89084 ∨ a = 89085 ∨ a = 89086 ∨ a = 89087 ∨ a = 89088 ∨ a = 89089 ∨ a = 89090 ∨ a = 89091 ∨ a = 89092 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89077]
    exact ⟨move89077, price36307⟩
  · unfold CheckedAddress
    rw [target89078]
    exact ⟨move89078, price36362⟩
  · unfold CheckedAddress
    rw [target89079]
    exact ⟨move89079, price36328⟩
  · unfold CheckedAddress
    rw [target89080]
    exact ⟨move89080, price36352⟩
  · unfold CheckedAddress
    rw [target89081]
    exact ⟨move89081, price36343⟩
  · unfold CheckedAddress
    rw [target89082]
    exact ⟨move89082, price36306⟩
  · unfold CheckedAddress
    rw [target89083]
    exact ⟨move89083, price36331⟩
  · unfold CheckedAddress
    rw [target89084]
    exact ⟨move89084, price36334⟩
  · unfold CheckedAddress
    rw [target89085]
    exact ⟨move89085, price36319⟩
  · unfold CheckedAddress
    rw [target89086]
    exact ⟨move89086, price36305⟩
  · unfold CheckedAddress
    rw [target89087]
    exact ⟨move89087, price36322⟩
  · unfold CheckedAddress
    rw [target89088]
    exact ⟨move89088, price36321⟩
  · unfold CheckedAddress
    rw [target89089]
    exact ⟨move89089, price36310⟩
  · unfold CheckedAddress
    rw [target89090]
    exact ⟨move89090, price36313⟩
  · unfold CheckedAddress
    rw [target89091]
    exact ⟨move89091, price36371⟩
  · unfold CheckedAddress
    rw [target89092]
    exact ⟨move89092, price36372⟩

end Levine.RankThreeLowCharts.Chart647
