import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89695 : moveTest 89695 = true := by kernel_check_true
private theorem target89695 : target (flat 89695) = 36747 := of_decide_eq_true (by kernel_check_true)

private theorem move89696 : moveTest 89696 = true := by kernel_check_true
private theorem target89696 : target (flat 89696) = 36713 := of_decide_eq_true (by kernel_check_true)

private theorem move89697 : moveTest 89697 = true := by kernel_check_true
private theorem target89697 : target (flat 89697) = 36744 := of_decide_eq_true (by kernel_check_true)

private theorem move89698 : moveTest 89698 = true := by kernel_check_true
private theorem target89698 : target (flat 89698) = 36708 := of_decide_eq_true (by kernel_check_true)

private theorem move89699 : moveTest 89699 = true := by kernel_check_true
private theorem target89699 : target (flat 89699) = 36709 := of_decide_eq_true (by kernel_check_true)

private theorem move89700 : moveTest 89700 = true := by kernel_check_true
private theorem target89700 : target (flat 89700) = 36742 := of_decide_eq_true (by kernel_check_true)

private theorem move89701 : moveTest 89701 = true := by kernel_check_true
private theorem target89701 : target (flat 89701) = 36710 := of_decide_eq_true (by kernel_check_true)

private theorem move89702 : moveTest 89702 = true := by kernel_check_true
private theorem target89702 : target (flat 89702) = 36714 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 89695 ≤ a) (hi : a < 89703) :
    CheckedAddress a := by
  have choice : a = 89695 ∨ a = 89696 ∨ a = 89697 ∨ a = 89698 ∨ a = 89699 ∨ a = 89700 ∨ a = 89701 ∨ a = 89702 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89695]
    exact ⟨move89695, price36747⟩
  · unfold CheckedAddress
    rw [target89696]
    exact ⟨move89696, price36713⟩
  · unfold CheckedAddress
    rw [target89697]
    exact ⟨move89697, price36744⟩
  · unfold CheckedAddress
    rw [target89698]
    exact ⟨move89698, price36708⟩
  · unfold CheckedAddress
    rw [target89699]
    exact ⟨move89699, price36709⟩
  · unfold CheckedAddress
    rw [target89700]
    exact ⟨move89700, price36742⟩
  · unfold CheckedAddress
    rw [target89701]
    exact ⟨move89701, price36710⟩
  · unfold CheckedAddress
    rw [target89702]
    exact ⟨move89702, price36714⟩

end Levine.RankThreeLowCharts.Chart664
