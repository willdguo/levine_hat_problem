import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62637 : moveTest 62637 = true := by kernel_check_true
private theorem target62637 : target (flat 62637) = 21189 := of_decide_eq_true (by kernel_check_true)

private theorem move62638 : moveTest 62638 = true := by kernel_check_true
private theorem target62638 : target (flat 62638) = 21246 := of_decide_eq_true (by kernel_check_true)

private theorem move62639 : moveTest 62639 = true := by kernel_check_true
private theorem target62639 : target (flat 62639) = 21240 := of_decide_eq_true (by kernel_check_true)

private theorem move62640 : moveTest 62640 = true := by kernel_check_true
private theorem target62640 : target (flat 62640) = 21193 := of_decide_eq_true (by kernel_check_true)

private theorem move62641 : moveTest 62641 = true := by kernel_check_true
private theorem target62641 : target (flat 62641) = 21217 := of_decide_eq_true (by kernel_check_true)

private theorem move62642 : moveTest 62642 = true := by kernel_check_true
private theorem target62642 : target (flat 62642) = 21191 := of_decide_eq_true (by kernel_check_true)

private theorem move62643 : moveTest 62643 = true := by kernel_check_true
private theorem target62643 : target (flat 62643) = 21248 := of_decide_eq_true (by kernel_check_true)

private theorem move62644 : moveTest 62644 = true := by kernel_check_true
private theorem target62644 : target (flat 62644) = 21203 := of_decide_eq_true (by kernel_check_true)

private theorem move62645 : moveTest 62645 = true := by kernel_check_true
private theorem target62645 : target (flat 62645) = 21230 := of_decide_eq_true (by kernel_check_true)

private theorem move62646 : moveTest 62646 = true := by kernel_check_true
private theorem target62646 : target (flat 62646) = 21237 := of_decide_eq_true (by kernel_check_true)

private theorem move62647 : moveTest 62647 = true := by kernel_check_true
private theorem target62647 : target (flat 62647) = 21233 := of_decide_eq_true (by kernel_check_true)

private theorem move62648 : moveTest 62648 = true := by kernel_check_true
private theorem target62648 : target (flat 62648) = 21241 := of_decide_eq_true (by kernel_check_true)

private theorem move62649 : moveTest 62649 = true := by kernel_check_true
private theorem target62649 : target (flat 62649) = 21200 := of_decide_eq_true (by kernel_check_true)

private theorem move62650 : moveTest 62650 = true := by kernel_check_true
private theorem target62650 : target (flat 62650) = 21200 := of_decide_eq_true (by kernel_check_true)

private theorem move62651 : moveTest 62651 = true := by kernel_check_true
private theorem target62651 : target (flat 62651) = 21218 := of_decide_eq_true (by kernel_check_true)

private theorem move62652 : moveTest 62652 = true := by kernel_check_true
private theorem target62652 : target (flat 62652) = 21210 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 62637 ≤ a) (hi : a < 62653) :
    CheckedAddress a := by
  have choice : a = 62637 ∨ a = 62638 ∨ a = 62639 ∨ a = 62640 ∨ a = 62641 ∨ a = 62642 ∨ a = 62643 ∨ a = 62644 ∨ a = 62645 ∨ a = 62646 ∨ a = 62647 ∨ a = 62648 ∨ a = 62649 ∨ a = 62650 ∨ a = 62651 ∨ a = 62652 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62637]
    exact ⟨move62637, price21189⟩
  · unfold CheckedAddress
    rw [target62638]
    exact ⟨move62638, price21246⟩
  · unfold CheckedAddress
    rw [target62639]
    exact ⟨move62639, price21240⟩
  · unfold CheckedAddress
    rw [target62640]
    exact ⟨move62640, price21193⟩
  · unfold CheckedAddress
    rw [target62641]
    exact ⟨move62641, price21217⟩
  · unfold CheckedAddress
    rw [target62642]
    exact ⟨move62642, price21191⟩
  · unfold CheckedAddress
    rw [target62643]
    exact ⟨move62643, price21248⟩
  · unfold CheckedAddress
    rw [target62644]
    exact ⟨move62644, price21203⟩
  · unfold CheckedAddress
    rw [target62645]
    exact ⟨move62645, price21230⟩
  · unfold CheckedAddress
    rw [target62646]
    exact ⟨move62646, price21237⟩
  · unfold CheckedAddress
    rw [target62647]
    exact ⟨move62647, price21233⟩
  · unfold CheckedAddress
    rw [target62648]
    exact ⟨move62648, price21241⟩
  · unfold CheckedAddress
    rw [target62649]
    exact ⟨move62649, price21200⟩
  · unfold CheckedAddress
    rw [target62650]
    exact ⟨move62650, price21200⟩
  · unfold CheckedAddress
    rw [target62651]
    exact ⟨move62651, price21218⟩
  · unfold CheckedAddress
    rw [target62652]
    exact ⟨move62652, price21210⟩

end Levine.RankThreeLowCharts.Chart364
