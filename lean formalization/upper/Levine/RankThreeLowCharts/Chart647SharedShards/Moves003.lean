import Levine.RankThreeLowCharts.Chart647SharedShards.Input
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart647SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89045 : moveTest 89045 = true := by kernel_check_true
private theorem target89045 : target (flat 89045) = 36325 := of_decide_eq_true (by kernel_check_true)

private theorem move89046 : moveTest 89046 = true := by kernel_check_true
private theorem target89046 : target (flat 89046) = 36347 := of_decide_eq_true (by kernel_check_true)

private theorem move89047 : moveTest 89047 = true := by kernel_check_true
private theorem target89047 : target (flat 89047) = 36365 := of_decide_eq_true (by kernel_check_true)

private theorem move89048 : moveTest 89048 = true := by kernel_check_true
private theorem target89048 : target (flat 89048) = 36331 := of_decide_eq_true (by kernel_check_true)

private theorem move89049 : moveTest 89049 = true := by kernel_check_true
private theorem target89049 : target (flat 89049) = 36312 := of_decide_eq_true (by kernel_check_true)

private theorem move89050 : moveTest 89050 = true := by kernel_check_true
private theorem target89050 : target (flat 89050) = 36355 := of_decide_eq_true (by kernel_check_true)

private theorem move89051 : moveTest 89051 = true := by kernel_check_true
private theorem target89051 : target (flat 89051) = 36340 := of_decide_eq_true (by kernel_check_true)

private theorem move89052 : moveTest 89052 = true := by kernel_check_true
private theorem target89052 : target (flat 89052) = 36316 := of_decide_eq_true (by kernel_check_true)

private theorem move89053 : moveTest 89053 = true := by kernel_check_true
private theorem target89053 : target (flat 89053) = 36368 := of_decide_eq_true (by kernel_check_true)

private theorem move89054 : moveTest 89054 = true := by kernel_check_true
private theorem target89054 : target (flat 89054) = 36328 := of_decide_eq_true (by kernel_check_true)

private theorem move89055 : moveTest 89055 = true := by kernel_check_true
private theorem target89055 : target (flat 89055) = 36352 := of_decide_eq_true (by kernel_check_true)

private theorem move89056 : moveTest 89056 = true := by kernel_check_true
private theorem target89056 : target (flat 89056) = 36334 := of_decide_eq_true (by kernel_check_true)

private theorem move89057 : moveTest 89057 = true := by kernel_check_true
private theorem target89057 : target (flat 89057) = 36358 := of_decide_eq_true (by kernel_check_true)

private theorem move89058 : moveTest 89058 = true := by kernel_check_true
private theorem target89058 : target (flat 89058) = 36343 := of_decide_eq_true (by kernel_check_true)

private theorem move89059 : moveTest 89059 = true := by kernel_check_true
private theorem target89059 : target (flat 89059) = 36319 := of_decide_eq_true (by kernel_check_true)

private theorem move89060 : moveTest 89060 = true := by kernel_check_true
private theorem target89060 : target (flat 89060) = 36309 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 89045 ≤ a) (hi : a < 89061) :
    CheckedAddress a := by
  have choice : a = 89045 ∨ a = 89046 ∨ a = 89047 ∨ a = 89048 ∨ a = 89049 ∨ a = 89050 ∨ a = 89051 ∨ a = 89052 ∨ a = 89053 ∨ a = 89054 ∨ a = 89055 ∨ a = 89056 ∨ a = 89057 ∨ a = 89058 ∨ a = 89059 ∨ a = 89060 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89045]
    exact ⟨move89045, price36325⟩
  · unfold CheckedAddress
    rw [target89046]
    exact ⟨move89046, price36347⟩
  · unfold CheckedAddress
    rw [target89047]
    exact ⟨move89047, price36365⟩
  · unfold CheckedAddress
    rw [target89048]
    exact ⟨move89048, price36331⟩
  · unfold CheckedAddress
    rw [target89049]
    exact ⟨move89049, price36312⟩
  · unfold CheckedAddress
    rw [target89050]
    exact ⟨move89050, price36355⟩
  · unfold CheckedAddress
    rw [target89051]
    exact ⟨move89051, price36340⟩
  · unfold CheckedAddress
    rw [target89052]
    exact ⟨move89052, price36316⟩
  · unfold CheckedAddress
    rw [target89053]
    exact ⟨move89053, price36368⟩
  · unfold CheckedAddress
    rw [target89054]
    exact ⟨move89054, price36328⟩
  · unfold CheckedAddress
    rw [target89055]
    exact ⟨move89055, price36352⟩
  · unfold CheckedAddress
    rw [target89056]
    exact ⟨move89056, price36334⟩
  · unfold CheckedAddress
    rw [target89057]
    exact ⟨move89057, price36358⟩
  · unfold CheckedAddress
    rw [target89058]
    exact ⟨move89058, price36343⟩
  · unfold CheckedAddress
    rw [target89059]
    exact ⟨move89059, price36319⟩
  · unfold CheckedAddress
    rw [target89060]
    exact ⟨move89060, price36309⟩

end Levine.RankThreeLowCharts.Chart647
