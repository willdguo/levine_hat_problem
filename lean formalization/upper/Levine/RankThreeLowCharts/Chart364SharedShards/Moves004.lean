import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62589 : moveTest 62589 = true := by kernel_check_true
private theorem target62589 : target (flat 62589) = 21214 := of_decide_eq_true (by kernel_check_true)

private theorem move62590 : moveTest 62590 = true := by kernel_check_true
private theorem target62590 : target (flat 62590) = 21251 := of_decide_eq_true (by kernel_check_true)

private theorem move62591 : moveTest 62591 = true := by kernel_check_true
private theorem target62591 : target (flat 62591) = 21219 := of_decide_eq_true (by kernel_check_true)

private theorem move62592 : moveTest 62592 = true := by kernel_check_true
private theorem target62592 : target (flat 62592) = 21202 := of_decide_eq_true (by kernel_check_true)

private theorem move62593 : moveTest 62593 = true := by kernel_check_true
private theorem target62593 : target (flat 62593) = 21212 := of_decide_eq_true (by kernel_check_true)

private theorem move62594 : moveTest 62594 = true := by kernel_check_true
private theorem target62594 : target (flat 62594) = 21196 := of_decide_eq_true (by kernel_check_true)

private theorem move62595 : moveTest 62595 = true := by kernel_check_true
private theorem target62595 : target (flat 62595) = 21206 := of_decide_eq_true (by kernel_check_true)

private theorem move62596 : moveTest 62596 = true := by kernel_check_true
private theorem target62596 : target (flat 62596) = 21187 := of_decide_eq_true (by kernel_check_true)

private theorem move62597 : moveTest 62597 = true := by kernel_check_true
private theorem target62597 : target (flat 62597) = 21188 := of_decide_eq_true (by kernel_check_true)

private theorem move62598 : moveTest 62598 = true := by kernel_check_true
private theorem target62598 : target (flat 62598) = 21234 := of_decide_eq_true (by kernel_check_true)

private theorem move62599 : moveTest 62599 = true := by kernel_check_true
private theorem target62599 : target (flat 62599) = 21236 := of_decide_eq_true (by kernel_check_true)

private theorem move62600 : moveTest 62600 = true := by kernel_check_true
private theorem target62600 : target (flat 62600) = 21198 := of_decide_eq_true (by kernel_check_true)

private theorem move62601 : moveTest 62601 = true := by kernel_check_true
private theorem target62601 : target (flat 62601) = 21208 := of_decide_eq_true (by kernel_check_true)

private theorem move62602 : moveTest 62602 = true := by kernel_check_true
private theorem target62602 : target (flat 62602) = 21235 := of_decide_eq_true (by kernel_check_true)

private theorem move62603 : moveTest 62603 = true := by kernel_check_true
private theorem target62603 : target (flat 62603) = 21239 := of_decide_eq_true (by kernel_check_true)

private theorem move62604 : moveTest 62604 = true := by kernel_check_true
private theorem target62604 : target (flat 62604) = 21186 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 62589 ≤ a) (hi : a < 62605) :
    CheckedAddress a := by
  have choice : a = 62589 ∨ a = 62590 ∨ a = 62591 ∨ a = 62592 ∨ a = 62593 ∨ a = 62594 ∨ a = 62595 ∨ a = 62596 ∨ a = 62597 ∨ a = 62598 ∨ a = 62599 ∨ a = 62600 ∨ a = 62601 ∨ a = 62602 ∨ a = 62603 ∨ a = 62604 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62589]
    exact ⟨move62589, price21214⟩
  · unfold CheckedAddress
    rw [target62590]
    exact ⟨move62590, price21251⟩
  · unfold CheckedAddress
    rw [target62591]
    exact ⟨move62591, price21219⟩
  · unfold CheckedAddress
    rw [target62592]
    exact ⟨move62592, price21202⟩
  · unfold CheckedAddress
    rw [target62593]
    exact ⟨move62593, price21212⟩
  · unfold CheckedAddress
    rw [target62594]
    exact ⟨move62594, price21196⟩
  · unfold CheckedAddress
    rw [target62595]
    exact ⟨move62595, price21206⟩
  · unfold CheckedAddress
    rw [target62596]
    exact ⟨move62596, price21187⟩
  · unfold CheckedAddress
    rw [target62597]
    exact ⟨move62597, price21188⟩
  · unfold CheckedAddress
    rw [target62598]
    exact ⟨move62598, price21234⟩
  · unfold CheckedAddress
    rw [target62599]
    exact ⟨move62599, price21236⟩
  · unfold CheckedAddress
    rw [target62600]
    exact ⟨move62600, price21198⟩
  · unfold CheckedAddress
    rw [target62601]
    exact ⟨move62601, price21208⟩
  · unfold CheckedAddress
    rw [target62602]
    exact ⟨move62602, price21235⟩
  · unfold CheckedAddress
    rw [target62603]
    exact ⟨move62603, price21239⟩
  · unfold CheckedAddress
    rw [target62604]
    exact ⟨move62604, price21186⟩

end Levine.RankThreeLowCharts.Chart364
