import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80264 : moveTest 80264 = true := by kernel_check_true
private theorem target80264 : target (flat 80264) = 30753 := of_decide_eq_true (by kernel_check_true)

private theorem move80265 : moveTest 80265 = true := by kernel_check_true
private theorem target80265 : target (flat 80265) = 30767 := of_decide_eq_true (by kernel_check_true)

private theorem move80266 : moveTest 80266 = true := by kernel_check_true
private theorem target80266 : target (flat 80266) = 30766 := of_decide_eq_true (by kernel_check_true)

private theorem move80267 : moveTest 80267 = true := by kernel_check_true
private theorem target80267 : target (flat 80267) = 30752 := of_decide_eq_true (by kernel_check_true)

private theorem move80268 : moveTest 80268 = true := by kernel_check_true
private theorem target80268 : target (flat 80268) = 30765 := of_decide_eq_true (by kernel_check_true)

private theorem move80269 : moveTest 80269 = true := by kernel_check_true
private theorem target80269 : target (flat 80269) = 30733 := of_decide_eq_true (by kernel_check_true)

private theorem move80270 : moveTest 80270 = true := by kernel_check_true
private theorem target80270 : target (flat 80270) = 30770 := of_decide_eq_true (by kernel_check_true)

private theorem move80271 : moveTest 80271 = true := by kernel_check_true
private theorem target80271 : target (flat 80271) = 30767 := of_decide_eq_true (by kernel_check_true)

private theorem move80272 : moveTest 80272 = true := by kernel_check_true
private theorem target80272 : target (flat 80272) = 30784 := of_decide_eq_true (by kernel_check_true)

private theorem move80273 : moveTest 80273 = true := by kernel_check_true
private theorem target80273 : target (flat 80273) = 30762 := of_decide_eq_true (by kernel_check_true)

private theorem move80274 : moveTest 80274 = true := by kernel_check_true
private theorem target80274 : target (flat 80274) = 30783 := of_decide_eq_true (by kernel_check_true)

private theorem move80275 : moveTest 80275 = true := by kernel_check_true
private theorem target80275 : target (flat 80275) = 30761 := of_decide_eq_true (by kernel_check_true)

private theorem move80276 : moveTest 80276 = true := by kernel_check_true
private theorem target80276 : target (flat 80276) = 30776 := of_decide_eq_true (by kernel_check_true)

private theorem move80277 : moveTest 80277 = true := by kernel_check_true
private theorem target80277 : target (flat 80277) = 30747 := of_decide_eq_true (by kernel_check_true)

private theorem move80278 : moveTest 80278 = true := by kernel_check_true
private theorem target80278 : target (flat 80278) = 30751 := of_decide_eq_true (by kernel_check_true)

private theorem move80279 : moveTest 80279 = true := by kernel_check_true
private theorem target80279 : target (flat 80279) = 30731 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 80264 ≤ a) (hi : a < 80280) :
    CheckedAddress a := by
  have choice : a = 80264 ∨ a = 80265 ∨ a = 80266 ∨ a = 80267 ∨ a = 80268 ∨ a = 80269 ∨ a = 80270 ∨ a = 80271 ∨ a = 80272 ∨ a = 80273 ∨ a = 80274 ∨ a = 80275 ∨ a = 80276 ∨ a = 80277 ∨ a = 80278 ∨ a = 80279 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80264]
    exact ⟨move80264, price30753⟩
  · unfold CheckedAddress
    rw [target80265]
    exact ⟨move80265, price30767⟩
  · unfold CheckedAddress
    rw [target80266]
    exact ⟨move80266, price30766⟩
  · unfold CheckedAddress
    rw [target80267]
    exact ⟨move80267, price30752⟩
  · unfold CheckedAddress
    rw [target80268]
    exact ⟨move80268, price30765⟩
  · unfold CheckedAddress
    rw [target80269]
    exact ⟨move80269, price30733⟩
  · unfold CheckedAddress
    rw [target80270]
    exact ⟨move80270, price30770⟩
  · unfold CheckedAddress
    rw [target80271]
    exact ⟨move80271, price30767⟩
  · unfold CheckedAddress
    rw [target80272]
    exact ⟨move80272, price30784⟩
  · unfold CheckedAddress
    rw [target80273]
    exact ⟨move80273, price30762⟩
  · unfold CheckedAddress
    rw [target80274]
    exact ⟨move80274, price30783⟩
  · unfold CheckedAddress
    rw [target80275]
    exact ⟨move80275, price30761⟩
  · unfold CheckedAddress
    rw [target80276]
    exact ⟨move80276, price30776⟩
  · unfold CheckedAddress
    rw [target80277]
    exact ⟨move80277, price30747⟩
  · unfold CheckedAddress
    rw [target80278]
    exact ⟨move80278, price30751⟩
  · unfold CheckedAddress
    rw [target80279]
    exact ⟨move80279, price30731⟩

end Levine.RankThreeLowCharts.Chart509
