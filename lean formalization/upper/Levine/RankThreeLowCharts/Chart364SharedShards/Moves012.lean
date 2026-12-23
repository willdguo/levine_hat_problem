import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62717 : moveTest 62717 = true := by kernel_check_true
private theorem target62717 : target (flat 62717) = 21212 := of_decide_eq_true (by kernel_check_true)

private theorem move62718 : moveTest 62718 = true := by kernel_check_true
private theorem target62718 : target (flat 62718) = 21202 := of_decide_eq_true (by kernel_check_true)

private theorem move62719 : moveTest 62719 = true := by kernel_check_true
private theorem target62719 : target (flat 62719) = 21199 := of_decide_eq_true (by kernel_check_true)

private theorem move62720 : moveTest 62720 = true := by kernel_check_true
private theorem target62720 : target (flat 62720) = 21186 := of_decide_eq_true (by kernel_check_true)

private theorem move62721 : moveTest 62721 = true := by kernel_check_true
private theorem target62721 : target (flat 62721) = 21187 := of_decide_eq_true (by kernel_check_true)

private theorem move62722 : moveTest 62722 = true := by kernel_check_true
private theorem target62722 : target (flat 62722) = 21195 := of_decide_eq_true (by kernel_check_true)

private theorem move62723 : moveTest 62723 = true := by kernel_check_true
private theorem target62723 : target (flat 62723) = 21189 := of_decide_eq_true (by kernel_check_true)

private theorem move62724 : moveTest 62724 = true := by kernel_check_true
private theorem target62724 : target (flat 62724) = 21193 := of_decide_eq_true (by kernel_check_true)

private theorem move62725 : moveTest 62725 = true := by kernel_check_true
private theorem target62725 : target (flat 62725) = 21188 := of_decide_eq_true (by kernel_check_true)

private theorem move62726 : moveTest 62726 = true := by kernel_check_true
private theorem target62726 : target (flat 62726) = 21205 := of_decide_eq_true (by kernel_check_true)

private theorem move62727 : moveTest 62727 = true := by kernel_check_true
private theorem target62727 : target (flat 62727) = 21217 := of_decide_eq_true (by kernel_check_true)

private theorem move62728 : moveTest 62728 = true := by kernel_check_true
private theorem target62728 : target (flat 62728) = 21191 := of_decide_eq_true (by kernel_check_true)

private theorem move62729 : moveTest 62729 = true := by kernel_check_true
private theorem target62729 : target (flat 62729) = 21203 := of_decide_eq_true (by kernel_check_true)

private theorem move62730 : moveTest 62730 = true := by kernel_check_true
private theorem target62730 : target (flat 62730) = 21229 := of_decide_eq_true (by kernel_check_true)

private theorem move62731 : moveTest 62731 = true := by kernel_check_true
private theorem target62731 : target (flat 62731) = 21240 := of_decide_eq_true (by kernel_check_true)

private theorem move62732 : moveTest 62732 = true := by kernel_check_true
private theorem target62732 : target (flat 62732) = 21232 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 62717 ≤ a) (hi : a < 62733) :
    CheckedAddress a := by
  have choice : a = 62717 ∨ a = 62718 ∨ a = 62719 ∨ a = 62720 ∨ a = 62721 ∨ a = 62722 ∨ a = 62723 ∨ a = 62724 ∨ a = 62725 ∨ a = 62726 ∨ a = 62727 ∨ a = 62728 ∨ a = 62729 ∨ a = 62730 ∨ a = 62731 ∨ a = 62732 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62717]
    exact ⟨move62717, price21212⟩
  · unfold CheckedAddress
    rw [target62718]
    exact ⟨move62718, price21202⟩
  · unfold CheckedAddress
    rw [target62719]
    exact ⟨move62719, price21199⟩
  · unfold CheckedAddress
    rw [target62720]
    exact ⟨move62720, price21186⟩
  · unfold CheckedAddress
    rw [target62721]
    exact ⟨move62721, price21187⟩
  · unfold CheckedAddress
    rw [target62722]
    exact ⟨move62722, price21195⟩
  · unfold CheckedAddress
    rw [target62723]
    exact ⟨move62723, price21189⟩
  · unfold CheckedAddress
    rw [target62724]
    exact ⟨move62724, price21193⟩
  · unfold CheckedAddress
    rw [target62725]
    exact ⟨move62725, price21188⟩
  · unfold CheckedAddress
    rw [target62726]
    exact ⟨move62726, price21205⟩
  · unfold CheckedAddress
    rw [target62727]
    exact ⟨move62727, price21217⟩
  · unfold CheckedAddress
    rw [target62728]
    exact ⟨move62728, price21191⟩
  · unfold CheckedAddress
    rw [target62729]
    exact ⟨move62729, price21203⟩
  · unfold CheckedAddress
    rw [target62730]
    exact ⟨move62730, price21229⟩
  · unfold CheckedAddress
    rw [target62731]
    exact ⟨move62731, price21240⟩
  · unfold CheckedAddress
    rw [target62732]
    exact ⟨move62732, price21232⟩

end Levine.RankThreeLowCharts.Chart364
