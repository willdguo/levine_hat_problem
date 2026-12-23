import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27499 : moveTest 27499 = true := by kernel_check_true
private theorem target27499 : target (flat 27499) = 6659 := of_decide_eq_true (by kernel_check_true)

private theorem move27500 : moveTest 27500 = true := by kernel_check_true
private theorem target27500 : target (flat 27500) = 6669 := of_decide_eq_true (by kernel_check_true)

private theorem move27501 : moveTest 27501 = true := by kernel_check_true
private theorem target27501 : target (flat 27501) = 6667 := of_decide_eq_true (by kernel_check_true)

private theorem move27502 : moveTest 27502 = true := by kernel_check_true
private theorem target27502 : target (flat 27502) = 6677 := of_decide_eq_true (by kernel_check_true)

private theorem move27503 : moveTest 27503 = true := by kernel_check_true
private theorem target27503 : target (flat 27503) = 6696 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 27499 ≤ a) (hi : a < 27504) :
    CheckedAddress a := by
  have choice : a = 27499 ∨ a = 27500 ∨ a = 27501 ∨ a = 27502 ∨ a = 27503 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27499]
    exact ⟨move27499, price6659⟩
  · unfold CheckedAddress
    rw [target27500]
    exact ⟨move27500, price6669⟩
  · unfold CheckedAddress
    rw [target27501]
    exact ⟨move27501, price6667⟩
  · unfold CheckedAddress
    rw [target27502]
    exact ⟨move27502, price6677⟩
  · unfold CheckedAddress
    rw [target27503]
    exact ⟨move27503, price6696⟩

end Levine.RankThreeLowCharts.Chart71
