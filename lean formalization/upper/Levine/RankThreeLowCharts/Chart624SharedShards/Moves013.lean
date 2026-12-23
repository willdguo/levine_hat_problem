import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87185 : moveTest 87185 = true := by kernel_check_true
private theorem target87185 : target (flat 87185) = 35345 := of_decide_eq_true (by kernel_check_true)

private theorem move87186 : moveTest 87186 = true := by kernel_check_true
private theorem target87186 : target (flat 87186) = 35388 := of_decide_eq_true (by kernel_check_true)

private theorem move87187 : moveTest 87187 = true := by kernel_check_true
private theorem target87187 : target (flat 87187) = 35390 := of_decide_eq_true (by kernel_check_true)

private theorem move87188 : moveTest 87188 = true := by kernel_check_true
private theorem target87188 : target (flat 87188) = 35398 := of_decide_eq_true (by kernel_check_true)

private theorem move87189 : moveTest 87189 = true := by kernel_check_true
private theorem target87189 : target (flat 87189) = 35390 := of_decide_eq_true (by kernel_check_true)

private theorem move87190 : moveTest 87190 = true := by kernel_check_true
private theorem target87190 : target (flat 87190) = 35342 := of_decide_eq_true (by kernel_check_true)

private theorem move87191 : moveTest 87191 = true := by kernel_check_true
private theorem target87191 : target (flat 87191) = 35388 := of_decide_eq_true (by kernel_check_true)

private theorem move87192 : moveTest 87192 = true := by kernel_check_true
private theorem target87192 : target (flat 87192) = 35391 := of_decide_eq_true (by kernel_check_true)

private theorem move87193 : moveTest 87193 = true := by kernel_check_true
private theorem target87193 : target (flat 87193) = 35346 := of_decide_eq_true (by kernel_check_true)

private theorem move87194 : moveTest 87194 = true := by kernel_check_true
private theorem target87194 : target (flat 87194) = 35377 := of_decide_eq_true (by kernel_check_true)

private theorem move87195 : moveTest 87195 = true := by kernel_check_true
private theorem target87195 : target (flat 87195) = 35367 := of_decide_eq_true (by kernel_check_true)

private theorem move87196 : moveTest 87196 = true := by kernel_check_true
private theorem target87196 : target (flat 87196) = 35396 := of_decide_eq_true (by kernel_check_true)

private theorem move87197 : moveTest 87197 = true := by kernel_check_true
private theorem target87197 : target (flat 87197) = 35393 := of_decide_eq_true (by kernel_check_true)

private theorem move87198 : moveTest 87198 = true := by kernel_check_true
private theorem target87198 : target (flat 87198) = 35399 := of_decide_eq_true (by kernel_check_true)

private theorem move87199 : moveTest 87199 = true := by kernel_check_true
private theorem target87199 : target (flat 87199) = 35380 := of_decide_eq_true (by kernel_check_true)

private theorem move87200 : moveTest 87200 = true := by kernel_check_true
private theorem target87200 : target (flat 87200) = 35394 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 87185 ≤ a) (hi : a < 87201) :
    CheckedAddress a := by
  have choice : a = 87185 ∨ a = 87186 ∨ a = 87187 ∨ a = 87188 ∨ a = 87189 ∨ a = 87190 ∨ a = 87191 ∨ a = 87192 ∨ a = 87193 ∨ a = 87194 ∨ a = 87195 ∨ a = 87196 ∨ a = 87197 ∨ a = 87198 ∨ a = 87199 ∨ a = 87200 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87185]
    exact ⟨move87185, price35345⟩
  · unfold CheckedAddress
    rw [target87186]
    exact ⟨move87186, price35388⟩
  · unfold CheckedAddress
    rw [target87187]
    exact ⟨move87187, price35390⟩
  · unfold CheckedAddress
    rw [target87188]
    exact ⟨move87188, price35398⟩
  · unfold CheckedAddress
    rw [target87189]
    exact ⟨move87189, price35390⟩
  · unfold CheckedAddress
    rw [target87190]
    exact ⟨move87190, price35342⟩
  · unfold CheckedAddress
    rw [target87191]
    exact ⟨move87191, price35388⟩
  · unfold CheckedAddress
    rw [target87192]
    exact ⟨move87192, price35391⟩
  · unfold CheckedAddress
    rw [target87193]
    exact ⟨move87193, price35346⟩
  · unfold CheckedAddress
    rw [target87194]
    exact ⟨move87194, price35377⟩
  · unfold CheckedAddress
    rw [target87195]
    exact ⟨move87195, price35367⟩
  · unfold CheckedAddress
    rw [target87196]
    exact ⟨move87196, price35396⟩
  · unfold CheckedAddress
    rw [target87197]
    exact ⟨move87197, price35393⟩
  · unfold CheckedAddress
    rw [target87198]
    exact ⟨move87198, price35399⟩
  · unfold CheckedAddress
    rw [target87199]
    exact ⟨move87199, price35380⟩
  · unfold CheckedAddress
    rw [target87200]
    exact ⟨move87200, price35394⟩

end Levine.RankThreeLowCharts.Chart624
