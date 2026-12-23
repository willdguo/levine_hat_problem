import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66206 : moveTest 66206 = true := by kernel_check_true
private theorem target66206 : target (flat 66206) = 23178 := of_decide_eq_true (by kernel_check_true)

private theorem move66207 : moveTest 66207 = true := by kernel_check_true
private theorem target66207 : target (flat 66207) = 23176 := of_decide_eq_true (by kernel_check_true)

private theorem move66208 : moveTest 66208 = true := by kernel_check_true
private theorem target66208 : target (flat 66208) = 23153 := of_decide_eq_true (by kernel_check_true)

private theorem move66209 : moveTest 66209 = true := by kernel_check_true
private theorem target66209 : target (flat 66209) = 23183 := of_decide_eq_true (by kernel_check_true)

private theorem move66210 : moveTest 66210 = true := by kernel_check_true
private theorem target66210 : target (flat 66210) = 23203 := of_decide_eq_true (by kernel_check_true)

private theorem move66211 : moveTest 66211 = true := by kernel_check_true
private theorem target66211 : target (flat 66211) = 23145 := of_decide_eq_true (by kernel_check_true)

private theorem move66212 : moveTest 66212 = true := by kernel_check_true
private theorem target66212 : target (flat 66212) = 23228 := of_decide_eq_true (by kernel_check_true)

private theorem move66213 : moveTest 66213 = true := by kernel_check_true
private theorem target66213 : target (flat 66213) = 23163 := of_decide_eq_true (by kernel_check_true)

private theorem move66214 : moveTest 66214 = true := by kernel_check_true
private theorem target66214 : target (flat 66214) = 23191 := of_decide_eq_true (by kernel_check_true)

private theorem move66215 : moveTest 66215 = true := by kernel_check_true
private theorem target66215 : target (flat 66215) = 23213 := of_decide_eq_true (by kernel_check_true)

private theorem move66216 : moveTest 66216 = true := by kernel_check_true
private theorem target66216 : target (flat 66216) = 23155 := of_decide_eq_true (by kernel_check_true)

private theorem move66217 : moveTest 66217 = true := by kernel_check_true
private theorem target66217 : target (flat 66217) = 23185 := of_decide_eq_true (by kernel_check_true)

private theorem move66218 : moveTest 66218 = true := by kernel_check_true
private theorem target66218 : target (flat 66218) = 23205 := of_decide_eq_true (by kernel_check_true)

private theorem move66219 : moveTest 66219 = true := by kernel_check_true
private theorem target66219 : target (flat 66219) = 23225 := of_decide_eq_true (by kernel_check_true)

private theorem move66220 : moveTest 66220 = true := by kernel_check_true
private theorem target66220 : target (flat 66220) = 23149 := of_decide_eq_true (by kernel_check_true)

private theorem move66221 : moveTest 66221 = true := by kernel_check_true
private theorem target66221 : target (flat 66221) = 23158 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 66206 ≤ a) (hi : a < 66222) :
    CheckedAddress a := by
  have choice : a = 66206 ∨ a = 66207 ∨ a = 66208 ∨ a = 66209 ∨ a = 66210 ∨ a = 66211 ∨ a = 66212 ∨ a = 66213 ∨ a = 66214 ∨ a = 66215 ∨ a = 66216 ∨ a = 66217 ∨ a = 66218 ∨ a = 66219 ∨ a = 66220 ∨ a = 66221 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66206]
    exact ⟨move66206, price23178⟩
  · unfold CheckedAddress
    rw [target66207]
    exact ⟨move66207, price23176⟩
  · unfold CheckedAddress
    rw [target66208]
    exact ⟨move66208, price23153⟩
  · unfold CheckedAddress
    rw [target66209]
    exact ⟨move66209, price23183⟩
  · unfold CheckedAddress
    rw [target66210]
    exact ⟨move66210, price23203⟩
  · unfold CheckedAddress
    rw [target66211]
    exact ⟨move66211, price23145⟩
  · unfold CheckedAddress
    rw [target66212]
    exact ⟨move66212, price23228⟩
  · unfold CheckedAddress
    rw [target66213]
    exact ⟨move66213, price23163⟩
  · unfold CheckedAddress
    rw [target66214]
    exact ⟨move66214, price23191⟩
  · unfold CheckedAddress
    rw [target66215]
    exact ⟨move66215, price23213⟩
  · unfold CheckedAddress
    rw [target66216]
    exact ⟨move66216, price23155⟩
  · unfold CheckedAddress
    rw [target66217]
    exact ⟨move66217, price23185⟩
  · unfold CheckedAddress
    rw [target66218]
    exact ⟨move66218, price23205⟩
  · unfold CheckedAddress
    rw [target66219]
    exact ⟨move66219, price23225⟩
  · unfold CheckedAddress
    rw [target66220]
    exact ⟨move66220, price23149⟩
  · unfold CheckedAddress
    rw [target66221]
    exact ⟨move66221, price23158⟩

end Levine.RankThreeLowCharts.Chart377
