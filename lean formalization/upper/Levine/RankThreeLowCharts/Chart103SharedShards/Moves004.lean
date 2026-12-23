import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34186 : moveTest 34186 = true := by kernel_check_true
private theorem target34186 : target (flat 34186) = 10903 := of_decide_eq_true (by kernel_check_true)

private theorem move34187 : moveTest 34187 = true := by kernel_check_true
private theorem target34187 : target (flat 34187) = 10845 := of_decide_eq_true (by kernel_check_true)

private theorem move34188 : moveTest 34188 = true := by kernel_check_true
private theorem target34188 : target (flat 34188) = 10849 := of_decide_eq_true (by kernel_check_true)

private theorem move34189 : moveTest 34189 = true := by kernel_check_true
private theorem target34189 : target (flat 34189) = 10849 := of_decide_eq_true (by kernel_check_true)

private theorem move34190 : moveTest 34190 = true := by kernel_check_true
private theorem target34190 : target (flat 34190) = 10870 := of_decide_eq_true (by kernel_check_true)

private theorem move34191 : moveTest 34191 = true := by kernel_check_true
private theorem target34191 : target (flat 34191) = 10857 := of_decide_eq_true (by kernel_check_true)

private theorem move34192 : moveTest 34192 = true := by kernel_check_true
private theorem target34192 : target (flat 34192) = 10876 := of_decide_eq_true (by kernel_check_true)

private theorem move34193 : moveTest 34193 = true := by kernel_check_true
private theorem target34193 : target (flat 34193) = 10857 := of_decide_eq_true (by kernel_check_true)

private theorem move34194 : moveTest 34194 = true := by kernel_check_true
private theorem target34194 : target (flat 34194) = 10876 := of_decide_eq_true (by kernel_check_true)

private theorem move34195 : moveTest 34195 = true := by kernel_check_true
private theorem target34195 : target (flat 34195) = 10875 := of_decide_eq_true (by kernel_check_true)

private theorem move34196 : moveTest 34196 = true := by kernel_check_true
private theorem target34196 : target (flat 34196) = 10875 := of_decide_eq_true (by kernel_check_true)

private theorem move34197 : moveTest 34197 = true := by kernel_check_true
private theorem target34197 : target (flat 34197) = 10926 := of_decide_eq_true (by kernel_check_true)

private theorem move34198 : moveTest 34198 = true := by kernel_check_true
private theorem target34198 : target (flat 34198) = 10926 := of_decide_eq_true (by kernel_check_true)

private theorem move34199 : moveTest 34199 = true := by kernel_check_true
private theorem target34199 : target (flat 34199) = 10904 := of_decide_eq_true (by kernel_check_true)

private theorem move34200 : moveTest 34200 = true := by kernel_check_true
private theorem target34200 : target (flat 34200) = 10856 := of_decide_eq_true (by kernel_check_true)

private theorem move34201 : moveTest 34201 = true := by kernel_check_true
private theorem target34201 : target (flat 34201) = 10874 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 34186 ≤ a) (hi : a < 34202) :
    CheckedAddress a := by
  have choice : a = 34186 ∨ a = 34187 ∨ a = 34188 ∨ a = 34189 ∨ a = 34190 ∨ a = 34191 ∨ a = 34192 ∨ a = 34193 ∨ a = 34194 ∨ a = 34195 ∨ a = 34196 ∨ a = 34197 ∨ a = 34198 ∨ a = 34199 ∨ a = 34200 ∨ a = 34201 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34186]
    exact ⟨move34186, price10903⟩
  · unfold CheckedAddress
    rw [target34187]
    exact ⟨move34187, price10845⟩
  · unfold CheckedAddress
    rw [target34188]
    exact ⟨move34188, price10849⟩
  · unfold CheckedAddress
    rw [target34189]
    exact ⟨move34189, price10849⟩
  · unfold CheckedAddress
    rw [target34190]
    exact ⟨move34190, price10870⟩
  · unfold CheckedAddress
    rw [target34191]
    exact ⟨move34191, price10857⟩
  · unfold CheckedAddress
    rw [target34192]
    exact ⟨move34192, price10876⟩
  · unfold CheckedAddress
    rw [target34193]
    exact ⟨move34193, price10857⟩
  · unfold CheckedAddress
    rw [target34194]
    exact ⟨move34194, price10876⟩
  · unfold CheckedAddress
    rw [target34195]
    exact ⟨move34195, price10875⟩
  · unfold CheckedAddress
    rw [target34196]
    exact ⟨move34196, price10875⟩
  · unfold CheckedAddress
    rw [target34197]
    exact ⟨move34197, price10926⟩
  · unfold CheckedAddress
    rw [target34198]
    exact ⟨move34198, price10926⟩
  · unfold CheckedAddress
    rw [target34199]
    exact ⟨move34199, price10904⟩
  · unfold CheckedAddress
    rw [target34200]
    exact ⟨move34200, price10856⟩
  · unfold CheckedAddress
    rw [target34201]
    exact ⟨move34201, price10874⟩

end Levine.RankThreeLowCharts.Chart103
