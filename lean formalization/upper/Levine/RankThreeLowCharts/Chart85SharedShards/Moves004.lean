import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30879 : moveTest 30879 = true := by kernel_check_true
private theorem target30879 : target (flat 30879) = 9324 := of_decide_eq_true (by kernel_check_true)

private theorem move30880 : moveTest 30880 = true := by kernel_check_true
private theorem target30880 : target (flat 30880) = 9316 := of_decide_eq_true (by kernel_check_true)

private theorem move30881 : moveTest 30881 = true := by kernel_check_true
private theorem target30881 : target (flat 30881) = 9308 := of_decide_eq_true (by kernel_check_true)

private theorem move30882 : moveTest 30882 = true := by kernel_check_true
private theorem target30882 : target (flat 30882) = 9337 := of_decide_eq_true (by kernel_check_true)

private theorem move30883 : moveTest 30883 = true := by kernel_check_true
private theorem target30883 : target (flat 30883) = 9328 := of_decide_eq_true (by kernel_check_true)

private theorem move30884 : moveTest 30884 = true := by kernel_check_true
private theorem target30884 : target (flat 30884) = 9333 := of_decide_eq_true (by kernel_check_true)

private theorem move30885 : moveTest 30885 = true := by kernel_check_true
private theorem target30885 : target (flat 30885) = 9315 := of_decide_eq_true (by kernel_check_true)

private theorem move30886 : moveTest 30886 = true := by kernel_check_true
private theorem target30886 : target (flat 30886) = 9319 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 30879 ≤ a) (hi : a < 30887) :
    CheckedAddress a := by
  have choice : a = 30879 ∨ a = 30880 ∨ a = 30881 ∨ a = 30882 ∨ a = 30883 ∨ a = 30884 ∨ a = 30885 ∨ a = 30886 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30879]
    exact ⟨move30879, price9324⟩
  · unfold CheckedAddress
    rw [target30880]
    exact ⟨move30880, price9316⟩
  · unfold CheckedAddress
    rw [target30881]
    exact ⟨move30881, price9308⟩
  · unfold CheckedAddress
    rw [target30882]
    exact ⟨move30882, price9337⟩
  · unfold CheckedAddress
    rw [target30883]
    exact ⟨move30883, price9328⟩
  · unfold CheckedAddress
    rw [target30884]
    exact ⟨move30884, price9333⟩
  · unfold CheckedAddress
    rw [target30885]
    exact ⟨move30885, price9315⟩
  · unfold CheckedAddress
    rw [target30886]
    exact ⟨move30886, price9319⟩

end Levine.RankThreeLowCharts.Chart85
