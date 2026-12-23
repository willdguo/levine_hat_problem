import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115059 : moveTest 115059 = true := by kernel_check_true
private theorem target115059 : target (flat 115059) = 50193 := of_decide_eq_true (by kernel_check_true)

private theorem move115060 : moveTest 115060 = true := by kernel_check_true
private theorem target115060 : target (flat 115060) = 50189 := of_decide_eq_true (by kernel_check_true)

private theorem move115061 : moveTest 115061 = true := by kernel_check_true
private theorem target115061 : target (flat 115061) = 50191 := of_decide_eq_true (by kernel_check_true)

private theorem move115062 : moveTest 115062 = true := by kernel_check_true
private theorem target115062 : target (flat 115062) = 50192 := of_decide_eq_true (by kernel_check_true)

private theorem move115063 : moveTest 115063 = true := by kernel_check_true
private theorem target115063 : target (flat 115063) = 50175 := of_decide_eq_true (by kernel_check_true)

private theorem move115064 : moveTest 115064 = true := by kernel_check_true
private theorem target115064 : target (flat 115064) = 50190 := of_decide_eq_true (by kernel_check_true)

private theorem move115065 : moveTest 115065 = true := by kernel_check_true
private theorem target115065 : target (flat 115065) = 50215 := of_decide_eq_true (by kernel_check_true)

private theorem move115066 : moveTest 115066 = true := by kernel_check_true
private theorem target115066 : target (flat 115066) = 50215 := of_decide_eq_true (by kernel_check_true)

private theorem move115067 : moveTest 115067 = true := by kernel_check_true
private theorem target115067 : target (flat 115067) = 50214 := of_decide_eq_true (by kernel_check_true)

private theorem move115068 : moveTest 115068 = true := by kernel_check_true
private theorem target115068 : target (flat 115068) = 50214 := of_decide_eq_true (by kernel_check_true)

private theorem move115069 : moveTest 115069 = true := by kernel_check_true
private theorem target115069 : target (flat 115069) = 50128 := of_decide_eq_true (by kernel_check_true)

private theorem move115070 : moveTest 115070 = true := by kernel_check_true
private theorem target115070 : target (flat 115070) = 50173 := of_decide_eq_true (by kernel_check_true)

private theorem move115071 : moveTest 115071 = true := by kernel_check_true
private theorem target115071 : target (flat 115071) = 50127 := of_decide_eq_true (by kernel_check_true)

private theorem move115072 : moveTest 115072 = true := by kernel_check_true
private theorem target115072 : target (flat 115072) = 50127 := of_decide_eq_true (by kernel_check_true)

private theorem move115073 : moveTest 115073 = true := by kernel_check_true
private theorem target115073 : target (flat 115073) = 50128 := of_decide_eq_true (by kernel_check_true)

private theorem move115074 : moveTest 115074 = true := by kernel_check_true
private theorem target115074 : target (flat 115074) = 50173 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 115059 ≤ a) (hi : a < 115075) :
    CheckedAddress a := by
  have choice : a = 115059 ∨ a = 115060 ∨ a = 115061 ∨ a = 115062 ∨ a = 115063 ∨ a = 115064 ∨ a = 115065 ∨ a = 115066 ∨ a = 115067 ∨ a = 115068 ∨ a = 115069 ∨ a = 115070 ∨ a = 115071 ∨ a = 115072 ∨ a = 115073 ∨ a = 115074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115059]
    exact ⟨move115059, price50193⟩
  · unfold CheckedAddress
    rw [target115060]
    exact ⟨move115060, price50189⟩
  · unfold CheckedAddress
    rw [target115061]
    exact ⟨move115061, price50191⟩
  · unfold CheckedAddress
    rw [target115062]
    exact ⟨move115062, price50192⟩
  · unfold CheckedAddress
    rw [target115063]
    exact ⟨move115063, price50175⟩
  · unfold CheckedAddress
    rw [target115064]
    exact ⟨move115064, price50190⟩
  · unfold CheckedAddress
    rw [target115065]
    exact ⟨move115065, price50215⟩
  · unfold CheckedAddress
    rw [target115066]
    exact ⟨move115066, price50215⟩
  · unfold CheckedAddress
    rw [target115067]
    exact ⟨move115067, price50214⟩
  · unfold CheckedAddress
    rw [target115068]
    exact ⟨move115068, price50214⟩
  · unfold CheckedAddress
    rw [target115069]
    exact ⟨move115069, price50128⟩
  · unfold CheckedAddress
    rw [target115070]
    exact ⟨move115070, price50173⟩
  · unfold CheckedAddress
    rw [target115071]
    exact ⟨move115071, price50127⟩
  · unfold CheckedAddress
    rw [target115072]
    exact ⟨move115072, price50127⟩
  · unfold CheckedAddress
    rw [target115073]
    exact ⟨move115073, price50128⟩
  · unfold CheckedAddress
    rw [target115074]
    exact ⟨move115074, price50173⟩

end Levine.RankThreeLowCharts.Chart1472
