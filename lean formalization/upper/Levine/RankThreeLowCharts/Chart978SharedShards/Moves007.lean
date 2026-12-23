import Levine.RankThreeLowCharts.Chart978SharedShards.Input
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart978SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart978
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move102550 : moveTest 102550 = true := by kernel_check_true
private theorem target102550 : target (flat 102550) = 44278 := of_decide_eq_true (by kernel_check_true)

private theorem move102551 : moveTest 102551 = true := by kernel_check_true
private theorem target102551 : target (flat 102551) = 44275 := of_decide_eq_true (by kernel_check_true)

private theorem move102552 : moveTest 102552 = true := by kernel_check_true
private theorem target102552 : target (flat 102552) = 44309 := of_decide_eq_true (by kernel_check_true)

private theorem move102553 : moveTest 102553 = true := by kernel_check_true
private theorem target102553 : target (flat 102553) = 44269 := of_decide_eq_true (by kernel_check_true)

private theorem move102554 : moveTest 102554 = true := by kernel_check_true
private theorem target102554 : target (flat 102554) = 44301 := of_decide_eq_true (by kernel_check_true)

private theorem move102555 : moveTest 102555 = true := by kernel_check_true
private theorem target102555 : target (flat 102555) = 44261 := of_decide_eq_true (by kernel_check_true)

private theorem move102556 : moveTest 102556 = true := by kernel_check_true
private theorem target102556 : target (flat 102556) = 44273 := of_decide_eq_true (by kernel_check_true)

private theorem move102557 : moveTest 102557 = true := by kernel_check_true
private theorem target102557 : target (flat 102557) = 44264 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 102550 ≤ a) (hi : a < 102558) :
    CheckedAddress a := by
  have choice : a = 102550 ∨ a = 102551 ∨ a = 102552 ∨ a = 102553 ∨ a = 102554 ∨ a = 102555 ∨ a = 102556 ∨ a = 102557 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target102550]
    exact ⟨move102550, price44278⟩
  · unfold CheckedAddress
    rw [target102551]
    exact ⟨move102551, price44275⟩
  · unfold CheckedAddress
    rw [target102552]
    exact ⟨move102552, price44309⟩
  · unfold CheckedAddress
    rw [target102553]
    exact ⟨move102553, price44269⟩
  · unfold CheckedAddress
    rw [target102554]
    exact ⟨move102554, price44301⟩
  · unfold CheckedAddress
    rw [target102555]
    exact ⟨move102555, price44261⟩
  · unfold CheckedAddress
    rw [target102556]
    exact ⟨move102556, price44273⟩
  · unfold CheckedAddress
    rw [target102557]
    exact ⟨move102557, price44264⟩

end Levine.RankThreeLowCharts.Chart978
