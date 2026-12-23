import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68699 : moveTest 68699 = true := by kernel_check_true
private theorem target68699 : target (flat 68699) = 24159 := of_decide_eq_true (by kernel_check_true)

private theorem move68700 : moveTest 68700 = true := by kernel_check_true
private theorem target68700 : target (flat 68700) = 24169 := of_decide_eq_true (by kernel_check_true)

private theorem move68701 : moveTest 68701 = true := by kernel_check_true
private theorem target68701 : target (flat 68701) = 24119 := of_decide_eq_true (by kernel_check_true)

private theorem move68702 : moveTest 68702 = true := by kernel_check_true
private theorem target68702 : target (flat 68702) = 24122 := of_decide_eq_true (by kernel_check_true)

private theorem move68703 : moveTest 68703 = true := by kernel_check_true
private theorem target68703 : target (flat 68703) = 24118 := of_decide_eq_true (by kernel_check_true)

private theorem move68704 : moveTest 68704 = true := by kernel_check_true
private theorem target68704 : target (flat 68704) = 24182 := of_decide_eq_true (by kernel_check_true)

private theorem move68705 : moveTest 68705 = true := by kernel_check_true
private theorem target68705 : target (flat 68705) = 24161 := of_decide_eq_true (by kernel_check_true)

private theorem move68706 : moveTest 68706 = true := by kernel_check_true
private theorem target68706 : target (flat 68706) = 24166 := of_decide_eq_true (by kernel_check_true)

private theorem move68707 : moveTest 68707 = true := by kernel_check_true
private theorem target68707 : target (flat 68707) = 24168 := of_decide_eq_true (by kernel_check_true)

private theorem move68708 : moveTest 68708 = true := by kernel_check_true
private theorem target68708 : target (flat 68708) = 24185 := of_decide_eq_true (by kernel_check_true)

private theorem move68709 : moveTest 68709 = true := by kernel_check_true
private theorem target68709 : target (flat 68709) = 24190 := of_decide_eq_true (by kernel_check_true)

private theorem move68710 : moveTest 68710 = true := by kernel_check_true
private theorem target68710 : target (flat 68710) = 24160 := of_decide_eq_true (by kernel_check_true)

private theorem move68711 : moveTest 68711 = true := by kernel_check_true
private theorem target68711 : target (flat 68711) = 24123 := of_decide_eq_true (by kernel_check_true)

private theorem move68712 : moveTest 68712 = true := by kernel_check_true
private theorem target68712 : target (flat 68712) = 24116 := of_decide_eq_true (by kernel_check_true)

private theorem move68713 : moveTest 68713 = true := by kernel_check_true
private theorem target68713 : target (flat 68713) = 24180 := of_decide_eq_true (by kernel_check_true)

private theorem move68714 : moveTest 68714 = true := by kernel_check_true
private theorem target68714 : target (flat 68714) = 24171 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 68699 ≤ a) (hi : a < 68715) :
    CheckedAddress a := by
  have choice : a = 68699 ∨ a = 68700 ∨ a = 68701 ∨ a = 68702 ∨ a = 68703 ∨ a = 68704 ∨ a = 68705 ∨ a = 68706 ∨ a = 68707 ∨ a = 68708 ∨ a = 68709 ∨ a = 68710 ∨ a = 68711 ∨ a = 68712 ∨ a = 68713 ∨ a = 68714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68699]
    exact ⟨move68699, price24159⟩
  · unfold CheckedAddress
    rw [target68700]
    exact ⟨move68700, price24169⟩
  · unfold CheckedAddress
    rw [target68701]
    exact ⟨move68701, price24119⟩
  · unfold CheckedAddress
    rw [target68702]
    exact ⟨move68702, price24122⟩
  · unfold CheckedAddress
    rw [target68703]
    exact ⟨move68703, price24118⟩
  · unfold CheckedAddress
    rw [target68704]
    exact ⟨move68704, price24182⟩
  · unfold CheckedAddress
    rw [target68705]
    exact ⟨move68705, price24161⟩
  · unfold CheckedAddress
    rw [target68706]
    exact ⟨move68706, price24166⟩
  · unfold CheckedAddress
    rw [target68707]
    exact ⟨move68707, price24168⟩
  · unfold CheckedAddress
    rw [target68708]
    exact ⟨move68708, price24185⟩
  · unfold CheckedAddress
    rw [target68709]
    exact ⟨move68709, price24190⟩
  · unfold CheckedAddress
    rw [target68710]
    exact ⟨move68710, price24160⟩
  · unfold CheckedAddress
    rw [target68711]
    exact ⟨move68711, price24123⟩
  · unfold CheckedAddress
    rw [target68712]
    exact ⟨move68712, price24116⟩
  · unfold CheckedAddress
    rw [target68713]
    exact ⟨move68713, price24180⟩
  · unfold CheckedAddress
    rw [target68714]
    exact ⟨move68714, price24171⟩

end Levine.RankThreeLowCharts.Chart429
