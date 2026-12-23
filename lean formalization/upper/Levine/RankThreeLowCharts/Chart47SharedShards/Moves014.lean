import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20240 : moveTest 20240 = true := by kernel_check_true
private theorem target20240 : target (flat 20240) = 3914 := of_decide_eq_true (by kernel_check_true)

private theorem move20241 : moveTest 20241 = true := by kernel_check_true
private theorem target20241 : target (flat 20241) = 3865 := of_decide_eq_true (by kernel_check_true)

private theorem move20242 : moveTest 20242 = true := by kernel_check_true
private theorem target20242 : target (flat 20242) = 3859 := of_decide_eq_true (by kernel_check_true)

private theorem move20243 : moveTest 20243 = true := by kernel_check_true
private theorem target20243 : target (flat 20243) = 3900 := of_decide_eq_true (by kernel_check_true)

private theorem move20244 : moveTest 20244 = true := by kernel_check_true
private theorem target20244 : target (flat 20244) = 3866 := of_decide_eq_true (by kernel_check_true)

private theorem move20245 : moveTest 20245 = true := by kernel_check_true
private theorem target20245 : target (flat 20245) = 3904 := of_decide_eq_true (by kernel_check_true)

private theorem move20246 : moveTest 20246 = true := by kernel_check_true
private theorem target20246 : target (flat 20246) = 3873 := of_decide_eq_true (by kernel_check_true)

private theorem move20247 : moveTest 20247 = true := by kernel_check_true
private theorem target20247 : target (flat 20247) = 3910 := of_decide_eq_true (by kernel_check_true)

private theorem move20248 : moveTest 20248 = true := by kernel_check_true
private theorem target20248 : target (flat 20248) = 3861 := of_decide_eq_true (by kernel_check_true)

private theorem move20249 : moveTest 20249 = true := by kernel_check_true
private theorem target20249 : target (flat 20249) = 3880 := of_decide_eq_true (by kernel_check_true)

private theorem move20250 : moveTest 20250 = true := by kernel_check_true
private theorem target20250 : target (flat 20250) = 3917 := of_decide_eq_true (by kernel_check_true)

private theorem move20251 : moveTest 20251 = true := by kernel_check_true
private theorem target20251 : target (flat 20251) = 3872 := of_decide_eq_true (by kernel_check_true)

private theorem move20252 : moveTest 20252 = true := by kernel_check_true
private theorem target20252 : target (flat 20252) = 3909 := of_decide_eq_true (by kernel_check_true)

private theorem move20253 : moveTest 20253 = true := by kernel_check_true
private theorem target20253 : target (flat 20253) = 3852 := of_decide_eq_true (by kernel_check_true)

private theorem move20254 : moveTest 20254 = true := by kernel_check_true
private theorem target20254 : target (flat 20254) = 3894 := of_decide_eq_true (by kernel_check_true)

private theorem move20255 : moveTest 20255 = true := by kernel_check_true
private theorem target20255 : target (flat 20255) = 3870 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 20240 ≤ a) (hi : a < 20256) :
    CheckedAddress a := by
  have choice : a = 20240 ∨ a = 20241 ∨ a = 20242 ∨ a = 20243 ∨ a = 20244 ∨ a = 20245 ∨ a = 20246 ∨ a = 20247 ∨ a = 20248 ∨ a = 20249 ∨ a = 20250 ∨ a = 20251 ∨ a = 20252 ∨ a = 20253 ∨ a = 20254 ∨ a = 20255 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20240]
    exact ⟨move20240, price3914⟩
  · unfold CheckedAddress
    rw [target20241]
    exact ⟨move20241, price3865⟩
  · unfold CheckedAddress
    rw [target20242]
    exact ⟨move20242, price3859⟩
  · unfold CheckedAddress
    rw [target20243]
    exact ⟨move20243, price3900⟩
  · unfold CheckedAddress
    rw [target20244]
    exact ⟨move20244, price3866⟩
  · unfold CheckedAddress
    rw [target20245]
    exact ⟨move20245, price3904⟩
  · unfold CheckedAddress
    rw [target20246]
    exact ⟨move20246, price3873⟩
  · unfold CheckedAddress
    rw [target20247]
    exact ⟨move20247, price3910⟩
  · unfold CheckedAddress
    rw [target20248]
    exact ⟨move20248, price3861⟩
  · unfold CheckedAddress
    rw [target20249]
    exact ⟨move20249, price3880⟩
  · unfold CheckedAddress
    rw [target20250]
    exact ⟨move20250, price3917⟩
  · unfold CheckedAddress
    rw [target20251]
    exact ⟨move20251, price3872⟩
  · unfold CheckedAddress
    rw [target20252]
    exact ⟨move20252, price3909⟩
  · unfold CheckedAddress
    rw [target20253]
    exact ⟨move20253, price3852⟩
  · unfold CheckedAddress
    rw [target20254]
    exact ⟨move20254, price3894⟩
  · unfold CheckedAddress
    rw [target20255]
    exact ⟨move20255, price3870⟩

end Levine.RankThreeLowCharts.Chart47
