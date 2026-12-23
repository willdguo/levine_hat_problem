import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115205 : moveTest 115205 = true := by kernel_check_true
private theorem target115205 : target (flat 115205) = 50274 := of_decide_eq_true (by kernel_check_true)

private theorem move115206 : moveTest 115206 = true := by kernel_check_true
private theorem target115206 : target (flat 115206) = 50274 := of_decide_eq_true (by kernel_check_true)

private theorem move115207 : moveTest 115207 = true := by kernel_check_true
private theorem target115207 : target (flat 115207) = 50275 := of_decide_eq_true (by kernel_check_true)

private theorem move115208 : moveTest 115208 = true := by kernel_check_true
private theorem target115208 : target (flat 115208) = 50275 := of_decide_eq_true (by kernel_check_true)

private theorem move115209 : moveTest 115209 = true := by kernel_check_true
private theorem target115209 : target (flat 115209) = 50271 := of_decide_eq_true (by kernel_check_true)

private theorem move115210 : moveTest 115210 = true := by kernel_check_true
private theorem target115210 : target (flat 115210) = 50271 := of_decide_eq_true (by kernel_check_true)

private theorem move115211 : moveTest 115211 = true := by kernel_check_true
private theorem target115211 : target (flat 115211) = 50272 := of_decide_eq_true (by kernel_check_true)

private theorem move115212 : moveTest 115212 = true := by kernel_check_true
private theorem target115212 : target (flat 115212) = 50272 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 115205 ≤ a) (hi : a < 115213) :
    CheckedAddress a := by
  have choice : a = 115205 ∨ a = 115206 ∨ a = 115207 ∨ a = 115208 ∨ a = 115209 ∨ a = 115210 ∨ a = 115211 ∨ a = 115212 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115205]
    exact ⟨move115205, price50274⟩
  · unfold CheckedAddress
    rw [target115206]
    exact ⟨move115206, price50274⟩
  · unfold CheckedAddress
    rw [target115207]
    exact ⟨move115207, price50275⟩
  · unfold CheckedAddress
    rw [target115208]
    exact ⟨move115208, price50275⟩
  · unfold CheckedAddress
    rw [target115209]
    exact ⟨move115209, price50271⟩
  · unfold CheckedAddress
    rw [target115210]
    exact ⟨move115210, price50271⟩
  · unfold CheckedAddress
    rw [target115211]
    exact ⟨move115211, price50272⟩
  · unfold CheckedAddress
    rw [target115212]
    exact ⟨move115212, price50272⟩

end Levine.RankThreeLowCharts.Chart1479
