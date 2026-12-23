import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66222 : moveTest 66222 = true := by kernel_check_true
private theorem target66222 : target (flat 66222) = 23208 := of_decide_eq_true (by kernel_check_true)

private theorem move66223 : moveTest 66223 = true := by kernel_check_true
private theorem target66223 : target (flat 66223) = 23152 := of_decide_eq_true (by kernel_check_true)

private theorem move66224 : moveTest 66224 = true := by kernel_check_true
private theorem target66224 : target (flat 66224) = 23148 := of_decide_eq_true (by kernel_check_true)

private theorem move66225 : moveTest 66225 = true := by kernel_check_true
private theorem target66225 : target (flat 66225) = 23151 := of_decide_eq_true (by kernel_check_true)

private theorem move66226 : moveTest 66226 = true := by kernel_check_true
private theorem target66226 : target (flat 66226) = 23147 := of_decide_eq_true (by kernel_check_true)

private theorem move66227 : moveTest 66227 = true := by kernel_check_true
private theorem target66227 : target (flat 66227) = 23130 := of_decide_eq_true (by kernel_check_true)

private theorem move66228 : moveTest 66228 = true := by kernel_check_true
private theorem target66228 : target (flat 66228) = 23131 := of_decide_eq_true (by kernel_check_true)

private theorem move66229 : moveTest 66229 = true := by kernel_check_true
private theorem target66229 : target (flat 66229) = 23175 := of_decide_eq_true (by kernel_check_true)

private theorem move66230 : moveTest 66230 = true := by kernel_check_true
private theorem target66230 : target (flat 66230) = 23138 := of_decide_eq_true (by kernel_check_true)

private theorem move66231 : moveTest 66231 = true := by kernel_check_true
private theorem target66231 : target (flat 66231) = 23157 := of_decide_eq_true (by kernel_check_true)

private theorem move66232 : moveTest 66232 = true := by kernel_check_true
private theorem target66232 : target (flat 66232) = 23187 := of_decide_eq_true (by kernel_check_true)

private theorem move66233 : moveTest 66233 = true := by kernel_check_true
private theorem target66233 : target (flat 66233) = 23207 := of_decide_eq_true (by kernel_check_true)

private theorem move66234 : moveTest 66234 = true := by kernel_check_true
private theorem target66234 : target (flat 66234) = 23162 := of_decide_eq_true (by kernel_check_true)

private theorem move66235 : moveTest 66235 = true := by kernel_check_true
private theorem target66235 : target (flat 66235) = 23190 := of_decide_eq_true (by kernel_check_true)

private theorem move66236 : moveTest 66236 = true := by kernel_check_true
private theorem target66236 : target (flat 66236) = 23212 := of_decide_eq_true (by kernel_check_true)

private theorem move66237 : moveTest 66237 = true := by kernel_check_true
private theorem target66237 : target (flat 66237) = 23143 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 66222 ≤ a) (hi : a < 66238) :
    CheckedAddress a := by
  have choice : a = 66222 ∨ a = 66223 ∨ a = 66224 ∨ a = 66225 ∨ a = 66226 ∨ a = 66227 ∨ a = 66228 ∨ a = 66229 ∨ a = 66230 ∨ a = 66231 ∨ a = 66232 ∨ a = 66233 ∨ a = 66234 ∨ a = 66235 ∨ a = 66236 ∨ a = 66237 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66222]
    exact ⟨move66222, price23208⟩
  · unfold CheckedAddress
    rw [target66223]
    exact ⟨move66223, price23152⟩
  · unfold CheckedAddress
    rw [target66224]
    exact ⟨move66224, price23148⟩
  · unfold CheckedAddress
    rw [target66225]
    exact ⟨move66225, price23151⟩
  · unfold CheckedAddress
    rw [target66226]
    exact ⟨move66226, price23147⟩
  · unfold CheckedAddress
    rw [target66227]
    exact ⟨move66227, price23130⟩
  · unfold CheckedAddress
    rw [target66228]
    exact ⟨move66228, price23131⟩
  · unfold CheckedAddress
    rw [target66229]
    exact ⟨move66229, price23175⟩
  · unfold CheckedAddress
    rw [target66230]
    exact ⟨move66230, price23138⟩
  · unfold CheckedAddress
    rw [target66231]
    exact ⟨move66231, price23157⟩
  · unfold CheckedAddress
    rw [target66232]
    exact ⟨move66232, price23187⟩
  · unfold CheckedAddress
    rw [target66233]
    exact ⟨move66233, price23207⟩
  · unfold CheckedAddress
    rw [target66234]
    exact ⟨move66234, price23162⟩
  · unfold CheckedAddress
    rw [target66235]
    exact ⟨move66235, price23190⟩
  · unfold CheckedAddress
    rw [target66236]
    exact ⟨move66236, price23212⟩
  · unfold CheckedAddress
    rw [target66237]
    exact ⟨move66237, price23143⟩

end Levine.RankThreeLowCharts.Chart377
