import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106975 : moveTest 106975 = true := by kernel_check_true
private theorem target106975 : target (flat 106975) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106976 : moveTest 106976 = true := by kernel_check_true
private theorem target106976 : target (flat 106976) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106977 : moveTest 106977 = true := by kernel_check_true
private theorem target106977 : target (flat 106977) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106978 : moveTest 106978 = true := by kernel_check_true
private theorem target106978 : target (flat 106978) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106979 : moveTest 106979 = true := by kernel_check_true
private theorem target106979 : target (flat 106979) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106980 : moveTest 106980 = true := by kernel_check_true
private theorem target106980 : target (flat 106980) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106981 : moveTest 106981 = true := by kernel_check_true
private theorem target106981 : target (flat 106981) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106982 : moveTest 106982 = true := by kernel_check_true
private theorem target106982 : target (flat 106982) = 45339 := of_decide_eq_true (by kernel_check_true)

theorem moves46 (a : ℕ) (lo : 106975 ≤ a) (hi : a < 106983) :
    CheckedAddress a := by
  have choice : a = 106975 ∨ a = 106976 ∨ a = 106977 ∨ a = 106978 ∨ a = 106979 ∨ a = 106980 ∨ a = 106981 ∨ a = 106982 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106975]
    exact ⟨move106975, price45326⟩
  · unfold CheckedAddress
    rw [target106976]
    exact ⟨move106976, price45324⟩
  · unfold CheckedAddress
    rw [target106977]
    exact ⟨move106977, price45341⟩
  · unfold CheckedAddress
    rw [target106978]
    exact ⟨move106978, price45337⟩
  · unfold CheckedAddress
    rw [target106979]
    exact ⟨move106979, price45346⟩
  · unfold CheckedAddress
    rw [target106980]
    exact ⟨move106980, price45336⟩
  · unfold CheckedAddress
    rw [target106981]
    exact ⟨move106981, price45343⟩
  · unfold CheckedAddress
    rw [target106982]
    exact ⟨move106982, price45339⟩

end Levine.RankThreeLowCharts.Chart1037
