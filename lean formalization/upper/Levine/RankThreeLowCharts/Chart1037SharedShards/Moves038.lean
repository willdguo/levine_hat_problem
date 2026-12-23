import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106911 : moveTest 106911 = true := by kernel_check_true
private theorem target106911 : target (flat 106911) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106912 : moveTest 106912 = true := by kernel_check_true
private theorem target106912 : target (flat 106912) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106913 : moveTest 106913 = true := by kernel_check_true
private theorem target106913 : target (flat 106913) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106914 : moveTest 106914 = true := by kernel_check_true
private theorem target106914 : target (flat 106914) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106915 : moveTest 106915 = true := by kernel_check_true
private theorem target106915 : target (flat 106915) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106916 : moveTest 106916 = true := by kernel_check_true
private theorem target106916 : target (flat 106916) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106917 : moveTest 106917 = true := by kernel_check_true
private theorem target106917 : target (flat 106917) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106918 : moveTest 106918 = true := by kernel_check_true
private theorem target106918 : target (flat 106918) = 45326 := of_decide_eq_true (by kernel_check_true)

theorem moves38 (a : ℕ) (lo : 106911 ≤ a) (hi : a < 106919) :
    CheckedAddress a := by
  have choice : a = 106911 ∨ a = 106912 ∨ a = 106913 ∨ a = 106914 ∨ a = 106915 ∨ a = 106916 ∨ a = 106917 ∨ a = 106918 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106911]
    exact ⟨move106911, price45328⟩
  · unfold CheckedAddress
    rw [target106912]
    exact ⟨move106912, price45331⟩
  · unfold CheckedAddress
    rw [target106913]
    exact ⟨move106913, price45347⟩
  · unfold CheckedAddress
    rw [target106914]
    exact ⟨move106914, price45343⟩
  · unfold CheckedAddress
    rw [target106915]
    exact ⟨move106915, price45345⟩
  · unfold CheckedAddress
    rw [target106916]
    exact ⟨move106916, price45338⟩
  · unfold CheckedAddress
    rw [target106917]
    exact ⟨move106917, price45326⟩
  · unfold CheckedAddress
    rw [target106918]
    exact ⟨move106918, price45326⟩

end Levine.RankThreeLowCharts.Chart1037
