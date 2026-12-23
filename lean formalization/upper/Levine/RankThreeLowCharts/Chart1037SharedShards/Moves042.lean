import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106943 : moveTest 106943 = true := by kernel_check_true
private theorem target106943 : target (flat 106943) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106944 : moveTest 106944 = true := by kernel_check_true
private theorem target106944 : target (flat 106944) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106945 : moveTest 106945 = true := by kernel_check_true
private theorem target106945 : target (flat 106945) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106946 : moveTest 106946 = true := by kernel_check_true
private theorem target106946 : target (flat 106946) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106947 : moveTest 106947 = true := by kernel_check_true
private theorem target106947 : target (flat 106947) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106948 : moveTest 106948 = true := by kernel_check_true
private theorem target106948 : target (flat 106948) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106949 : moveTest 106949 = true := by kernel_check_true
private theorem target106949 : target (flat 106949) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106950 : moveTest 106950 = true := by kernel_check_true
private theorem target106950 : target (flat 106950) = 45327 := of_decide_eq_true (by kernel_check_true)

theorem moves42 (a : ℕ) (lo : 106943 ≤ a) (hi : a < 106951) :
    CheckedAddress a := by
  have choice : a = 106943 ∨ a = 106944 ∨ a = 106945 ∨ a = 106946 ∨ a = 106947 ∨ a = 106948 ∨ a = 106949 ∨ a = 106950 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106943]
    exact ⟨move106943, price45338⟩
  · unfold CheckedAddress
    rw [target106944]
    exact ⟨move106944, price45325⟩
  · unfold CheckedAddress
    rw [target106945]
    exact ⟨move106945, price45328⟩
  · unfold CheckedAddress
    rw [target106946]
    exact ⟨move106946, price45342⟩
  · unfold CheckedAddress
    rw [target106947]
    exact ⟨move106947, price45349⟩
  · unfold CheckedAddress
    rw [target106948]
    exact ⟨move106948, price45329⟩
  · unfold CheckedAddress
    rw [target106949]
    exact ⟨move106949, price45345⟩
  · unfold CheckedAddress
    rw [target106950]
    exact ⟨move106950, price45327⟩

end Levine.RankThreeLowCharts.Chart1037
