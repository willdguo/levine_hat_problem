import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67995 : moveTest 67995 = true := by kernel_check_true
private theorem target67995 : target (flat 67995) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move67996 : moveTest 67996 = true := by kernel_check_true
private theorem target67996 : target (flat 67996) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move67997 : moveTest 67997 = true := by kernel_check_true
private theorem target67997 : target (flat 67997) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move67998 : moveTest 67998 = true := by kernel_check_true
private theorem target67998 : target (flat 67998) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move67999 : moveTest 67999 = true := by kernel_check_true
private theorem target67999 : target (flat 67999) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68000 : moveTest 68000 = true := by kernel_check_true
private theorem target68000 : target (flat 68000) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68001 : moveTest 68001 = true := by kernel_check_true
private theorem target68001 : target (flat 68001) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68002 : moveTest 68002 = true := by kernel_check_true
private theorem target68002 : target (flat 68002) = 24087 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 67995 ≤ a) (hi : a < 68003) :
    CheckedAddress a := by
  have choice : a = 67995 ∨ a = 67996 ∨ a = 67997 ∨ a = 67998 ∨ a = 67999 ∨ a = 68000 ∨ a = 68001 ∨ a = 68002 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67995]
    exact ⟨move67995, price24087⟩
  · unfold CheckedAddress
    rw [target67996]
    exact ⟨move67996, price24093⟩
  · unfold CheckedAddress
    rw [target67997]
    exact ⟨move67997, price24090⟩
  · unfold CheckedAddress
    rw [target67998]
    exact ⟨move67998, price24093⟩
  · unfold CheckedAddress
    rw [target67999]
    exact ⟨move67999, price24087⟩
  · unfold CheckedAddress
    rw [target68000]
    exact ⟨move68000, price24087⟩
  · unfold CheckedAddress
    rw [target68001]
    exact ⟨move68001, price24090⟩
  · unfold CheckedAddress
    rw [target68002]
    exact ⟨move68002, price24087⟩

end Levine.RankThreeLowCharts.Chart428
