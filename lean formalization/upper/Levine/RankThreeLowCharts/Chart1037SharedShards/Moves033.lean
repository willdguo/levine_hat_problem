import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106871 : moveTest 106871 = true := by kernel_check_true
private theorem target106871 : target (flat 106871) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106872 : moveTest 106872 = true := by kernel_check_true
private theorem target106872 : target (flat 106872) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106873 : moveTest 106873 = true := by kernel_check_true
private theorem target106873 : target (flat 106873) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106874 : moveTest 106874 = true := by kernel_check_true
private theorem target106874 : target (flat 106874) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106875 : moveTest 106875 = true := by kernel_check_true
private theorem target106875 : target (flat 106875) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106876 : moveTest 106876 = true := by kernel_check_true
private theorem target106876 : target (flat 106876) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106877 : moveTest 106877 = true := by kernel_check_true
private theorem target106877 : target (flat 106877) = 45334 := of_decide_eq_true (by kernel_check_true)

private theorem move106878 : moveTest 106878 = true := by kernel_check_true
private theorem target106878 : target (flat 106878) = 45346 := of_decide_eq_true (by kernel_check_true)

theorem moves33 (a : ℕ) (lo : 106871 ≤ a) (hi : a < 106879) :
    CheckedAddress a := by
  have choice : a = 106871 ∨ a = 106872 ∨ a = 106873 ∨ a = 106874 ∨ a = 106875 ∨ a = 106876 ∨ a = 106877 ∨ a = 106878 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106871]
    exact ⟨move106871, price45350⟩
  · unfold CheckedAddress
    rw [target106872]
    exact ⟨move106872, price45326⟩
  · unfold CheckedAddress
    rw [target106873]
    exact ⟨move106873, price45324⟩
  · unfold CheckedAddress
    rw [target106874]
    exact ⟨move106874, price45341⟩
  · unfold CheckedAddress
    rw [target106875]
    exact ⟨move106875, price45337⟩
  · unfold CheckedAddress
    rw [target106876]
    exact ⟨move106876, price45343⟩
  · unfold CheckedAddress
    rw [target106877]
    exact ⟨move106877, price45334⟩
  · unfold CheckedAddress
    rw [target106878]
    exact ⟨move106878, price45346⟩

end Levine.RankThreeLowCharts.Chart1037
