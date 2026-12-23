import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66174 : moveTest 66174 = true := by kernel_check_true
private theorem target66174 : target (flat 66174) = 23166 := of_decide_eq_true (by kernel_check_true)

private theorem move66175 : moveTest 66175 = true := by kernel_check_true
private theorem target66175 : target (flat 66175) = 23194 := of_decide_eq_true (by kernel_check_true)

private theorem move66176 : moveTest 66176 = true := by kernel_check_true
private theorem target66176 : target (flat 66176) = 23216 := of_decide_eq_true (by kernel_check_true)

private theorem move66177 : moveTest 66177 = true := by kernel_check_true
private theorem target66177 : target (flat 66177) = 23179 := of_decide_eq_true (by kernel_check_true)

private theorem move66178 : moveTest 66178 = true := by kernel_check_true
private theorem target66178 : target (flat 66178) = 23177 := of_decide_eq_true (by kernel_check_true)

private theorem move66179 : moveTest 66179 = true := by kernel_check_true
private theorem target66179 : target (flat 66179) = 23154 := of_decide_eq_true (by kernel_check_true)

private theorem move66180 : moveTest 66180 = true := by kernel_check_true
private theorem target66180 : target (flat 66180) = 23184 := of_decide_eq_true (by kernel_check_true)

private theorem move66181 : moveTest 66181 = true := by kernel_check_true
private theorem target66181 : target (flat 66181) = 23204 := of_decide_eq_true (by kernel_check_true)

private theorem move66182 : moveTest 66182 = true := by kernel_check_true
private theorem target66182 : target (flat 66182) = 23146 := of_decide_eq_true (by kernel_check_true)

private theorem move66183 : moveTest 66183 = true := by kernel_check_true
private theorem target66183 : target (flat 66183) = 23229 := of_decide_eq_true (by kernel_check_true)

private theorem move66184 : moveTest 66184 = true := by kernel_check_true
private theorem target66184 : target (flat 66184) = 23165 := of_decide_eq_true (by kernel_check_true)

private theorem move66185 : moveTest 66185 = true := by kernel_check_true
private theorem target66185 : target (flat 66185) = 23193 := of_decide_eq_true (by kernel_check_true)

private theorem move66186 : moveTest 66186 = true := by kernel_check_true
private theorem target66186 : target (flat 66186) = 23215 := of_decide_eq_true (by kernel_check_true)

private theorem move66187 : moveTest 66187 = true := by kernel_check_true
private theorem target66187 : target (flat 66187) = 23156 := of_decide_eq_true (by kernel_check_true)

private theorem move66188 : moveTest 66188 = true := by kernel_check_true
private theorem target66188 : target (flat 66188) = 23186 := of_decide_eq_true (by kernel_check_true)

private theorem move66189 : moveTest 66189 = true := by kernel_check_true
private theorem target66189 : target (flat 66189) = 23206 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 66174 ≤ a) (hi : a < 66190) :
    CheckedAddress a := by
  have choice : a = 66174 ∨ a = 66175 ∨ a = 66176 ∨ a = 66177 ∨ a = 66178 ∨ a = 66179 ∨ a = 66180 ∨ a = 66181 ∨ a = 66182 ∨ a = 66183 ∨ a = 66184 ∨ a = 66185 ∨ a = 66186 ∨ a = 66187 ∨ a = 66188 ∨ a = 66189 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66174]
    exact ⟨move66174, price23166⟩
  · unfold CheckedAddress
    rw [target66175]
    exact ⟨move66175, price23194⟩
  · unfold CheckedAddress
    rw [target66176]
    exact ⟨move66176, price23216⟩
  · unfold CheckedAddress
    rw [target66177]
    exact ⟨move66177, price23179⟩
  · unfold CheckedAddress
    rw [target66178]
    exact ⟨move66178, price23177⟩
  · unfold CheckedAddress
    rw [target66179]
    exact ⟨move66179, price23154⟩
  · unfold CheckedAddress
    rw [target66180]
    exact ⟨move66180, price23184⟩
  · unfold CheckedAddress
    rw [target66181]
    exact ⟨move66181, price23204⟩
  · unfold CheckedAddress
    rw [target66182]
    exact ⟨move66182, price23146⟩
  · unfold CheckedAddress
    rw [target66183]
    exact ⟨move66183, price23229⟩
  · unfold CheckedAddress
    rw [target66184]
    exact ⟨move66184, price23165⟩
  · unfold CheckedAddress
    rw [target66185]
    exact ⟨move66185, price23193⟩
  · unfold CheckedAddress
    rw [target66186]
    exact ⟨move66186, price23215⟩
  · unfold CheckedAddress
    rw [target66187]
    exact ⟨move66187, price23156⟩
  · unfold CheckedAddress
    rw [target66188]
    exact ⟨move66188, price23186⟩
  · unfold CheckedAddress
    rw [target66189]
    exact ⟨move66189, price23206⟩

end Levine.RankThreeLowCharts.Chart377
