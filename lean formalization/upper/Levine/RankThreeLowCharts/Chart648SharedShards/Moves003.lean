import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89152 : moveTest 89152 = true := by kernel_check_true
private theorem target89152 : target (flat 89152) = 36411 := of_decide_eq_true (by kernel_check_true)

private theorem move89153 : moveTest 89153 = true := by kernel_check_true
private theorem target89153 : target (flat 89153) = 36406 := of_decide_eq_true (by kernel_check_true)

private theorem move89154 : moveTest 89154 = true := by kernel_check_true
private theorem target89154 : target (flat 89154) = 36417 := of_decide_eq_true (by kernel_check_true)

private theorem move89155 : moveTest 89155 = true := by kernel_check_true
private theorem target89155 : target (flat 89155) = 36394 := of_decide_eq_true (by kernel_check_true)

private theorem move89156 : moveTest 89156 = true := by kernel_check_true
private theorem target89156 : target (flat 89156) = 36384 := of_decide_eq_true (by kernel_check_true)

private theorem move89157 : moveTest 89157 = true := by kernel_check_true
private theorem target89157 : target (flat 89157) = 36388 := of_decide_eq_true (by kernel_check_true)

private theorem move89158 : moveTest 89158 = true := by kernel_check_true
private theorem target89158 : target (flat 89158) = 36400 := of_decide_eq_true (by kernel_check_true)

private theorem move89159 : moveTest 89159 = true := by kernel_check_true
private theorem target89159 : target (flat 89159) = 36406 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 89152 ≤ a) (hi : a < 89160) :
    CheckedAddress a := by
  have choice : a = 89152 ∨ a = 89153 ∨ a = 89154 ∨ a = 89155 ∨ a = 89156 ∨ a = 89157 ∨ a = 89158 ∨ a = 89159 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89152]
    exact ⟨move89152, price36411⟩
  · unfold CheckedAddress
    rw [target89153]
    exact ⟨move89153, price36406⟩
  · unfold CheckedAddress
    rw [target89154]
    exact ⟨move89154, price36417⟩
  · unfold CheckedAddress
    rw [target89155]
    exact ⟨move89155, price36394⟩
  · unfold CheckedAddress
    rw [target89156]
    exact ⟨move89156, price36384⟩
  · unfold CheckedAddress
    rw [target89157]
    exact ⟨move89157, price36388⟩
  · unfold CheckedAddress
    rw [target89158]
    exact ⟨move89158, price36400⟩
  · unfold CheckedAddress
    rw [target89159]
    exact ⟨move89159, price36406⟩

end Levine.RankThreeLowCharts.Chart648
