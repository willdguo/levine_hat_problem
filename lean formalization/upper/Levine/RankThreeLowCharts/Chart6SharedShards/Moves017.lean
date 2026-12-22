import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11190 : moveTest 11190 = true := by kernel_check_true
private theorem target11190 : target (flat 11190) = 1321 := of_decide_eq_true (by kernel_check_true)

private theorem move11191 : moveTest 11191 = true := by kernel_check_true
private theorem target11191 : target (flat 11191) = 1334 := of_decide_eq_true (by kernel_check_true)

private theorem move11192 : moveTest 11192 = true := by kernel_check_true
private theorem target11192 : target (flat 11192) = 1326 := of_decide_eq_true (by kernel_check_true)

private theorem move11193 : moveTest 11193 = true := by kernel_check_true
private theorem target11193 : target (flat 11193) = 1339 := of_decide_eq_true (by kernel_check_true)

private theorem move11194 : moveTest 11194 = true := by kernel_check_true
private theorem target11194 : target (flat 11194) = 1333 := of_decide_eq_true (by kernel_check_true)

private theorem move11195 : moveTest 11195 = true := by kernel_check_true
private theorem target11195 : target (flat 11195) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11196 : moveTest 11196 = true := by kernel_check_true
private theorem target11196 : target (flat 11196) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11197 : moveTest 11197 = true := by kernel_check_true
private theorem target11197 : target (flat 11197) = 1321 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 11190 ≤ a) (hi : a < 11198) :
    CheckedAddress a := by
  have choice : a = 11190 ∨ a = 11191 ∨ a = 11192 ∨ a = 11193 ∨ a = 11194 ∨ a = 11195 ∨ a = 11196 ∨ a = 11197 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11190]
    exact ⟨move11190, price1321⟩
  · unfold CheckedAddress
    rw [target11191]
    exact ⟨move11191, price1334⟩
  · unfold CheckedAddress
    rw [target11192]
    exact ⟨move11192, price1326⟩
  · unfold CheckedAddress
    rw [target11193]
    exact ⟨move11193, price1339⟩
  · unfold CheckedAddress
    rw [target11194]
    exact ⟨move11194, price1333⟩
  · unfold CheckedAddress
    rw [target11195]
    exact ⟨move11195, price1327⟩
  · unfold CheckedAddress
    rw [target11196]
    exact ⟨move11196, price1340⟩
  · unfold CheckedAddress
    rw [target11197]
    exact ⟨move11197, price1321⟩

end Levine.RankThreeLowCharts.Chart6
