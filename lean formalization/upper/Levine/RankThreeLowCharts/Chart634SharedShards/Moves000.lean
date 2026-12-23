import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88591 : moveTest 88591 = true := by kernel_check_true
private theorem target88591 : target (flat 88591) = 36074 := of_decide_eq_true (by kernel_check_true)

private theorem move88592 : moveTest 88592 = true := by kernel_check_true
private theorem target88592 : target (flat 88592) = 36072 := of_decide_eq_true (by kernel_check_true)

private theorem move88593 : moveTest 88593 = true := by kernel_check_true
private theorem target88593 : target (flat 88593) = 36089 := of_decide_eq_true (by kernel_check_true)

private theorem move88594 : moveTest 88594 = true := by kernel_check_true
private theorem target88594 : target (flat 88594) = 36092 := of_decide_eq_true (by kernel_check_true)

private theorem move88595 : moveTest 88595 = true := by kernel_check_true
private theorem target88595 : target (flat 88595) = 36086 := of_decide_eq_true (by kernel_check_true)

private theorem move88596 : moveTest 88596 = true := by kernel_check_true
private theorem target88596 : target (flat 88596) = 36080 := of_decide_eq_true (by kernel_check_true)

private theorem move88597 : moveTest 88597 = true := by kernel_check_true
private theorem target88597 : target (flat 88597) = 36078 := of_decide_eq_true (by kernel_check_true)

private theorem move88598 : moveTest 88598 = true := by kernel_check_true
private theorem target88598 : target (flat 88598) = 36076 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 88591 ≤ a) (hi : a < 88599) :
    CheckedAddress a := by
  have choice : a = 88591 ∨ a = 88592 ∨ a = 88593 ∨ a = 88594 ∨ a = 88595 ∨ a = 88596 ∨ a = 88597 ∨ a = 88598 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88591]
    exact ⟨move88591, price36074⟩
  · unfold CheckedAddress
    rw [target88592]
    exact ⟨move88592, price36072⟩
  · unfold CheckedAddress
    rw [target88593]
    exact ⟨move88593, price36089⟩
  · unfold CheckedAddress
    rw [target88594]
    exact ⟨move88594, price36092⟩
  · unfold CheckedAddress
    rw [target88595]
    exact ⟨move88595, price36086⟩
  · unfold CheckedAddress
    rw [target88596]
    exact ⟨move88596, price36080⟩
  · unfold CheckedAddress
    rw [target88597]
    exact ⟨move88597, price36078⟩
  · unfold CheckedAddress
    rw [target88598]
    exact ⟨move88598, price36076⟩

end Levine.RankThreeLowCharts.Chart634
