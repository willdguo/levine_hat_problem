import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68019 : moveTest 68019 = true := by kernel_check_true
private theorem target68019 : target (flat 68019) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68020 : moveTest 68020 = true := by kernel_check_true
private theorem target68020 : target (flat 68020) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68021 : moveTest 68021 = true := by kernel_check_true
private theorem target68021 : target (flat 68021) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68022 : moveTest 68022 = true := by kernel_check_true
private theorem target68022 : target (flat 68022) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68023 : moveTest 68023 = true := by kernel_check_true
private theorem target68023 : target (flat 68023) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68024 : moveTest 68024 = true := by kernel_check_true
private theorem target68024 : target (flat 68024) = 24091 := of_decide_eq_true (by kernel_check_true)

private theorem move68025 : moveTest 68025 = true := by kernel_check_true
private theorem target68025 : target (flat 68025) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68026 : moveTest 68026 = true := by kernel_check_true
private theorem target68026 : target (flat 68026) = 24087 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 68019 ≤ a) (hi : a < 68027) :
    CheckedAddress a := by
  have choice : a = 68019 ∨ a = 68020 ∨ a = 68021 ∨ a = 68022 ∨ a = 68023 ∨ a = 68024 ∨ a = 68025 ∨ a = 68026 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68019]
    exact ⟨move68019, price24088⟩
  · unfold CheckedAddress
    rw [target68020]
    exact ⟨move68020, price24089⟩
  · unfold CheckedAddress
    rw [target68021]
    exact ⟨move68021, price24095⟩
  · unfold CheckedAddress
    rw [target68022]
    exact ⟨move68022, price24091⟩
  · unfold CheckedAddress
    rw [target68023]
    exact ⟨move68023, price24095⟩
  · unfold CheckedAddress
    rw [target68024]
    exact ⟨move68024, price24091⟩
  · unfold CheckedAddress
    rw [target68025]
    exact ⟨move68025, price24093⟩
  · unfold CheckedAddress
    rw [target68026]
    exact ⟨move68026, price24087⟩

end Levine.RankThreeLowCharts.Chart428
