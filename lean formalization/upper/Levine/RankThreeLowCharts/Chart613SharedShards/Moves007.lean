import Levine.RankThreeLowCharts.Chart613SharedShards.Input
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart613SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart613
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86442 : moveTest 86442 = true := by kernel_check_true
private theorem target86442 : target (flat 86442) = 35046 := of_decide_eq_true (by kernel_check_true)

private theorem move86443 : moveTest 86443 = true := by kernel_check_true
private theorem target86443 : target (flat 86443) = 35075 := of_decide_eq_true (by kernel_check_true)

private theorem move86444 : moveTest 86444 = true := by kernel_check_true
private theorem target86444 : target (flat 86444) = 35045 := of_decide_eq_true (by kernel_check_true)

private theorem move86445 : moveTest 86445 = true := by kernel_check_true
private theorem target86445 : target (flat 86445) = 35074 := of_decide_eq_true (by kernel_check_true)

private theorem move86446 : moveTest 86446 = true := by kernel_check_true
private theorem target86446 : target (flat 86446) = 35055 := of_decide_eq_true (by kernel_check_true)

private theorem move86447 : moveTest 86447 = true := by kernel_check_true
private theorem target86447 : target (flat 86447) = 35071 := of_decide_eq_true (by kernel_check_true)

private theorem move86448 : moveTest 86448 = true := by kernel_check_true
private theorem target86448 : target (flat 86448) = 35081 := of_decide_eq_true (by kernel_check_true)

private theorem move86449 : moveTest 86449 = true := by kernel_check_true
private theorem target86449 : target (flat 86449) = 35078 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 86442 ≤ a) (hi : a < 86450) :
    CheckedAddress a := by
  have choice : a = 86442 ∨ a = 86443 ∨ a = 86444 ∨ a = 86445 ∨ a = 86446 ∨ a = 86447 ∨ a = 86448 ∨ a = 86449 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86442]
    exact ⟨move86442, price35046⟩
  · unfold CheckedAddress
    rw [target86443]
    exact ⟨move86443, price35075⟩
  · unfold CheckedAddress
    rw [target86444]
    exact ⟨move86444, price35045⟩
  · unfold CheckedAddress
    rw [target86445]
    exact ⟨move86445, price35074⟩
  · unfold CheckedAddress
    rw [target86446]
    exact ⟨move86446, price35055⟩
  · unfold CheckedAddress
    rw [target86447]
    exact ⟨move86447, price35071⟩
  · unfold CheckedAddress
    rw [target86448]
    exact ⟨move86448, price35081⟩
  · unfold CheckedAddress
    rw [target86449]
    exact ⟨move86449, price35078⟩

end Levine.RankThreeLowCharts.Chart613
