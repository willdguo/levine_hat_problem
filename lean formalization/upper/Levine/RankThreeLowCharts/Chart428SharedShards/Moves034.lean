import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68267 : moveTest 68267 = true := by kernel_check_true
private theorem target68267 : target (flat 68267) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68268 : moveTest 68268 = true := by kernel_check_true
private theorem target68268 : target (flat 68268) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68269 : moveTest 68269 = true := by kernel_check_true
private theorem target68269 : target (flat 68269) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68270 : moveTest 68270 = true := by kernel_check_true
private theorem target68270 : target (flat 68270) = 24092 := of_decide_eq_true (by kernel_check_true)

private theorem move68271 : moveTest 68271 = true := by kernel_check_true
private theorem target68271 : target (flat 68271) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68272 : moveTest 68272 = true := by kernel_check_true
private theorem target68272 : target (flat 68272) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68273 : moveTest 68273 = true := by kernel_check_true
private theorem target68273 : target (flat 68273) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68274 : moveTest 68274 = true := by kernel_check_true
private theorem target68274 : target (flat 68274) = 24090 := of_decide_eq_true (by kernel_check_true)

theorem moves34 (a : ℕ) (lo : 68267 ≤ a) (hi : a < 68275) :
    CheckedAddress a := by
  have choice : a = 68267 ∨ a = 68268 ∨ a = 68269 ∨ a = 68270 ∨ a = 68271 ∨ a = 68272 ∨ a = 68273 ∨ a = 68274 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68267]
    exact ⟨move68267, price24092⟩
  · unfold CheckedAddress
    rw [target68268]
    exact ⟨move68268, price24091⟩
  · unfold CheckedAddress
    rw [target68269]
    exact ⟨move68269, price24091⟩
  · unfold CheckedAddress
    rw [target68270]
    exact ⟨move68270, price24092⟩
  · unfold CheckedAddress
    rw [target68271]
    exact ⟨move68271, price24106⟩
  · unfold CheckedAddress
    rw [target68272]
    exact ⟨move68272, price24106⟩
  · unfold CheckedAddress
    rw [target68273]
    exact ⟨move68273, price24090⟩
  · unfold CheckedAddress
    rw [target68274]
    exact ⟨move68274, price24090⟩

end Levine.RankThreeLowCharts.Chart428
