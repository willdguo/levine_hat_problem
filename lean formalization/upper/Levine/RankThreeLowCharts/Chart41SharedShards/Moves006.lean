import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18915 : moveTest 18915 = true := by kernel_check_true
private theorem target18915 : target (flat 18915) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18916 : moveTest 18916 = true := by kernel_check_true
private theorem target18916 : target (flat 18916) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18917 : moveTest 18917 = true := by kernel_check_true
private theorem target18917 : target (flat 18917) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move18918 : moveTest 18918 = true := by kernel_check_true
private theorem target18918 : target (flat 18918) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18919 : moveTest 18919 = true := by kernel_check_true
private theorem target18919 : target (flat 18919) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18920 : moveTest 18920 = true := by kernel_check_true
private theorem target18920 : target (flat 18920) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18921 : moveTest 18921 = true := by kernel_check_true
private theorem target18921 : target (flat 18921) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move18922 : moveTest 18922 = true := by kernel_check_true
private theorem target18922 : target (flat 18922) = 3268 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 18915 ≤ a) (hi : a < 18923) :
    CheckedAddress a := by
  have choice : a = 18915 ∨ a = 18916 ∨ a = 18917 ∨ a = 18918 ∨ a = 18919 ∨ a = 18920 ∨ a = 18921 ∨ a = 18922 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18915]
    exact ⟨move18915, price3267⟩
  · unfold CheckedAddress
    rw [target18916]
    exact ⟨move18916, price3261⟩
  · unfold CheckedAddress
    rw [target18917]
    exact ⟨move18917, price3273⟩
  · unfold CheckedAddress
    rw [target18918]
    exact ⟨move18918, price3265⟩
  · unfold CheckedAddress
    rw [target18919]
    exact ⟨move18919, price3269⟩
  · unfold CheckedAddress
    rw [target18920]
    exact ⟨move18920, price3269⟩
  · unfold CheckedAddress
    rw [target18921]
    exact ⟨move18921, price3259⟩
  · unfold CheckedAddress
    rw [target18922]
    exact ⟨move18922, price3268⟩

end Levine.RankThreeLowCharts.Chart41
