import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101247 : moveTest 101247 = true := by kernel_check_true
private theorem target101247 : target (flat 101247) = 43615 := of_decide_eq_true (by kernel_check_true)

private theorem move101248 : moveTest 101248 = true := by kernel_check_true
private theorem target101248 : target (flat 101248) = 43588 := of_decide_eq_true (by kernel_check_true)

private theorem move101249 : moveTest 101249 = true := by kernel_check_true
private theorem target101249 : target (flat 101249) = 43615 := of_decide_eq_true (by kernel_check_true)

private theorem move101250 : moveTest 101250 = true := by kernel_check_true
private theorem target101250 : target (flat 101250) = 43609 := of_decide_eq_true (by kernel_check_true)

private theorem move101251 : moveTest 101251 = true := by kernel_check_true
private theorem target101251 : target (flat 101251) = 43609 := of_decide_eq_true (by kernel_check_true)

private theorem move101252 : moveTest 101252 = true := by kernel_check_true
private theorem target101252 : target (flat 101252) = 43593 := of_decide_eq_true (by kernel_check_true)

private theorem move101253 : moveTest 101253 = true := by kernel_check_true
private theorem target101253 : target (flat 101253) = 43593 := of_decide_eq_true (by kernel_check_true)

private theorem move101254 : moveTest 101254 = true := by kernel_check_true
private theorem target101254 : target (flat 101254) = 43578 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 101247 ≤ a) (hi : a < 101255) :
    CheckedAddress a := by
  have choice : a = 101247 ∨ a = 101248 ∨ a = 101249 ∨ a = 101250 ∨ a = 101251 ∨ a = 101252 ∨ a = 101253 ∨ a = 101254 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101247]
    exact ⟨move101247, price43615⟩
  · unfold CheckedAddress
    rw [target101248]
    exact ⟨move101248, price43588⟩
  · unfold CheckedAddress
    rw [target101249]
    exact ⟨move101249, price43615⟩
  · unfold CheckedAddress
    rw [target101250]
    exact ⟨move101250, price43609⟩
  · unfold CheckedAddress
    rw [target101251]
    exact ⟨move101251, price43609⟩
  · unfold CheckedAddress
    rw [target101252]
    exact ⟨move101252, price43593⟩
  · unfold CheckedAddress
    rw [target101253]
    exact ⟨move101253, price43593⟩
  · unfold CheckedAddress
    rw [target101254]
    exact ⟨move101254, price43578⟩

end Levine.RankThreeLowCharts.Chart899
