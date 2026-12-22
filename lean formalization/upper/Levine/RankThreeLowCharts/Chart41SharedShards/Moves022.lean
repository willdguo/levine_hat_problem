import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19043 : moveTest 19043 = true := by kernel_check_true
private theorem target19043 : target (flat 19043) = 3251 := of_decide_eq_true (by kernel_check_true)

private theorem move19044 : moveTest 19044 = true := by kernel_check_true
private theorem target19044 : target (flat 19044) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19045 : moveTest 19045 = true := by kernel_check_true
private theorem target19045 : target (flat 19045) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19046 : moveTest 19046 = true := by kernel_check_true
private theorem target19046 : target (flat 19046) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move19047 : moveTest 19047 = true := by kernel_check_true
private theorem target19047 : target (flat 19047) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19048 : moveTest 19048 = true := by kernel_check_true
private theorem target19048 : target (flat 19048) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19049 : moveTest 19049 = true := by kernel_check_true
private theorem target19049 : target (flat 19049) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19050 : moveTest 19050 = true := by kernel_check_true
private theorem target19050 : target (flat 19050) = 3271 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 19043 ≤ a) (hi : a < 19051) :
    CheckedAddress a := by
  have choice : a = 19043 ∨ a = 19044 ∨ a = 19045 ∨ a = 19046 ∨ a = 19047 ∨ a = 19048 ∨ a = 19049 ∨ a = 19050 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19043]
    exact ⟨move19043, price3251⟩
  · unfold CheckedAddress
    rw [target19044]
    exact ⟨move19044, price3256⟩
  · unfold CheckedAddress
    rw [target19045]
    exact ⟨move19045, price3256⟩
  · unfold CheckedAddress
    rw [target19046]
    exact ⟨move19046, price3263⟩
  · unfold CheckedAddress
    rw [target19047]
    exact ⟨move19047, price3271⟩
  · unfold CheckedAddress
    rw [target19048]
    exact ⟨move19048, price3260⟩
  · unfold CheckedAddress
    rw [target19049]
    exact ⟨move19049, price3271⟩
  · unfold CheckedAddress
    rw [target19050]
    exact ⟨move19050, price3271⟩

end Levine.RankThreeLowCharts.Chart41
