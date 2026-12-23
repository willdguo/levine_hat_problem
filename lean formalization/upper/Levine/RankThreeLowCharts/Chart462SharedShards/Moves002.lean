import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74187 : moveTest 74187 = true := by kernel_check_true
private theorem target74187 : target (flat 74187) = 27715 := of_decide_eq_true (by kernel_check_true)

private theorem move74188 : moveTest 74188 = true := by kernel_check_true
private theorem target74188 : target (flat 74188) = 27711 := of_decide_eq_true (by kernel_check_true)

private theorem move74189 : moveTest 74189 = true := by kernel_check_true
private theorem target74189 : target (flat 74189) = 27740 := of_decide_eq_true (by kernel_check_true)

private theorem move74190 : moveTest 74190 = true := by kernel_check_true
private theorem target74190 : target (flat 74190) = 27733 := of_decide_eq_true (by kernel_check_true)

private theorem move74191 : moveTest 74191 = true := by kernel_check_true
private theorem target74191 : target (flat 74191) = 27727 := of_decide_eq_true (by kernel_check_true)

private theorem move74192 : moveTest 74192 = true := by kernel_check_true
private theorem target74192 : target (flat 74192) = 27731 := of_decide_eq_true (by kernel_check_true)

private theorem move74193 : moveTest 74193 = true := by kernel_check_true
private theorem target74193 : target (flat 74193) = 27708 := of_decide_eq_true (by kernel_check_true)

private theorem move74194 : moveTest 74194 = true := by kernel_check_true
private theorem target74194 : target (flat 74194) = 27737 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 74187 ≤ a) (hi : a < 74195) :
    CheckedAddress a := by
  have choice : a = 74187 ∨ a = 74188 ∨ a = 74189 ∨ a = 74190 ∨ a = 74191 ∨ a = 74192 ∨ a = 74193 ∨ a = 74194 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74187]
    exact ⟨move74187, price27715⟩
  · unfold CheckedAddress
    rw [target74188]
    exact ⟨move74188, price27711⟩
  · unfold CheckedAddress
    rw [target74189]
    exact ⟨move74189, price27740⟩
  · unfold CheckedAddress
    rw [target74190]
    exact ⟨move74190, price27733⟩
  · unfold CheckedAddress
    rw [target74191]
    exact ⟨move74191, price27727⟩
  · unfold CheckedAddress
    rw [target74192]
    exact ⟨move74192, price27731⟩
  · unfold CheckedAddress
    rw [target74193]
    exact ⟨move74193, price27708⟩
  · unfold CheckedAddress
    rw [target74194]
    exact ⟨move74194, price27737⟩

end Levine.RankThreeLowCharts.Chart462
