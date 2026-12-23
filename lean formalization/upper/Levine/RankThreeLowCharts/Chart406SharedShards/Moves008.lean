import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67422 : moveTest 67422 = true := by kernel_check_true
private theorem target67422 : target (flat 67422) = 23831 := of_decide_eq_true (by kernel_check_true)

private theorem move67423 : moveTest 67423 = true := by kernel_check_true
private theorem target67423 : target (flat 67423) = 23887 := of_decide_eq_true (by kernel_check_true)

private theorem move67424 : moveTest 67424 = true := by kernel_check_true
private theorem target67424 : target (flat 67424) = 23887 := of_decide_eq_true (by kernel_check_true)

private theorem move67425 : moveTest 67425 = true := by kernel_check_true
private theorem target67425 : target (flat 67425) = 23890 := of_decide_eq_true (by kernel_check_true)

private theorem move67426 : moveTest 67426 = true := by kernel_check_true
private theorem target67426 : target (flat 67426) = 23819 := of_decide_eq_true (by kernel_check_true)

private theorem move67427 : moveTest 67427 = true := by kernel_check_true
private theorem target67427 : target (flat 67427) = 23814 := of_decide_eq_true (by kernel_check_true)

private theorem move67428 : moveTest 67428 = true := by kernel_check_true
private theorem target67428 : target (flat 67428) = 23814 := of_decide_eq_true (by kernel_check_true)

private theorem move67429 : moveTest 67429 = true := by kernel_check_true
private theorem target67429 : target (flat 67429) = 23804 := of_decide_eq_true (by kernel_check_true)

private theorem move67430 : moveTest 67430 = true := by kernel_check_true
private theorem target67430 : target (flat 67430) = 23855 := of_decide_eq_true (by kernel_check_true)

private theorem move67431 : moveTest 67431 = true := by kernel_check_true
private theorem target67431 : target (flat 67431) = 23855 := of_decide_eq_true (by kernel_check_true)

private theorem move67432 : moveTest 67432 = true := by kernel_check_true
private theorem target67432 : target (flat 67432) = 23828 := of_decide_eq_true (by kernel_check_true)

private theorem move67433 : moveTest 67433 = true := by kernel_check_true
private theorem target67433 : target (flat 67433) = 23806 := of_decide_eq_true (by kernel_check_true)

private theorem move67434 : moveTest 67434 = true := by kernel_check_true
private theorem target67434 : target (flat 67434) = 23822 := of_decide_eq_true (by kernel_check_true)

private theorem move67435 : moveTest 67435 = true := by kernel_check_true
private theorem target67435 : target (flat 67435) = 23822 := of_decide_eq_true (by kernel_check_true)

private theorem move67436 : moveTest 67436 = true := by kernel_check_true
private theorem target67436 : target (flat 67436) = 23880 := of_decide_eq_true (by kernel_check_true)

private theorem move67437 : moveTest 67437 = true := by kernel_check_true
private theorem target67437 : target (flat 67437) = 23859 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 67422 ≤ a) (hi : a < 67438) :
    CheckedAddress a := by
  have choice : a = 67422 ∨ a = 67423 ∨ a = 67424 ∨ a = 67425 ∨ a = 67426 ∨ a = 67427 ∨ a = 67428 ∨ a = 67429 ∨ a = 67430 ∨ a = 67431 ∨ a = 67432 ∨ a = 67433 ∨ a = 67434 ∨ a = 67435 ∨ a = 67436 ∨ a = 67437 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67422]
    exact ⟨move67422, price23831⟩
  · unfold CheckedAddress
    rw [target67423]
    exact ⟨move67423, price23887⟩
  · unfold CheckedAddress
    rw [target67424]
    exact ⟨move67424, price23887⟩
  · unfold CheckedAddress
    rw [target67425]
    exact ⟨move67425, price23890⟩
  · unfold CheckedAddress
    rw [target67426]
    exact ⟨move67426, price23819⟩
  · unfold CheckedAddress
    rw [target67427]
    exact ⟨move67427, price23814⟩
  · unfold CheckedAddress
    rw [target67428]
    exact ⟨move67428, price23814⟩
  · unfold CheckedAddress
    rw [target67429]
    exact ⟨move67429, price23804⟩
  · unfold CheckedAddress
    rw [target67430]
    exact ⟨move67430, price23855⟩
  · unfold CheckedAddress
    rw [target67431]
    exact ⟨move67431, price23855⟩
  · unfold CheckedAddress
    rw [target67432]
    exact ⟨move67432, price23828⟩
  · unfold CheckedAddress
    rw [target67433]
    exact ⟨move67433, price23806⟩
  · unfold CheckedAddress
    rw [target67434]
    exact ⟨move67434, price23822⟩
  · unfold CheckedAddress
    rw [target67435]
    exact ⟨move67435, price23822⟩
  · unfold CheckedAddress
    rw [target67436]
    exact ⟨move67436, price23880⟩
  · unfold CheckedAddress
    rw [target67437]
    exact ⟨move67437, price23859⟩

end Levine.RankThreeLowCharts.Chart406
