import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57697 : moveTest 57697 = true := by kernel_check_true
private theorem target57697 : target (flat 57697) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57698 : moveTest 57698 = true := by kernel_check_true
private theorem target57698 : target (flat 57698) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57699 : moveTest 57699 = true := by kernel_check_true
private theorem target57699 : target (flat 57699) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57700 : moveTest 57700 = true := by kernel_check_true
private theorem target57700 : target (flat 57700) = 19042 := of_decide_eq_true (by kernel_check_true)

private theorem move57701 : moveTest 57701 = true := by kernel_check_true
private theorem target57701 : target (flat 57701) = 19072 := of_decide_eq_true (by kernel_check_true)

private theorem move57702 : moveTest 57702 = true := by kernel_check_true
private theorem target57702 : target (flat 57702) = 19072 := of_decide_eq_true (by kernel_check_true)

private theorem move57703 : moveTest 57703 = true := by kernel_check_true
private theorem target57703 : target (flat 57703) = 19072 := of_decide_eq_true (by kernel_check_true)

private theorem move57704 : moveTest 57704 = true := by kernel_check_true
private theorem target57704 : target (flat 57704) = 19072 := of_decide_eq_true (by kernel_check_true)

private theorem move57705 : moveTest 57705 = true := by kernel_check_true
private theorem target57705 : target (flat 57705) = 19030 := of_decide_eq_true (by kernel_check_true)

private theorem move57706 : moveTest 57706 = true := by kernel_check_true
private theorem target57706 : target (flat 57706) = 19048 := of_decide_eq_true (by kernel_check_true)

private theorem move57707 : moveTest 57707 = true := by kernel_check_true
private theorem target57707 : target (flat 57707) = 19030 := of_decide_eq_true (by kernel_check_true)

private theorem move57708 : moveTest 57708 = true := by kernel_check_true
private theorem target57708 : target (flat 57708) = 19048 := of_decide_eq_true (by kernel_check_true)

private theorem move57709 : moveTest 57709 = true := by kernel_check_true
private theorem target57709 : target (flat 57709) = 19041 := of_decide_eq_true (by kernel_check_true)

private theorem move57710 : moveTest 57710 = true := by kernel_check_true
private theorem target57710 : target (flat 57710) = 19041 := of_decide_eq_true (by kernel_check_true)

private theorem move57711 : moveTest 57711 = true := by kernel_check_true
private theorem target57711 : target (flat 57711) = 19030 := of_decide_eq_true (by kernel_check_true)

private theorem move57712 : moveTest 57712 = true := by kernel_check_true
private theorem target57712 : target (flat 57712) = 19041 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 57697 ≤ a) (hi : a < 57713) :
    CheckedAddress a := by
  have choice : a = 57697 ∨ a = 57698 ∨ a = 57699 ∨ a = 57700 ∨ a = 57701 ∨ a = 57702 ∨ a = 57703 ∨ a = 57704 ∨ a = 57705 ∨ a = 57706 ∨ a = 57707 ∨ a = 57708 ∨ a = 57709 ∨ a = 57710 ∨ a = 57711 ∨ a = 57712 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57697]
    exact ⟨move57697, price19042⟩
  · unfold CheckedAddress
    rw [target57698]
    exact ⟨move57698, price19042⟩
  · unfold CheckedAddress
    rw [target57699]
    exact ⟨move57699, price19042⟩
  · unfold CheckedAddress
    rw [target57700]
    exact ⟨move57700, price19042⟩
  · unfold CheckedAddress
    rw [target57701]
    exact ⟨move57701, price19072⟩
  · unfold CheckedAddress
    rw [target57702]
    exact ⟨move57702, price19072⟩
  · unfold CheckedAddress
    rw [target57703]
    exact ⟨move57703, price19072⟩
  · unfold CheckedAddress
    rw [target57704]
    exact ⟨move57704, price19072⟩
  · unfold CheckedAddress
    rw [target57705]
    exact ⟨move57705, price19030⟩
  · unfold CheckedAddress
    rw [target57706]
    exact ⟨move57706, price19048⟩
  · unfold CheckedAddress
    rw [target57707]
    exact ⟨move57707, price19030⟩
  · unfold CheckedAddress
    rw [target57708]
    exact ⟨move57708, price19048⟩
  · unfold CheckedAddress
    rw [target57709]
    exact ⟨move57709, price19041⟩
  · unfold CheckedAddress
    rw [target57710]
    exact ⟨move57710, price19041⟩
  · unfold CheckedAddress
    rw [target57711]
    exact ⟨move57711, price19030⟩
  · unfold CheckedAddress
    rw [target57712]
    exact ⟨move57712, price19041⟩

end Levine.RankThreeLowCharts.Chart286
