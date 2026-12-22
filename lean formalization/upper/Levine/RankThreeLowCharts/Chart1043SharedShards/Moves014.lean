import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107155 : moveTest 107155 = true := by kernel_check_true
private theorem target107155 : target (flat 107155) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107156 : moveTest 107156 = true := by kernel_check_true
private theorem target107156 : target (flat 107156) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107157 : moveTest 107157 = true := by kernel_check_true
private theorem target107157 : target (flat 107157) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107158 : moveTest 107158 = true := by kernel_check_true
private theorem target107158 : target (flat 107158) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107159 : moveTest 107159 = true := by kernel_check_true
private theorem target107159 : target (flat 107159) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107160 : moveTest 107160 = true := by kernel_check_true
private theorem target107160 : target (flat 107160) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107161 : moveTest 107161 = true := by kernel_check_true
private theorem target107161 : target (flat 107161) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107162 : moveTest 107162 = true := by kernel_check_true
private theorem target107162 : target (flat 107162) = 45367 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 107155 ≤ a) (hi : a < 107163) :
    CheckedAddress a := by
  have choice : a = 107155 ∨ a = 107156 ∨ a = 107157 ∨ a = 107158 ∨ a = 107159 ∨ a = 107160 ∨ a = 107161 ∨ a = 107162 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107155]
    exact ⟨move107155, price45370⟩
  · unfold CheckedAddress
    rw [target107156]
    exact ⟨move107156, price45363⟩
  · unfold CheckedAddress
    rw [target107157]
    exact ⟨move107157, price45364⟩
  · unfold CheckedAddress
    rw [target107158]
    exact ⟨move107158, price45368⟩
  · unfold CheckedAddress
    rw [target107159]
    exact ⟨move107159, price45366⟩
  · unfold CheckedAddress
    rw [target107160]
    exact ⟨move107160, price45369⟩
  · unfold CheckedAddress
    rw [target107161]
    exact ⟨move107161, price45370⟩
  · unfold CheckedAddress
    rw [target107162]
    exact ⟨move107162, price45367⟩

end Levine.RankThreeLowCharts.Chart1043
