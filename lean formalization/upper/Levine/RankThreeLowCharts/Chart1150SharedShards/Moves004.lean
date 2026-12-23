import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109926 : moveTest 109926 = true := by kernel_check_true
private theorem target109926 : target (flat 109926) = 46345 := of_decide_eq_true (by kernel_check_true)

private theorem move109927 : moveTest 109927 = true := by kernel_check_true
private theorem target109927 : target (flat 109927) = 46385 := of_decide_eq_true (by kernel_check_true)

private theorem move109928 : moveTest 109928 = true := by kernel_check_true
private theorem target109928 : target (flat 109928) = 46388 := of_decide_eq_true (by kernel_check_true)

private theorem move109929 : moveTest 109929 = true := by kernel_check_true
private theorem target109929 : target (flat 109929) = 46386 := of_decide_eq_true (by kernel_check_true)

private theorem move109930 : moveTest 109930 = true := by kernel_check_true
private theorem target109930 : target (flat 109930) = 46342 := of_decide_eq_true (by kernel_check_true)

private theorem move109931 : moveTest 109931 = true := by kernel_check_true
private theorem target109931 : target (flat 109931) = 46376 := of_decide_eq_true (by kernel_check_true)

private theorem move109932 : moveTest 109932 = true := by kernel_check_true
private theorem target109932 : target (flat 109932) = 46377 := of_decide_eq_true (by kernel_check_true)

private theorem move109933 : moveTest 109933 = true := by kernel_check_true
private theorem target109933 : target (flat 109933) = 46389 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 109926 ≤ a) (hi : a < 109934) :
    CheckedAddress a := by
  have choice : a = 109926 ∨ a = 109927 ∨ a = 109928 ∨ a = 109929 ∨ a = 109930 ∨ a = 109931 ∨ a = 109932 ∨ a = 109933 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109926]
    exact ⟨move109926, price46345⟩
  · unfold CheckedAddress
    rw [target109927]
    exact ⟨move109927, price46385⟩
  · unfold CheckedAddress
    rw [target109928]
    exact ⟨move109928, price46388⟩
  · unfold CheckedAddress
    rw [target109929]
    exact ⟨move109929, price46386⟩
  · unfold CheckedAddress
    rw [target109930]
    exact ⟨move109930, price46342⟩
  · unfold CheckedAddress
    rw [target109931]
    exact ⟨move109931, price46376⟩
  · unfold CheckedAddress
    rw [target109932]
    exact ⟨move109932, price46377⟩
  · unfold CheckedAddress
    rw [target109933]
    exact ⟨move109933, price46389⟩

end Levine.RankThreeLowCharts.Chart1150
