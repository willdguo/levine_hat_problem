import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86394 : moveTest 86394 = true := by kernel_check_true
private theorem target86394 : target (flat 86394) = 35059 := of_decide_eq_true (by kernel_check_true)

private theorem move86395 : moveTest 86395 = true := by kernel_check_true
private theorem target86395 : target (flat 86395) = 35071 := of_decide_eq_true (by kernel_check_true)

private theorem move86396 : moveTest 86396 = true := by kernel_check_true
private theorem target86396 : target (flat 86396) = 35072 := of_decide_eq_true (by kernel_check_true)

private theorem move86397 : moveTest 86397 = true := by kernel_check_true
private theorem target86397 : target (flat 86397) = 35055 := of_decide_eq_true (by kernel_check_true)

private theorem move86398 : moveTest 86398 = true := by kernel_check_true
private theorem target86398 : target (flat 86398) = 35041 := of_decide_eq_true (by kernel_check_true)

private theorem move86399 : moveTest 86399 = true := by kernel_check_true
private theorem target86399 : target (flat 86399) = 35058 := of_decide_eq_true (by kernel_check_true)

private theorem move86400 : moveTest 86400 = true := by kernel_check_true
private theorem target86400 : target (flat 86400) = 35044 := of_decide_eq_true (by kernel_check_true)

private theorem move86401 : moveTest 86401 = true := by kernel_check_true
private theorem target86401 : target (flat 86401) = 35063 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 86394 ≤ a) (hi : a < 86402) :
    CheckedAddress a := by
  have choice : a = 86394 ∨ a = 86395 ∨ a = 86396 ∨ a = 86397 ∨ a = 86398 ∨ a = 86399 ∨ a = 86400 ∨ a = 86401 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86394]
    exact ⟨move86394, price35059⟩
  · unfold CheckedAddress
    rw [target86395]
    exact ⟨move86395, price35071⟩
  · unfold CheckedAddress
    rw [target86396]
    exact ⟨move86396, price35072⟩
  · unfold CheckedAddress
    rw [target86397]
    exact ⟨move86397, price35055⟩
  · unfold CheckedAddress
    rw [target86398]
    exact ⟨move86398, price35041⟩
  · unfold CheckedAddress
    rw [target86399]
    exact ⟨move86399, price35058⟩
  · unfold CheckedAddress
    rw [target86400]
    exact ⟨move86400, price35044⟩
  · unfold CheckedAddress
    rw [target86401]
    exact ⟨move86401, price35063⟩

end Levine.RankThreeLowCharts.Chart613
