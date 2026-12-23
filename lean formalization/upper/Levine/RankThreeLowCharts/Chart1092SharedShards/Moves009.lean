import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109069 : moveTest 109069 = true := by kernel_check_true
private theorem target109069 : target (flat 109069) = 45794 := of_decide_eq_true (by kernel_check_true)

private theorem move109070 : moveTest 109070 = true := by kernel_check_true
private theorem target109070 : target (flat 109070) = 45793 := of_decide_eq_true (by kernel_check_true)

private theorem move109071 : moveTest 109071 = true := by kernel_check_true
private theorem target109071 : target (flat 109071) = 45802 := of_decide_eq_true (by kernel_check_true)

private theorem move109072 : moveTest 109072 = true := by kernel_check_true
private theorem target109072 : target (flat 109072) = 45803 := of_decide_eq_true (by kernel_check_true)

private theorem move109073 : moveTest 109073 = true := by kernel_check_true
private theorem target109073 : target (flat 109073) = 45805 := of_decide_eq_true (by kernel_check_true)

private theorem move109074 : moveTest 109074 = true := by kernel_check_true
private theorem target109074 : target (flat 109074) = 45804 := of_decide_eq_true (by kernel_check_true)

private theorem move109075 : moveTest 109075 = true := by kernel_check_true
private theorem target109075 : target (flat 109075) = 45819 := of_decide_eq_true (by kernel_check_true)

private theorem move109076 : moveTest 109076 = true := by kernel_check_true
private theorem target109076 : target (flat 109076) = 45820 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 109069 ≤ a) (hi : a < 109077) :
    CheckedAddress a := by
  have choice : a = 109069 ∨ a = 109070 ∨ a = 109071 ∨ a = 109072 ∨ a = 109073 ∨ a = 109074 ∨ a = 109075 ∨ a = 109076 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109069]
    exact ⟨move109069, price45794⟩
  · unfold CheckedAddress
    rw [target109070]
    exact ⟨move109070, price45793⟩
  · unfold CheckedAddress
    rw [target109071]
    exact ⟨move109071, price45802⟩
  · unfold CheckedAddress
    rw [target109072]
    exact ⟨move109072, price45803⟩
  · unfold CheckedAddress
    rw [target109073]
    exact ⟨move109073, price45805⟩
  · unfold CheckedAddress
    rw [target109074]
    exact ⟨move109074, price45804⟩
  · unfold CheckedAddress
    rw [target109075]
    exact ⟨move109075, price45819⟩
  · unfold CheckedAddress
    rw [target109076]
    exact ⟨move109076, price45820⟩

end Levine.RankThreeLowCharts.Chart1092
