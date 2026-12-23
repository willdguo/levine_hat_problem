import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115043 : moveTest 115043 = true := by kernel_check_true
private theorem target115043 : target (flat 115043) = 50194 := of_decide_eq_true (by kernel_check_true)

private theorem move115044 : moveTest 115044 = true := by kernel_check_true
private theorem target115044 : target (flat 115044) = 50178 := of_decide_eq_true (by kernel_check_true)

private theorem move115045 : moveTest 115045 = true := by kernel_check_true
private theorem target115045 : target (flat 115045) = 50158 := of_decide_eq_true (by kernel_check_true)

private theorem move115046 : moveTest 115046 = true := by kernel_check_true
private theorem target115046 : target (flat 115046) = 50162 := of_decide_eq_true (by kernel_check_true)

private theorem move115047 : moveTest 115047 = true := by kernel_check_true
private theorem target115047 : target (flat 115047) = 50148 := of_decide_eq_true (by kernel_check_true)

private theorem move115048 : moveTest 115048 = true := by kernel_check_true
private theorem target115048 : target (flat 115048) = 50153 := of_decide_eq_true (by kernel_check_true)

private theorem move115049 : moveTest 115049 = true := by kernel_check_true
private theorem target115049 : target (flat 115049) = 50181 := of_decide_eq_true (by kernel_check_true)

private theorem move115050 : moveTest 115050 = true := by kernel_check_true
private theorem target115050 : target (flat 115050) = 50183 := of_decide_eq_true (by kernel_check_true)

private theorem move115051 : moveTest 115051 = true := by kernel_check_true
private theorem target115051 : target (flat 115051) = 50136 := of_decide_eq_true (by kernel_check_true)

private theorem move115052 : moveTest 115052 = true := by kernel_check_true
private theorem target115052 : target (flat 115052) = 50146 := of_decide_eq_true (by kernel_check_true)

private theorem move115053 : moveTest 115053 = true := by kernel_check_true
private theorem target115053 : target (flat 115053) = 50176 := of_decide_eq_true (by kernel_check_true)

private theorem move115054 : moveTest 115054 = true := by kernel_check_true
private theorem target115054 : target (flat 115054) = 50137 := of_decide_eq_true (by kernel_check_true)

private theorem move115055 : moveTest 115055 = true := by kernel_check_true
private theorem target115055 : target (flat 115055) = 50145 := of_decide_eq_true (by kernel_check_true)

private theorem move115056 : moveTest 115056 = true := by kernel_check_true
private theorem target115056 : target (flat 115056) = 50177 := of_decide_eq_true (by kernel_check_true)

private theorem move115057 : moveTest 115057 = true := by kernel_check_true
private theorem target115057 : target (flat 115057) = 50135 := of_decide_eq_true (by kernel_check_true)

private theorem move115058 : moveTest 115058 = true := by kernel_check_true
private theorem target115058 : target (flat 115058) = 50144 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 115043 ≤ a) (hi : a < 115059) :
    CheckedAddress a := by
  have choice : a = 115043 ∨ a = 115044 ∨ a = 115045 ∨ a = 115046 ∨ a = 115047 ∨ a = 115048 ∨ a = 115049 ∨ a = 115050 ∨ a = 115051 ∨ a = 115052 ∨ a = 115053 ∨ a = 115054 ∨ a = 115055 ∨ a = 115056 ∨ a = 115057 ∨ a = 115058 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115043]
    exact ⟨move115043, price50194⟩
  · unfold CheckedAddress
    rw [target115044]
    exact ⟨move115044, price50178⟩
  · unfold CheckedAddress
    rw [target115045]
    exact ⟨move115045, price50158⟩
  · unfold CheckedAddress
    rw [target115046]
    exact ⟨move115046, price50162⟩
  · unfold CheckedAddress
    rw [target115047]
    exact ⟨move115047, price50148⟩
  · unfold CheckedAddress
    rw [target115048]
    exact ⟨move115048, price50153⟩
  · unfold CheckedAddress
    rw [target115049]
    exact ⟨move115049, price50181⟩
  · unfold CheckedAddress
    rw [target115050]
    exact ⟨move115050, price50183⟩
  · unfold CheckedAddress
    rw [target115051]
    exact ⟨move115051, price50136⟩
  · unfold CheckedAddress
    rw [target115052]
    exact ⟨move115052, price50146⟩
  · unfold CheckedAddress
    rw [target115053]
    exact ⟨move115053, price50176⟩
  · unfold CheckedAddress
    rw [target115054]
    exact ⟨move115054, price50137⟩
  · unfold CheckedAddress
    rw [target115055]
    exact ⟨move115055, price50145⟩
  · unfold CheckedAddress
    rw [target115056]
    exact ⟨move115056, price50177⟩
  · unfold CheckedAddress
    rw [target115057]
    exact ⟨move115057, price50135⟩
  · unfold CheckedAddress
    rw [target115058]
    exact ⟨move115058, price50144⟩

end Levine.RankThreeLowCharts.Chart1472
