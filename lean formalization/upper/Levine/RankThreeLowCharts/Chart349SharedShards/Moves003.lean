import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62238 : moveTest 62238 = true := by kernel_check_true
private theorem target62238 : target (flat 62238) = 21118 := of_decide_eq_true (by kernel_check_true)

private theorem move62239 : moveTest 62239 = true := by kernel_check_true
private theorem target62239 : target (flat 62239) = 21118 := of_decide_eq_true (by kernel_check_true)

private theorem move62240 : moveTest 62240 = true := by kernel_check_true
private theorem target62240 : target (flat 62240) = 21093 := of_decide_eq_true (by kernel_check_true)

private theorem move62241 : moveTest 62241 = true := by kernel_check_true
private theorem target62241 : target (flat 62241) = 21093 := of_decide_eq_true (by kernel_check_true)

private theorem move62242 : moveTest 62242 = true := by kernel_check_true
private theorem target62242 : target (flat 62242) = 21112 := of_decide_eq_true (by kernel_check_true)

private theorem move62243 : moveTest 62243 = true := by kernel_check_true
private theorem target62243 : target (flat 62243) = 21112 := of_decide_eq_true (by kernel_check_true)

private theorem move62244 : moveTest 62244 = true := by kernel_check_true
private theorem target62244 : target (flat 62244) = 21109 := of_decide_eq_true (by kernel_check_true)

private theorem move62245 : moveTest 62245 = true := by kernel_check_true
private theorem target62245 : target (flat 62245) = 21109 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 62238 ≤ a) (hi : a < 62246) :
    CheckedAddress a := by
  have choice : a = 62238 ∨ a = 62239 ∨ a = 62240 ∨ a = 62241 ∨ a = 62242 ∨ a = 62243 ∨ a = 62244 ∨ a = 62245 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62238]
    exact ⟨move62238, price21118⟩
  · unfold CheckedAddress
    rw [target62239]
    exact ⟨move62239, price21118⟩
  · unfold CheckedAddress
    rw [target62240]
    exact ⟨move62240, price21093⟩
  · unfold CheckedAddress
    rw [target62241]
    exact ⟨move62241, price21093⟩
  · unfold CheckedAddress
    rw [target62242]
    exact ⟨move62242, price21112⟩
  · unfold CheckedAddress
    rw [target62243]
    exact ⟨move62243, price21112⟩
  · unfold CheckedAddress
    rw [target62244]
    exact ⟨move62244, price21109⟩
  · unfold CheckedAddress
    rw [target62245]
    exact ⟨move62245, price21109⟩

end Levine.RankThreeLowCharts.Chart349
