import Levine.RankThreeLowCharts.Chart521SharedShards.Input
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart521SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart521
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move82368 : moveTest 82368 = true := by kernel_check_true
private theorem target82368 : target (flat 82368) = 31632 := of_decide_eq_true (by kernel_check_true)

private theorem move82369 : moveTest 82369 = true := by kernel_check_true
private theorem target82369 : target (flat 82369) = 31608 := of_decide_eq_true (by kernel_check_true)

private theorem move82370 : moveTest 82370 = true := by kernel_check_true
private theorem target82370 : target (flat 82370) = 31618 := of_decide_eq_true (by kernel_check_true)

private theorem move82371 : moveTest 82371 = true := by kernel_check_true
private theorem target82371 : target (flat 82371) = 31616 := of_decide_eq_true (by kernel_check_true)

private theorem move82372 : moveTest 82372 = true := by kernel_check_true
private theorem target82372 : target (flat 82372) = 31638 := of_decide_eq_true (by kernel_check_true)

private theorem move82373 : moveTest 82373 = true := by kernel_check_true
private theorem target82373 : target (flat 82373) = 31627 := of_decide_eq_true (by kernel_check_true)

private theorem move82374 : moveTest 82374 = true := by kernel_check_true
private theorem target82374 : target (flat 82374) = 31623 := of_decide_eq_true (by kernel_check_true)

private theorem move82375 : moveTest 82375 = true := by kernel_check_true
private theorem target82375 : target (flat 82375) = 31634 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 82368 ≤ a) (hi : a < 82376) :
    CheckedAddress a := by
  have choice : a = 82368 ∨ a = 82369 ∨ a = 82370 ∨ a = 82371 ∨ a = 82372 ∨ a = 82373 ∨ a = 82374 ∨ a = 82375 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target82368]
    exact ⟨move82368, price31632⟩
  · unfold CheckedAddress
    rw [target82369]
    exact ⟨move82369, price31608⟩
  · unfold CheckedAddress
    rw [target82370]
    exact ⟨move82370, price31618⟩
  · unfold CheckedAddress
    rw [target82371]
    exact ⟨move82371, price31616⟩
  · unfold CheckedAddress
    rw [target82372]
    exact ⟨move82372, price31638⟩
  · unfold CheckedAddress
    rw [target82373]
    exact ⟨move82373, price31627⟩
  · unfold CheckedAddress
    rw [target82374]
    exact ⟨move82374, price31623⟩
  · unfold CheckedAddress
    rw [target82375]
    exact ⟨move82375, price31634⟩

end Levine.RankThreeLowCharts.Chart521
